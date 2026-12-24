"""Provenance capture must never raise and must record the software stack."""
from automoose.provenance import software_provenance


def test_provenance_missing_executable_does_not_raise():
    d = software_provenance("/nonexistent/phase_field-opt")
    assert set(d) >= {"automoose", "python", "packages", "moose", "env"}
    assert d["moose"]["exec"] == "/nonexistent/phase_field-opt"
    assert d["moose"]["version_output"] is None
    assert "mcp" in d["packages"]
