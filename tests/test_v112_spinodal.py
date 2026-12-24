"""Regression tests for v1.1.2: spinodal solver tolerances, Skeptic S0 and S3."""
import csv
from pathlib import Path

from automoose.agents import skeptic
from automoose.plugins.spinodal import plugin as sp


def _write(d: Path, rows, log=""):
    d.mkdir(parents=True, exist_ok=True)
    with open(d / f"{d.name}.csv", "w", newline="") as f:
        w = csv.writer(f)
        w.writerow(["time", "total_c", "total_energy", "num_features"])
        w.writerows(rows)
    if log:
        (d / "run.log").write_text(log)


def _coarsening_rows(n0=0):
    # composition separates at t ~ 1e3 (domains appear), then coarsens as N ~ t^(-2/3)
    rows = [[0.0, 100.0, 10.0, n0], [500.0, 100.0, 9.9, 0]]
    for i, t in enumerate([1e3, 3e3, 1e4, 3e4, 1e5, 3e5, 1e6]):
        rows.append([t, 100.0, 9.0 - 0.1 * i, max(1, round(40 * (t / 1e3) ** (-2 / 3)))])
    return rows


def test_fecr_input_has_tight_nonlinear_tolerances():
    txt = sp.generate_input(fe_mode="FeCr")
    assert "nl_abs_tol = 1e-11" in txt and "nl_rel_tol = 1e-10" in txt


def test_s3_measured_from_peak_when_initial_count_is_zero(tmp_path):
    d = tmp_path / "run_a"
    _write(d, _coarsening_rows(n0=0))
    v = skeptic.falsify(d, physics="spinodal")
    s3 = v["tests"]["S3_coarsening"]
    assert s3["pass"] and s3["N_peak"] == 40
    assert 0.25 < s3["exponent"] < 0.42   # L = N^(-1/2) ~ t^(1/3)


def test_normal_cutback_messages_are_not_fatal(tmp_path):
    d = tmp_path / "run_b"
    _write(d, _coarsening_rows(), log="Solve Did NOT Converge!\nAborting as solve did not converge\n")
    assert skeptic.falsify(d, physics="spinodal")["tests"]["S0_numerical"]["pass"]


def test_mpi_abort_is_fatal(tmp_path):
    d = tmp_path / "run_c"
    _write(d, _coarsening_rows(), log="application called MPI_Abort(comm, 1)\n")
    assert not skeptic.falsify(d, physics="spinodal")["tests"]["S0_numerical"]["pass"]


def test_parse_results_reports_peak():
    rows = _coarsening_rows()
    cols = {k: [r[i] for r in rows] for i, k in enumerate(["time", "total_c", "total_energy", "num_features"])}
    m = sp.parse_results(cols)
    assert m["domains_initial"] == 0 and m["domains_peak"] == 40 and m["domains_final"] < 40
    assert 0.25 < m["coarsening_exponent"] < 0.42
