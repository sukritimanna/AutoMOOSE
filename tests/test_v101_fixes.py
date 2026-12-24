"""Regression tests for the v1.0.1 bug fixes.

1. Reviewer verdict: v1.0 set ``valid = "valid" in review.lower()``, which is
   also true for "invalid". v1.0.1 reads an explicit ``VERDICT:`` token.
2. Kinetics fit: the grain-growth plugin regressed 1/N^2 against t while the
   Skeptic and the scorer use 1/N. v1.0.1 regresses 1/N (2D: d^2 ~ A/N).
3. Gate G1: v1.0 counted any non-empty input as valid. v1.0.1 asks MOOSE to
   parse the input (``--check-input``) through the new /check_input endpoint.
4. Narration and /chat no longer require an Anthropic key specifically.

All tests run offline: no MOOSE build and no LLM call.
"""
import os
import stat
import importlib

import pytest

from automoose.agents.orchestrator import parse_verdict


# ── 1. Reviewer verdict ─────────────────────────────────────────────────────
@pytest.mark.parametrize("text,expected", [
    ("VERDICT: VALID. Parabolic kinetics recovered.", True),
    ("VERDICT: INVALID. No grain reduction.", False),
    ("verdict: invalid - R2 is low", False),
    ("**VERDICT: VALID** grains coarsen as expected", True),
    ("The run looks invalid.", None),          # v1.0 would have said True
    ("The run is valid.", None),               # no token -> not decided
    ("", None),
])
def test_parse_verdict(text, expected):
    assert parse_verdict(text) is expected


# ── 2. Kinetics fit uses 1/N ────────────────────────────────────────────────
def test_parse_results_fits_inverse_N():
    from automoose.plugins.grain_growth import plugin
    k_true, inv0 = 2.0e-4, 1.0 / 400
    t = [float(i * 50) for i in range(20)]
    n = [1.0 / (inv0 + k_true * ti) for ti in t]   # exact 1/N = inv0 + k t
    m = plugin.parse_results({"time": t, "grain_tracker": n})
    assert m["kinetics_fit"] == "1/N vs t"
    assert m["parabolic_k"] == pytest.approx(k_true, rel=1e-6)
    assert m["parabolic_R2"] == pytest.approx(1.0, abs=1e-6)
    assert m["inv_N_series"][0] == pytest.approx(inv0)


# ── 3. G1 via --check-input ─────────────────────────────────────────────────
def _fake_moose(tmp_path, exit_code):
    exe = tmp_path / f"fake-moose-{exit_code}"
    exe.write_text(f"#!/bin/sh\necho 'fake check-input'\nexit {exit_code}\n")
    exe.chmod(exe.stat().st_mode | stat.S_IEXEC)
    return str(exe)


@pytest.fixture
def client(tmp_path, monkeypatch):
    fastapi = pytest.importorskip("fastapi")
    from fastapi.testclient import TestClient
    monkeypatch.setenv("RUNS_DIR", str(tmp_path / "runs"))
    import automoose.server as server
    server = importlib.reload(server)
    server.registry.load_all()
    return server, TestClient(server.app)


@pytest.mark.parametrize("code,ok", [(0, True), (1, False)])
def test_check_input_endpoint(client, tmp_path, monkeypatch, code, ok):
    server, c = client
    key = server.registry.get_executable_key("grain_growth")
    monkeypatch.setenv(key, _fake_moose(tmp_path, code))
    r = c.post("/check_input", json={"physics": "grain_growth", "params": {}})
    assert r.status_code == 200
    body = r.json()
    assert body["checked"] is True and body["check_ok"] is ok
    assert body["line_count"] > 0


def test_check_input_without_moose(client, monkeypatch):
    server, c = client
    monkeypatch.delenv(server.registry.get_executable_key("grain_growth"), raising=False)
    body = c.post("/check_input", json={"physics": "grain_growth", "params": {}}).json()
    assert body["checked"] is False and body["check_ok"] is None


def test_f2_input_records_g1_method(monkeypatch):
    from automoose.agents import orchestrator as o
    monkeypatch.setattr(o, "_http", lambda m, p, b=None: {
        "line_count": 120, "checked": True, "check_ok": False, "message": "bad block"})
    r = o.f2_input("grain_growth", {})
    assert r["input_ok"] is False and r["g1_method"] == "check-input"
    monkeypatch.setattr(o, "_http", lambda m, p, b=None: {
        "line_count": 120, "checked": False, "check_ok": None, "message": ""})
    r = o.f2_input("grain_growth", {})
    assert r["input_ok"] is True and r["g1_method"] == "nonempty"


# ── 4. LLM gate is provider-neutral ─────────────────────────────────────────
def test_llm_ready_accepts_any_backend(client, monkeypatch):
    server, _ = client
    for v in ("LLM_API_KEY", "LLM_BASE_URL"):
        monkeypatch.delenv(v, raising=False)
    monkeypatch.setattr(server, "ANTHROPIC_KEY", "")
    assert server._llm_ready() is False
    monkeypatch.setenv("LLM_BASE_URL", "http://localhost:8001/v1")   # e.g. vLLM
    assert server._llm_ready() is True


# ── 5. The three kinetics fits agree (plugin, Skeptic, scorer) ──────────────
def test_three_kinetics_fits_agree():
    import random
    from automoose.plugins.grain_growth import plugin
    from automoose.agents import skeptic
    import score_evalset
    rnd = random.Random(3)
    t = [float(i * 40 + 40) for i in range(25)]
    n = [max(1.0, 1.0 / (1 / 300 + 1.5e-4 * ti) * (1 + 0.01 * rnd.uniform(-1, 1))) for ti in t]
    k_plugin = plugin.parse_results({"time": t, "grain_tracker": n})["parabolic_k"]
    k_skeptic = skeptic._linfit(t, [1.0 / x for x in n])[0]
    r2_s, k_score = score_evalset._parabolic_fit(t, n)
    assert k_plugin == pytest.approx(k_skeptic, rel=1e-9)
    assert k_plugin == pytest.approx(k_score, rel=1e-9)


# ── 6. Interpretation prompt comes from the plugin ──────────────────────────
def test_interpretation_prompt_is_plugin_supplied():
    from automoose import plugin_registry as reg
    reg.load_all()
    gg, sp = reg.get("grain_growth"), reg.get("spinodal")
    assert "Burke-Turnbull" in gg["interpretation_prompt"]
    assert "Cahn-Hilliard" in sp["interpretation_prompt"]
    assert "Burke-Turnbull" not in sp["interpretation_prompt"]


# ── 7. Custom endpoint honoured in anthropic mode ───────────────────────────
def test_anthropic_client_uses_base_url(monkeypatch):
    anthropic = pytest.importorskip("anthropic")
    from automoose.llm.client import LLMClient
    c = LLMClient(provider="anthropic", api_key="x", base_url="http://proxy.local:9000")
    assert str(c._anthropic().base_url).startswith("http://proxy.local:9000")
