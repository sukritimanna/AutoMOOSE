"""v1.1 Architect and pre-run gate.

The language model is replaced by a scripted fake client, so every path
(plan, clarify, unsupported, repair round, locked parameter, invented
provenance, material rule, gate rejection, sweep) is tested offline.
"""
import json

import pytest

from automoose import plugin_registry as reg
from automoose.agents import architect


class FakeLLM:
    """Returns the queued replies in order and records what it was sent."""
    def __init__(self, *replies):
        self.replies = [r if isinstance(r, str) else json.dumps(r) for r in replies]
        self.calls = []

    def complete(self, system, messages, max_tokens=None):
        self.calls.append({"system": system, "messages": list(messages)})
        return self.replies.pop(0)


def gg_plan(params, prov, **kw):
    return {"status": "plan", "physics": "grain_growth", "material": "Cu",
            "objective": kw.get("objective", "microstructure"), "params": params,
            "provenance": prov, "rationale": kw.get("rationale", {}),
            "sweep": kw.get("sweep"), "questions": [], "assumptions": ["2D isotropic Cu"]}


@pytest.fixture(autouse=True)
def _registry():
    reg.load_all()


# ── plan ────────────────────────────────────────────────────────────────────
def test_plan_with_user_and_inferred_values():
    llm = FakeLLM(gg_plan({"T": 600, "num_grains": 50, "dim": 2},
                          {"T": "user", "num_grains": "user", "dim": "inferred"},
                          rationale={"dim": "no dimension given; 2D is the validated default"}))
    r = architect.plan("Simulate grain growth in copper at 600 K starting from 50 grains.", client=llm)
    assert r["status"] == "plan" and r["repairs"] == 0
    assert r["params"] == {"T": 600.0, "num_grains": 50, "dim": 2}
    assert r["provenance"]["T"] == "user" and r["provenance"]["dim"] == "inferred"
    assert r["provenance"]["GBenergy"] == "default"          # material stays validated Cu
    assert "dim" in r["rationale"]


def test_system_prompt_is_generated_from_schema():
    sp = architect.system_prompt()
    assert 'Plugin "grain_growth"' in sp and 'Plugin "spinodal"' in sp
    assert "only if the user states a value" in sp           # material rule visible
    assert "3D · quick" not in sp                             # preset that fails the gate
    assert "ferro" in sp.split("Not supported")[1]            # stubs listed as unsupported


# ── unsupported / clarify ───────────────────────────────────────────────────
def test_unsupported_physics_is_abstained():
    llm = FakeLLM({"status": "plan", "physics": "ferro", "params": {}, "provenance": {}})
    r = architect.plan("Simulate ferroelectric domains in a PbTiO3 film.", client=llm)
    assert r["status"] == "unsupported" and "grain_growth" in r["available"]


def test_clarify_passes_through():
    llm = FakeLLM({"status": "clarify", "physics": "grain_growth",
                   "questions": ["Which temperature?"]})
    r = architect.plan("Grain growth please.", client=llm)
    assert r["status"] == "clarify" and r["questions"] == ["Which temperature?"]


def test_kinetics_without_user_temperature_needs_clarification():
    llm = FakeLLM(gg_plan({"T": 600}, {"T": "inferred"}, objective="rate_constant",
                          rationale={"T": "typical"}))
    r = architect.plan("Give me the coarsening rate constant of copper.", client=llm)
    assert r["status"] == "clarify" and "temperature" in r["questions"][0].lower()


def test_activation_energy_needs_three_temperatures():
    llm = FakeLLM(gg_plan({}, {}, objective="activation_energy",
                          sweep={"param": "T", "values": [500, 600]}))
    r = architect.plan("Activation energy of grain growth in Cu from 500 K and 600 K.", client=llm)
    assert r["status"] == "clarify"


def test_activation_energy_sweep_plan():
    llm = FakeLLM(gg_plan({"num_grains": 30}, {"num_grains": "user"}, objective="activation_energy",
                          sweep={"param": "T", "values": [500, 600, 700]}))
    r = architect.plan("Fit the activation energy for Cu grain growth at 500, 600 and 700 K, 30 grains.",
                       client=llm)
    assert r["status"] == "plan"
    assert r["sweep"] == {"param": "T", "values": [500.0, 600.0, 700.0], "provenance": "user"}


def test_unvalidated_material_needs_parameters():
    llm = FakeLLM(gg_plan({"T": 600}, {"T": "user"}) | {"material": "Ni"})
    r = architect.plan("Grain growth in nickel at 600 K.", client=llm)
    assert r["status"] == "clarify" and "Cu" in r["questions"][0]


# ── validation errors and the repair round ──────────────────────────────────
def test_locked_parameter_triggers_repair():
    bad = gg_plan({"T": 600, "nl_rel_tol": 1e-6}, {"T": "user", "nl_rel_tol": "inferred"})
    good = gg_plan({"T": 600}, {"T": "user"})
    llm = FakeLLM(bad, good)
    r = architect.plan("Copper grain growth at 600 K.", client=llm)
    assert r["status"] == "plan" and r["repairs"] == 1
    assert "nl_rel_tol is locked" in llm.calls[1]["messages"][-1]["content"]


def test_invented_user_provenance_is_rejected():
    bad = gg_plan({"T": 650}, {"T": "user"})
    llm = FakeLLM(bad, bad)
    r = architect.plan("Copper grain growth at 600 K.", client=llm)
    assert r["status"] == "clarify"
    assert any("does not appear in the request" in e for e in r["errors"])


def test_material_parameter_only_from_user():
    bad = gg_plan({"T": 600, "GBenergy": 0.9}, {"T": "user", "GBenergy": "inferred"})
    ok = gg_plan({"T": 600, "GBenergy": 0.9}, {"T": "user", "GBenergy": "user"})
    r = architect.plan("Cu grain growth at 600 K.", client=FakeLLM(bad, bad))
    assert r["status"] == "clarify"
    r = architect.plan("Cu grain growth at 600 K with a boundary energy of 0.9 J/m^2.",
                       client=FakeLLM(ok))
    assert r["status"] == "plan" and r["provenance"]["GBenergy"] == "user"


def test_bounds_and_gate_reject_implausible_plans():
    too_hot = gg_plan({"T": 2000}, {"T": "user"})
    r = architect.plan("Cu grain growth at 2000 K.", client=FakeLLM(too_hot, too_hot))
    assert r["status"] == "clarify" and any("above the admissible maximum" in e for e in r["errors"])
    crowded = gg_plan({"T": 600, "num_grains": 5000}, {"T": "user", "num_grains": "user"})
    r = architect.plan("Cu at 600 K with 5000 grains.", client=FakeLLM(crowded, crowded))
    assert any("grains too small" in e for e in r["errors"])


def test_non_json_reply_gets_one_repair():
    llm = FakeLLM("Sure! Here is the plan: T=600", gg_plan({"T": 600}, {"T": "user"}))
    r = architect.plan("Cu grain growth at 600 K.", client=llm)
    assert r["status"] == "plan" and r["repairs"] == 1


def test_numbers_in_prompt():
    nums = architect.numbers_in("M0 = 2.5e-6 m^4/Js, Q = 0.23 eV, 1,000 nm and 3 x 10^-5")
    for v in (2.5e-6, 0.23, 1000.0, 3e-5):
        assert any(abs(n - v) < 1e-12 for n in nums)


# ── gate on the structured path ─────────────────────────────────────────────
def test_benchmark_tasks_and_2d_presets_pass_the_gate():
    tasks = json.load(open("validation/evalset_grain_growth_prod.json"))["tasks"]
    assert all(not reg.gate("grain_growth", t["params"])["errors"] for t in tasks)
    for name in ("2D · quick", "2D · standard", "2D · 100 grains", "2D · random IC", "2D · linearized"):
        assert not reg.gate("grain_growth", {"preset": name})["errors"], name


def test_gate_spinodal_composition():
    g = reg.gate("spinodal", {"c0": 0.1})
    assert not g["errors"] and any("spinodal window" in w for w in g["warnings"])
    assert reg.gate("spinodal", {"c0": 0.01, "noise": 0.02})["errors"]


def test_run_endpoint_blocks_gate_errors(tmp_path, monkeypatch):
    pytest.importorskip("fastapi")
    import importlib
    from fastapi.testclient import TestClient
    monkeypatch.setenv("RUNS_DIR", str(tmp_path / "runs"))
    import automoose.server as server
    server = importlib.reload(server)
    c = TestClient(server.app)
    r = c.post("/run", json={"physics": "grain_growth", "params": {"T": 5000}})
    assert r.status_code == 422 and "gate" in r.json()["detail"]
    r = c.post("/check_input", json={"physics": "grain_growth", "params": {"num_grains": 9000}})
    assert r.json()["check_ok"] is False and r.json()["gate"]["errors"]


def test_plan_endpoint_uses_architect(tmp_path, monkeypatch):
    pytest.importorskip("fastapi")
    import importlib
    from fastapi.testclient import TestClient
    monkeypatch.setenv("RUNS_DIR", str(tmp_path / "runs"))
    monkeypatch.setenv("LLM_BASE_URL", "http://fake")
    import automoose.server as server
    server = importlib.reload(server)
    fake = FakeLLM({"status": "clarify", "physics": None, "questions": ["Which physics?"]})
    monkeypatch.setattr("automoose.llm.get_client", lambda: fake)
    r = TestClient(server.app).post("/plan", json={"prompt": "simulate something"})
    assert r.status_code == 200 and r.json()["status"] == "clarify"


# ── orchestrator from a prompt ──────────────────────────────────────────────
def test_orchestrate_from_prompt_clarify_runs_nothing(monkeypatch):
    from automoose.agents import orchestrator as o
    called = []
    monkeypatch.setattr(o, "_http", lambda *a, **k: called.append(a) or {})
    llm = FakeLLM({"status": "clarify", "physics": "grain_growth", "questions": ["Which T?"]})
    row = o.orchestrate_from_prompt("grain growth", "fake", client=llm)
    assert row["architect_status"] == "clarify" and row["stage_failed"] == "f1_clarify"
    assert called == []


def test_orchestrate_from_prompt_sweep_runs_each_value(monkeypatch):
    from automoose.agents import orchestrator as o
    seen = []
    def fake_orchestrate(physics, params, backend, plan=None, architect_note=True):
        seen.append(params["T"])
        return {"completed": True, "credible": True,
                "metrics": {"parabolic_k": 1e-4 * 2.718 ** (-0.23 / (8.617e-5 * params["T"]))}}
    monkeypatch.setattr(o, "orchestrate", fake_orchestrate)
    llm = FakeLLM(gg_plan({}, {}, objective="activation_energy",
                          sweep={"param": "T", "values": [500, 600, 700]}))
    row = o.orchestrate_from_prompt("Activation energy of Cu grain growth at 500, 600, 700 K", "fake",
                                    client=llm)
    assert seen == [500.0, 600.0, 700.0]
    assert row["arrhenius"]["pass"] and abs(row["arrhenius"]["Q_eV"] - 0.23) < 0.01
