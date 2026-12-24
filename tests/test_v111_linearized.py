"""v1.1.1: LinearizedInterface uses the copper GBEvolution material consistently.

The v1.0 LinearizedInterface branch copied MOOSE's dimensionless example
constants (gbmob=100, gbwidth=10) into runs with physical-unit time settings,
and its initial interface width (int_width=10) and gate width (gbwidth_li=10)
were left over from those constants. Both now follow wGB, as in MOOSE's copper
reference input (wGB=14 nm, int_width=7)."""
import re

from automoose import plugin_registry as reg
from automoose.plugins.grain_growth import plugin as gg

GG13 = {"dim": 2, "formulation": "LinearizedInterface", "T": 500, "num_grains": 30,
        "nx": 24, "ny": 24, "time_mode": "end_time", "end_time": 4000.0,
        "num_steps": 50, "uniform_refine": 1}


def _int_width(text):
    return float(re.search(r"int_width\s*=\s*([0-9.]+)", text).group(1))


def test_linearized_uses_copper_material_and_matching_int_width():
    s = reg.generate_input("grain_growth", reg.resolve_params("grain_growth", dict(GG13)))
    mat = s[s.index("[Materials]"):]
    assert "type     = GBEvolution" in mat and "gbmob" not in mat
    assert _int_width(s) == 7.0


def test_int_width_follows_wgb_for_both_formulations():
    for form in ("GBEvolution", "LinearizedInterface"):
        s = reg.generate_input("grain_growth", reg.resolve_params(
            "grain_growth", dict(GG13, formulation=form, wGB=20.0)))
        assert _int_width(s) == 10.0, form


def test_gate_uses_wgb_for_linearized():
    p = dict(gg.PLUGIN["params"]); p.update(GG13)
    h = gg._finest_h(p)
    p_coarse = dict(p, wGB=h * 1.5)            # h > w/2 -> error for either formulation
    errs, _ = gg.plausibility(p_coarse)
    assert errs and "under-resolved" in errs[0]
    p_ok = dict(p, wGB=h * 5)                   # h < w/4 -> clean
    assert gg.plausibility(p_ok) == ([], []) or not gg.plausibility(p_ok)[0]


def test_skeptic_ignores_tracker_warmup_zeros(tmp_path):
    """LinearizedInterface runs report grain_tracker=0 on their first steps."""
    from automoose.agents.skeptic import falsify_run
    d = tmp_path / "GGLI"; d.mkdir()
    rows = ["time,DOFs,dt,grain_tracker,n_elements", "0,0,0,30,0",
            "3.1,1,3.1,0,1", "6.2,1,3.1,0,1"]
    t, N = 9.0, 30.0
    for i in range(40):                          # clean 1/N ~ t coarsening
        rows.append(f"{t:.1f},1,3,{round(1/(1/30 + 2e-4*t))},1"); t += 100
    (d / "GGLI.csv").write_text("\n".join(rows) + "\n")
    (d / "run.log").write_text("Solve Converged!\nFinished Executing\n")
    v = falsify_run(d, n0_expected=30)
    assert v["tests"]["T1_monotonicity"]["pass"], v["tests"]["T1_monotonicity"]
    assert v["tests"]["T2_asymptotic"]["pass"]


def test_backend_runs_skeptic_before_narration(tmp_path, monkeypatch):
    """v1.1.1: a completed run is falsified (f6) before it is narrated (f5),
    and the narration prompt carries the binding verdict."""
    import automoose.server as srv
    d = tmp_path / "run"; d.mkdir()
    rows = ["time,DOFs,dt,grain_tracker,n_elements"] + \
           [f"{t},1,1,{n},1" for t, n in [(0, 15), (100, 15), (200, 15), (300, 15)]]
    (d / "run.csv").write_text("\n".join(rows) + "\n")
    (d / "run.log").write_text("Solve Converged!\n")
    rid = "r_test"
    srv._runs[rid] = {"run_dir": str(d), "physics": "grain_growth", "status": "done",
                      "params": {"num_grains": 15, "end_time": 300.0},
                      "metrics": {"grains_final": 15, "parabolic_R2": 0.0}}
    seen = {}

    class FakeLLM:
        def complete(self, system, messages, max_tokens):
            seen["msg"] = messages[0]["content"]; return "ok"
    monkeypatch.setattr(srv, "get_client", lambda: FakeLLM())
    monkeypatch.setattr(srv, "_llm_ready", lambda: True)
    srv._run_skeptic(rid)
    assert srv._runs[rid]["skeptic"]["credible"] is False        # no coarsening -> falsified
    srv._generate_narrative(rid)
    assert "Skeptic verdict (binding): NOT credible" in seen["msg"]
    src = open(srv.__file__).read()
    assert src.index("_run_skeptic(run_id)") < src.index("_generate_narrative(run_id)\n")
    srv._runs.pop(rid, None)
