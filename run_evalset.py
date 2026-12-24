"""Run the AutoMOOSE evaluation set end-to-end and score it (W6).

Loops the headless orchestrator (W7b) over every task in evalset_grain_growth.json,
applies the objective G1-G5 pass criteria to each result, and writes a scored
report + summary. Run under each backend (config.env) to compare models.

    python run_evalset.py --evalset evalset_grain_growth.json --backend-name Claude

WARNING: each task is a full MOOSE run (minutes each). 25 tasks = hours of wall
time. Intended as a launch-and-collect job, not interactive. Use --limit to smoke
test a few first.
"""
import json, argparse, time, sys
from pathlib import Path

# import the orchestrator's single-task entry point
sys.path.insert(0, str(Path(__file__).resolve().parent))
try:
    from automoose.agents.orchestrator import orchestrate
except Exception:
    orchestrate = None  # allow --dry-run without the package
try:
    from automoose.agents.orchestrator import orchestrate_from_prompt
except Exception:
    orchestrate_from_prompt = None


def score(row: dict) -> dict:
    """Apply G1-G5 objective gates to one orchestrator result row."""
    m = row.get("metrics", {}) or {}
    gi = m.get("grains_initial"); gf = m.get("grains_final")
    r2 = m.get("parabolic_R2");   k  = m.get("parabolic_k")
    g1 = bool(row.get("input_ok"))
    g2 = bool(row.get("completed"))
    g3 = (gi is not None and gf is not None and gf < gi)
    g4 = (isinstance(r2, (int, float)) and r2 >= 0.90)
    g5 = (isinstance(k, (int, float)) and k > 0)
    gates = {"G1_input_valid": g1, "G2_completed": g2, "G3_coarsened": g3,
             "G4_kinetics": g4, "G5_positive_rate": g5}
    return {"gates": gates, "success": all(gates.values()),
            "g1_method": row.get("g1_method", "nonempty")}


def plan_accuracy(plan: dict, task: dict) -> dict:
    """Per-field comparison of an Architect plan with the task's gold params.
    Only fields the plugin lets the Architect set are scored; gold fields the
    plan leaves out count as correct when the plugin default equals the gold
    value. A sweep counts as matching when the gold value is among its values."""
    from automoose import plugin_registry as reg
    p = reg.get(task["physics"]) or {}
    spec = p.get("param_spec") or {}
    if plan.get("status") != "plan" or plan.get("physics") != task["physics"]:
        return {"status": plan.get("status"), "physics_ok": plan.get("physics") == task["physics"],
                "fields": {}, "n_correct": 0, "n_fields": 0}
    got = {**p.get("params", {}), **reg.resolve_params(task["physics"], plan.get("params", {}))}
    sw = plan.get("sweep") or {}
    fields = {}
    for k, v in task["params"].items():
        if k not in spec or k == "preset":
            continue
        if sw and sw.get("param") == k:
            ok = any(abs(float(x) - float(v)) < 1e-9 for x in sw.get("values", []))
        elif isinstance(v, (int, float)) and not isinstance(v, bool):
            ok = isinstance(got.get(k), (int, float)) and abs(float(got[k]) - float(v)) <= 1e-9 * max(1, abs(v))
        else:
            ok = got.get(k) == v
        fields[k] = ok
    return {"status": "plan", "physics_ok": True, "fields": fields,
            "n_correct": sum(fields.values()), "n_fields": len(fields)}


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--evalset", default="evalset_grain_growth.json")
    ap.add_argument("--backend-name", default="model")
    ap.add_argument("--limit", type=int, default=0, help="run only first N tasks (smoke test)")
    ap.add_argument("--out", default="evalset_results.json")
    ap.add_argument("--dry-run", action="store_true", help="list tasks without running")
    ap.add_argument("--from-prompt", action="store_true",
                    help="v1.1: plan each task from its natural-language prompt (Architect) "
                         "instead of passing its structured params; also scores plan accuracy")
    ap.add_argument("--plan-only", action="store_true",
                    help="with --from-prompt: score the plans against the gold params without running MOOSE")
    a = ap.parse_args()

    es = json.loads(Path(a.evalset).read_text())
    tasks = es["tasks"][: a.limit] if a.limit else es["tasks"]

    if a.dry_run or orchestrate is None:
        for t in tasks:
            print(f"{t['id']:<6} [{t['regime']:<16}] T={t['params'].get('T'):<4} "
                  f"n={t['params'].get('num_grains'):<4} :: {t['prompt'][:60]}")
        print(f"\n{len(tasks)} tasks. (dry-run: not executed)")
        return

    results, t0 = [], time.time()
    for i, t in enumerate(tasks, 1):
        print(f"[{i}/{len(tasks)}] {t['id']} {t['regime']} ...", flush=True)
        try:
            if a.from_prompt and a.plan_only:
                from automoose.agents import architect
                res = architect.plan(t["prompt"])
                row = {"architect_status": res["status"],
                       "architect": {k: v for k, v in res.items() if k != "attempts"}}
            elif a.from_prompt:
                row = orchestrate_from_prompt(t["prompt"], a.backend_name)
            else:
                row = orchestrate(t["physics"], t["params"], a.backend_name)
        except Exception as e:
            row = {"error": f"{type(e).__name__}: {e}", "completed": False, "input_ok": False}
        s = score(row) if not a.plan_only else {"gates": {}, "success": None}
        if a.from_prompt:
            s["plan_accuracy"] = plan_accuracy(row.get("architect", {}), t)
        results.append({"id": t["id"], "regime": t["regime"], "prompt": t["prompt"],
                        "row": row, **s})
        print(f"      success={s['success']}  gates={ {g:int(v) for g,v in s['gates'].items()} }")

    succ = sum(bool(r["success"]) for r in results)
    by_regime = {}
    for r in results:
        d = by_regime.setdefault(r["regime"], [0, 0])
        d[1] += 1; d[0] += int(bool(r["success"]))
    report = {
        "backend": a.backend_name, "evalset": es["name"], "n_tasks": len(results),
        "n_success": succ, "success_rate": round(succ / len(results), 3),
        "by_regime": {k: f"{v[0]}/{v[1]}" for k, v in by_regime.items()},
        "wall_minutes": round((time.time() - t0) / 60, 1),
        "results": results,
    }
    if a.from_prompt:
        pa = [r["plan_accuracy"] for r in results]
        nf = sum(x["n_fields"] for x in pa)
        report["plan_summary"] = {
            "status_counts": {st: sum(x["status"] == st for x in pa)
                              for st in ("plan", "clarify", "unsupported", None)},
            "field_accuracy": round(sum(x["n_correct"] for x in pa) / nf, 3) if nf else None,
            "plans_fully_correct": sum(x["n_fields"] > 0 and x["n_correct"] == x["n_fields"] for x in pa)}
        print("plan summary:", report["plan_summary"])
    Path(a.out).write_text(json.dumps(report, indent=2))
    print(f"\n=== {a.backend_name}: {succ}/{len(results)} succeeded "
          f"({report['success_rate']*100:.0f}%) in {report['wall_minutes']} min ===")
    for k, v in report["by_regime"].items():
        print(f"  {k:<18} {v}")
    print(f"\nWrote {a.out}")


if __name__ == "__main__":
    main()
