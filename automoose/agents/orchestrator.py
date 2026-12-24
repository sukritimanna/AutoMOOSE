"""Headless f1-f5 orchestrator (W7b).

Runs the full AutoMOOSE pipeline as an explicit Python loop against the existing
FastAPI backend, using the provider-agnostic llm/ client for the reasoning steps.
Because reasoning goes through llm/, the WHOLE pipeline runs on whatever model
config.env names (Claude, Qwen, Llama, ...) with no code change — which is what
makes the model-agnosticism capability table real: each backend drives an actual
generate -> run -> parse cycle, not just a chat prompt.

Pipeline (v1.1):
  f1 Architect      natural-language request -> validated plan / clarify / unsupported
                    (architect.py; LLM proposes, code validates)        [LLM + code]
                    structured calls skip planning; v1.0 note optional  [LLM, non-gating]
  gate              schema bounds + plugin physics checks, every path   [code, blocking]
  f2 InputWriter    POST /check_input -> plugin template + MOOSE --check-input [code]
  f3 Runner         POST /run, poll GET /runs/{id} until terminal       [code]
  f4 Reviewer       run metrics -> one-sentence note + VERDICT token     [LLM, recorded, non-gating]
  f6 Skeptic        physics invariants on the run's output files        [code, binding]
  f5 Report         run record + per-backend capability row (narration is server-side)

Usage:
    python -m automoose.agents.orchestrator --physics grain_growth \
        --params '{"T": 800, "num_grains": 50}' --backend-name "Qwen2.5-32B"

Reads BACKEND_URL (default http://localhost:8000) for the AutoMOOSE backend, and
the usual LLM_* env vars for the model. Emits one JSON capability row to stdout.
"""
from __future__ import annotations
import os, sys, json, time, argparse
from urllib import request as _rq, error as _err

from automoose.llm import get_client
from automoose.agents import skeptic
from automoose.agents import recovery

BACKEND = os.environ.get("BACKEND_URL", "http://localhost:8000").rstrip("/")
POLL_S = float(os.environ.get("ORCH_POLL_S", "3"))
TIMEOUT_S = float(os.environ.get("ORCH_TIMEOUT_S", "1800"))
TERMINAL = {"done", "failed", "stopped"}


def _http(method: str, path: str, body: dict | None = None) -> dict:
    url = f"{BACKEND}{path}"
    data = json.dumps(body).encode() if body is not None else None
    req = _rq.Request(url, data=data, method=method,
                      headers={"Content-Type": "application/json"})
    with _rq.urlopen(req, timeout=60) as r:
        return json.loads(r.read().decode())


# ── f1 Architect ────────────────────────────────────────────────────────────
def f1_architect(physics: str, params: dict) -> dict:
    """v1.0/v1.0.1: params pass through unchanged; the LLM adds a one-sentence
    plausibility note that is recorded but does not gate the run. The v1.1
    Architect (natural language -> validated plan) replaces this."""
    llm = get_client()
    sys_p = ("You are a phase-field simulation architect. Given physics and "
             "parameters, reply with one short sentence confirming they are "
             "physically reasonable, or naming any concern. Do not restate them.")
    note = llm.complete(system=sys_p,
                        messages=[{"role": "user",
                                   "content": f"physics={physics} params={params}"}],
                        max_tokens=80)
    return {"params": params, "architect_note": note.strip(),
            "usage_f1": get_client().last_usage.__dict__.copy()}


# ── f2 InputWriter ──────────────────────────────────────────────────────────
def f2_input(physics: str, params: dict) -> dict:
    """Generate the input and parse it with MOOSE (--check-input) = gate G1.
    If no MOOSE executable is available the input is not parsed; G1 then falls
    back to 'non-empty file' and g1_method records that (v1.0 behaviour)."""
    out = _http("POST", "/check_input", {"physics": physics, "params": params})
    n = out.get("line_count", 0)
    gate = out.get("gate") or {"errors": [], "warnings": []}
    if gate.get("errors"):
        return {"line_count": 0, "input_ok": False, "g1_method": "gate",
                "gate": gate, "check_message": out.get("message", "")[-500:]}
    if out.get("checked"):
        ok, method = bool(out.get("check_ok")), "check-input"
    else:
        ok, method = n > 0, "nonempty"
    return {"line_count": n, "input_ok": ok, "g1_method": method, "gate": gate,
            "check_message": out.get("message", "")[-500:]}


# ── f3 Runner ───────────────────────────────────────────────────────────────
def f3_run(physics: str, params: dict, plan: dict | None = None) -> dict:
    body = {"physics": physics, "params": params}
    if plan is not None:
        body["plan"] = plan
    started = _http("POST", "/run", body)
    run_id = started["run_id"]
    t0 = time.time()
    status = started.get("status", "pending")
    while status not in TERMINAL and time.time() - t0 < TIMEOUT_S:
        time.sleep(POLL_S)
        status = _http("GET", f"/runs/{run_id}").get("status", "")
    return {"run_id": run_id, "status": status,
            "wall_s": round(time.time() - t0, 1),
            "completed": status == "done"}


# ── f4 Reviewer ─────────────────────────────────────────────────────────────
_VERDICT = __import__("re").compile(r"^\s*\**\s*VERDICT\s*:\s*(VALID|INVALID)\b", __import__("re").I)


def parse_verdict(review: str):
    """Return True/False from the explicit VERDICT token, or None if absent.
    v1.0 used ``"valid" in review.lower()``, which also matched 'invalid'."""
    m = _VERDICT.match(review or "")
    return None if m is None else (m.group(1).upper() == "VALID")


def f4_review(run_id: str) -> dict:
    """One-sentence LLM reading of the run's metrics. Recorded with the run;
    it does not gate anything (the Skeptic's verdict is binding)."""
    try:
        rec = _http("GET", f"/runs/{run_id}")
    except Exception as e:
        return {"valid": False, "review": f"could not fetch run: {e}"}
    metrics = {k: v for k, v in rec.get("metrics", {}).items() if "series" not in k}
    llm = get_client()
    sys_p = ("You are reviewing a grain-growth phase-field result. Begin your "
             "reply with exactly 'VERDICT: VALID' or 'VERDICT: INVALID', then "
             "one sentence on whether the metrics indicate a physically valid "
             "run (parabolic kinetics, grain reduction). Be terse.")
    review = llm.complete(system=sys_p,
                          messages=[{"role": "user", "content": f"metrics={metrics}"}],
                          max_tokens=80)
    return {"metrics": metrics, "review": review.strip(),
            "valid": parse_verdict(review),
            "usage_f4": get_client().last_usage.__dict__.copy()}


# ── f5 Report (capability row) ──────────────────────────────────────────────
# -- f6 Skeptic (physics-grounded falsification) -----------------------------
def f6_skeptic(run_id: str, physics: str, params: dict) -> dict:
    """Adversarially falsify the completed run against physics invariants.
    Distinct from the Reviewer (f4): f4 attaches a non-gating LLM note;
    f6 is deterministic code that applies physics laws and returns the binding
    verdict. No language model enters it."""
    try:
        rec = _http("GET", f"/runs/{run_id}")
    except Exception as e:
        return {"credible": None, "skeptic_error": f"could not fetch run: {e}"}
    task_dir = rec.get("run_dir")
    if not task_dir:
        return {"credible": None, "skeptic_error": "run_dir not in run record"}
    stored = rec.get("skeptic")           # v1.1.1: the backend runs f6 before f5
    if stored and stored.get("credible") is not None:
        return {"credible": stored.get("credible"),
                "falsified_by": stored.get("falsified_by", []),
                "skeptic_diagnosis": stored.get("diagnosis", ""),
                "skeptic_tests": stored.get("tests", {})}
    n0 = (params.get("num_grains") or params.get("n_grains")
          or params.get("grain_num") or params.get("N0"))
    try:
        if physics == "spinodal":
            verdict = skeptic.falsify(task_dir, physics="spinodal")
        else:
            verdict = skeptic.falsify(task_dir, physics="grain_growth", n0_expected=n0)
    except Exception as e:
        return {"credible": None, "skeptic_error": f"{type(e).__name__}: {e}"}
    return {"credible": verdict.get("credible"),
            "falsified_by": verdict.get("falsified_by", []),
            "skeptic_diagnosis": verdict.get("diagnosis", "")}


def orchestrate(physics: str, params: dict, backend_name: str,
                plan: dict | None = None, architect_note: bool = True) -> dict:
    """Structured path: run one parameter set through f2-f6. ``plan`` (from the
    v1.1 Architect) is recorded with the run; ``architect_note`` keeps the v1.0
    one-sentence plausibility note for structured calls."""
    t0 = time.time()
    row = {"backend": backend_name,
           "model": os.environ.get("LLM_MODEL", "?"),
           "provider": os.environ.get("LLM_PROVIDER", "anthropic"),
           "physics": physics, "params": params}
    try:
        if architect_note:
            a = f1_architect(physics, params); row.update(architect_note=a["architect_note"])
        i = f2_input(physics, params);      row.update(input_ok=i["input_ok"],
                                                       input_lines=i["line_count"],
                                                       g1_method=i["g1_method"],
                                                       gate=i.get("gate"))
        if not i["input_ok"]:
            row.update(completed=False, valid=False,
                       stage_failed="gate" if i["g1_method"] == "gate" else "f2_input")
            return _finish(row, t0)
        r = f3_run(physics, params, plan);        row.update(run_id=r["run_id"],
                                                       completed=r["completed"],
                                                       run_status=r["status"],
                                                       wall_s=r["wall_s"])
        if not r["completed"]:
            row.update(valid=False, stage_failed="f3_run")
            return _finish(row, t0)
        v = f4_review(r["run_id"])
        row.update(review=v.get("review", ""),
                   valid=v.get("valid"),
                   metrics=v.get("metrics", {}))

        # f6 Skeptic: physics-grounded falsification of the completed run
        sk_res = f6_skeptic(r["run_id"], physics, params)
        row.update(credible=sk_res.get("credible"),
                   falsified_by=sk_res.get("falsified_by", []),
                   skeptic_diagnosis=sk_res.get("skeptic_diagnosis", ""))
    except Exception as e:
        row.update(completed=False, valid=False, error=f"{type(e).__name__}: {e}")
    return _finish(row, t0)



def _fetch_log(run_id: str) -> str:
    """Best-effort read of the run's solver log for failure diagnosis."""
    try:
        rec = _http("GET", f"/runs/{run_id}")
    except Exception:
        return ""
    import os
    lp = rec.get("log_path") or ""
    if lp and os.path.exists(lp):
        try:
            return open(lp, errors="ignore").read()
        except Exception:
            return ""
    rd = rec.get("run_dir") or ""
    if rd and os.path.isdir(rd):
        from pathlib import Path as _P
        for cand in (_P(rd) / "run.log",):
            if cand.exists():
                return cand.read_text(errors="ignore")
        hits = sorted(_P(rd).glob("*.log"))
        if hits:
            return hits[0].read_text(errors="ignore")
    return ""



def orchestrate_with_recovery(physics: str, params: dict,
                              backend_name: str) -> dict:
    """Closed-loop variant: generate -> run -> verify, and on failure diagnose
    the cause, correct the params, and retry up to recovery.MAX_ATTEMPTS.

    Honest contract: a task is reported credible ONLY if a generated+run input
    passes the Skeptic. If attempts are exhausted, the task is flagged
    outside_envelope=True with the full correction history, never silently
    reported as valid."""
    t0 = time.time()
    row = {"backend": backend_name,
           "model": os.environ.get("LLM_MODEL", "?"),
           "provider": os.environ.get("LLM_PROVIDER", "anthropic"),
           "physics": physics, "params0": dict(params),
           "recovery": True}
    history = []
    params_try = dict(params)
    final = {"credible": None, "completed": False}

    try:
        f1_architect(physics, params_try)  # plan once; corrections are param-level
        for attempt in range(recovery.MAX_ATTEMPTS):
            attempt_rec = {"attempt": attempt, "params": dict(params_try)}

            # generate
            i = f2_input(physics, params_try)
            if i.get("g1_method") == "gate":
                # rejected before any compute: not a correctable failure
                attempt_rec.update(stage="gate", gate=i.get("gate"), diagnosis=None)
                history.append(attempt_rec)
                break
            if not i["input_ok"]:
                diag = {"class": "GENERATION_FAILED",
                        "evidence": "f2 produced no input", "reason": "generation failed"}
                params_try, change = recovery.apply_correction(params_try, diag)
                attempt_rec.update(stage="f2_input", diagnosis=diag, change=change)
                history.append(attempt_rec)
                if recovery.correction_exhausted(history):
                    break
                continue

            # run
            r = f3_run(physics, params_try)
            if not r["completed"]:
                log = _fetch_log(r["run_id"])
                diag = recovery.classify_failure(log, completed=False)
                params_try, change = recovery.apply_correction(params_try, diag)
                attempt_rec.update(stage="f3_run", run_id=r["run_id"],
                                   diagnosis=diag, change=change)
                history.append(attempt_rec)
                if recovery.correction_exhausted(history):
                    break
                continue

            # verify (Skeptic is the binding check)
            sk = f6_skeptic(r["run_id"], physics, params_try)
            if sk.get("credible") is True:
                attempt_rec.update(stage="credible", run_id=r["run_id"], diagnosis=None)
                history.append(attempt_rec)
                final = {"credible": True, "completed": True, "run_id": r["run_id"]}
                break

            # completed but falsified -> diagnose from the physics verdict
            log = _fetch_log(r["run_id"])
            diag = recovery.classify_failure(log, completed=True, skeptic_verdict=sk)
            params_try, change = recovery.apply_correction(params_try, diag)
            attempt_rec.update(stage="f6_skeptic", run_id=r["run_id"],
                               falsified_by=sk.get("falsified_by", []),
                               diagnosis=diag, change=change)
            history.append(attempt_rec)
            if recovery.correction_exhausted(history):
                break

        row.update(attempts=len(history),
                   correction_history=history,
                   credible=final["credible"],
                   completed=final["completed"],
                   outside_envelope=(final.get("credible") is not True),
                   params_final=params_try)
    except Exception as e:
        row.update(error=f"{type(e).__name__}: {e}",
                   correction_history=history, credible=None,
                   outside_envelope=True)
    return _finish(row, t0)


def orchestrate_from_prompt(prompt: str, backend_name: str, recovery: bool = False,
                            client=None) -> dict:
    """v1.1: natural-language request -> Architect plan -> f2..f6 for every
    configuration of the plan (one run, or one per sweep value). A 'clarify'
    or 'unsupported' result is returned without running anything. For a
    temperature sweep the Skeptic's cross-run Arrhenius test is applied to the
    credible runs."""
    from automoose.agents import architect
    t0 = time.time()
    res = architect.plan(prompt, client=client)
    row = {"backend": backend_name, "model": os.environ.get("LLM_MODEL", "?"),
           "provider": os.environ.get("LLM_PROVIDER", "anthropic"), "prompt": prompt,
           "architect_status": res["status"],
           "architect": {k: v for k, v in res.items() if k != "attempts"},
           "architect_attempts": res.get("attempts", [])}
    if res["status"] != "plan":
        row.update(completed=False, credible=None, stage_failed=f"f1_{res['status']}")
        return _finish(row, t0)
    physics, base, sweep = res["physics"], res["params"], res.get("sweep")
    configs = [base] if not sweep else [{**base, sweep["param"]: v} for v in sweep["values"]]
    plan_rec = {k: res[k] for k in ("provenance", "rationale", "assumptions", "objective",
                                    "material", "sweep", "warnings") if k in res}
    runner = orchestrate_with_recovery if recovery else orchestrate
    runs = []
    for c in configs:
        if recovery:
            runs.append(runner(physics, c, backend_name))
        else:
            runs.append(runner(physics, c, backend_name, plan=plan_rec, architect_note=False))
    row["physics"] = physics
    if len(runs) == 1:
        row.update({k: v for k, v in runs[0].items() if k not in ("backend", "model", "provider")})
    else:
        row["runs"] = runs
        row["completed"] = all(r.get("completed") for r in runs)
        row["credible"] = all(r.get("credible") is True for r in runs)
        if sweep["param"] == "T":
            rates = [(c["T"], (r.get("metrics") or {}).get("parabolic_k"))
                     for c, r in zip(configs, runs) if r.get("credible") is True]
            row["arrhenius"] = skeptic.arrhenius_consistency(rates)
    return _finish(row, t0)


def _finish(row: dict, t0: float) -> dict:
    row["total_wall_s"] = round(time.time() - t0, 1)
    return row


def main():
    ap = argparse.ArgumentParser(description="AutoMOOSE headless orchestrator (W7b)")
    ap.add_argument("--physics", default="grain_growth")
    ap.add_argument("--params", default='{"T": 800, "num_grains": 50}')
    ap.add_argument("--backend-name", default=os.environ.get("LLM_MODEL", "model"))
    ap.add_argument("--prompt", default=None,
                    help="v1.1: plan from a natural-language request instead of --params")
    a = ap.parse_args()
    if a.prompt:
        row = orchestrate_from_prompt(a.prompt, a.backend_name)
    else:
        row = orchestrate(a.physics, json.loads(a.params), a.backend_name)
    print(json.dumps(row, indent=2))


if __name__ == "__main__":
    main()
