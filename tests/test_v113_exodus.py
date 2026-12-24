"""v1.1.3: the grain-growth template writes Exodus field output (Nemesis instead when requested)."""
from automoose.plugins.grain_growth import plugin as gg


def _outputs(**kw):
    s = gg.generate_input(run_name="t", **kw)
    return s[s.index("[Outputs]"):].split("\n[]")[0]


def test_exodus_written_by_default():
    out = _outputs()
    assert "exodus    = true" in out
    assert "interval" not in out  # a bare interval aborts MOOSE ('unused parameter')


def test_nemesis_replaces_exodus():
    out = _outputs(use_nemesis=True)
    assert "nemesis = true" in out
    assert "exodus" not in out
