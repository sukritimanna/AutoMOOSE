# Figure scripts for the AutoMOOSE papers

These scripts redraw three figures of the Digital Discovery paper
(DD-ART-08-2026-000591, second revision) from the data in `data/`. Each script
writes its PDF next to itself and prints the numbers quoted in the figure's
caption, so the caption can be checked against the data.

| Script | Figure | What it shows |
|---|---|---|
| `make_fig4.py` | Fig. 4 | Fe–Cr spinodal decomposition at 500 °C: six composition maps of one run, and the Skeptic invariants S1–S3 and the extreme compositions for all 15 runs at the v1.1.2 solver tolerances |
| `make_fig7.py` | Fig. 7 | The 450 K grain-growth worked example: grain maps at 0, 500, 1000, 2000 and 4000 ns, the grain count, and the areas of the two grains that vanish |
| `make_fig8.py` | Fig. 8 | Grain-growth kinetics: grain maps after 4000 ns at 450, 600 and 750 K, N(t) for the AutoMOOSE and human-written inputs, and both Arrhenius fits |

## Running

```bash
python validation/figures/make_fig4.py
python validation/figures/make_fig7.py
python validation/figures/make_fig8.py
```

Needs Python 3.8+, numpy, pandas, scipy and matplotlib. The figures use the
TeX Gyre Heros font (a Helvetica clone, in `fonts-texgyre` or TeX Live). Without
it, matplotlib falls back to its default font and prints a warning; the data are
unaffected.

## Data

| Path in `data/` | Contents | Used by |
|---|---|---|
| `fecr_fig4_data.npz` | Per-run time series (Cr mass, free energy, domain count, extreme compositions) of the 15 Fe–Cr runs, the same run at the earlier tolerance, and six composition snapshots of seed 42, noise 0.02 | Fig. 4 |
| `automoose_runs/grain_growth_T{300,450,600,750}.csv` | GrainTracker output of the AutoMOOSE runs (15 grains, 12×12 mesh, rand_seed 42) | Fig. 8 |
| `manual_run/{450,600,750}K/human_reference_T*.csv` | GrainTracker output of the human-written reference runs | Fig. 8 |
| `worked_exodus/T450/worked_T450_exodus.e`, `.e-s002` … `.e-s005`, `.csv` | Exodus output (t = 0, 500, 1000, 2000, 4000 ns) and GrainTracker CSV of the 450 K worked example | Figs. 7, 8 |
| `worked_exodus/T{600,750}/worked_T*_exodus.e-s005` | Exodus output at 4000 ns at 600 and 750 K | Fig. 8 |

The Exodus files come from reruns of the worked-example inputs with Exodus output
switched on. Their grain counts match the CSVs in `automoose_runs/` at every
50 ns checkpoint at 450 and 750 K, and at 79 of 81 at 600 K (a one-step timing
difference); all three agree at 4000 ns.

The human-written 300 K run is not included (its CSV was not found), so Fig. 8c
plots 450–750 K only.
