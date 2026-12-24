"""Draw DD Fig. 8 (grain-growth kinetics, AutoMOOSE vs human-written inputs).

Run from anywhere: python validation/figures/make_fig8.py [data_dir]
Reads, from data/ next to this script (or data_dir):
  automoose_runs/grain_growth_T{300,450,600,750}.csv     (AutoMOOSE runs, n15, 12x12, rand_seed 42)
  manual_run/{450,600,750}K/human_reference_T*.csv      (human-written reference runs)
  worked_exodus/T450/worked_T450_exodus.e               (t = 0 map)
  worked_exodus/T{450,600,750}/worked_T*_exodus.e-s005  (t = 4000 ns maps)
Writes Fig_8_kinetics_v2.pdf next to this script. Needs numpy, pandas, scipy, matplotlib.
"""
import sys
from pathlib import Path
import numpy as np
import pandas as pd
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import matplotlib.tri as mtri
from matplotlib.lines import Line2D
from matplotlib.collections import PolyCollection
from scipy.io import netcdf_file

HERE = Path(__file__).resolve().parent
DATA = Path(sys.argv[1]).resolve() if len(sys.argv) > 1 else HERE / "data"
plt.rcParams.update({
    "font.family": "TeX Gyre Heros", "font.size": 8, "axes.labelsize": 8,
    "axes.titlesize": 8, "xtick.labelsize": 7, "ytick.labelsize": 7,
    "legend.fontsize": 7, "legend.frameon": False, "axes.spines.top": False,
    "axes.spines.right": False, "xtick.direction": "out", "ytick.direction": "out",
    "svg.fonttype": "none", "pdf.fonttype": 42, "mathtext.fontset": "custom",
    "mathtext.rm": "TeX Gyre Heros", "mathtext.it": "TeX Gyre Termes:italic",
    "mathtext.default": "regular"})

auto = {T: DATA / f"automoose_runs/grain_growth_T{T}.csv" for T in (300, 450, 600, 750)}
hum = {T: DATA / f"manual_run/{T}K/human_reference_T{T}.csv" for T in (450, 600, 750)}
EX = DATA / "worked_exodus"
COL = {300: "#1f2a5c", 450: "#2c7fd6", 600: "#d95f02", 750: "#e6a100"}
TXT = {300: "#1f2a5c", 450: "#1f6fc4", 600: "#c05400", 750: "#9a6b00"}
PAL = ["#9ecae1", "#fdae6b", "#a1d99b", "#bcbddc", "#fdd0a2", "#c7e9c0", "#fa9fb5", "#d9d9d9",
       "#6baed6", "#fd8d3c", "#74c476", "#9e9ac8", "#fcbba1", "#c6dbef", "#e7cb94"]
kB, N0, DY = 8.617333e-5, 15, 250.0   # DY: periodic view shift in y (nm)


def load(p):
    df = pd.read_csv(p)
    return df["time"].values, df["grain_tracker"].values.astype(float)


def fit(t, N):
    """1/N - 1/N0 = k t, least squares through the origin; returns k and its SE."""
    y = 1 / N - 1 / N0
    k = (t @ y) / (t @ t)
    se = np.sqrt(((y - k * t) ** 2).sum() / (len(t) - 1) / (t @ t))
    return k, se


def grains(path):
    f = netcdf_file(path, "r", mmap=False); v = f.variables
    en = [b"".join(r).decode().strip("\x00").strip() for r in v["name_elem_var"][:]]
    nn = [b"".join(r).decode().strip("\x00").strip() for r in v["name_nod_var"][:]]
    ug = np.rint(v[f"vals_elem_var{en.index('unique_grains') + 1}eb1"][0]).astype(int)
    bn = v[f"vals_nod_var{nn.index('bnds') + 1}"][0].copy()
    x = v["coordx"][:].copy(); y = v["coordy"][:].copy(); c = v["connect1"][:].astype(int) - 1
    f.close()
    tri = np.vstack([c[:, [0, 1, 2]], c[:, [0, 2, 3]]])
    return np.stack([x[c], y[c]], -1), ug, mtri.Triangulation(x, y, tri), bn


A = {T: load(p) for T, p in auto.items()}
Hm = {T: load(p) for T, p in hum.items()}
maps = [("t = 0 ns", grains(EX / "T450/worked_T450_exodus.e"), None),
        ("450 K", grains(EX / "T450/worked_T450_exodus.e-s005"), 450),
        ("600 K", grains(EX / "T600/worked_T600_exodus.e-s005"), 600),
        ("750 K", grains(EX / "T750/worked_T750_exodus.e-s005"), 750)]

fig = plt.figure(figsize=(7.2, 4.5))
gs = fig.add_gridspec(2, 1, height_ratios=[1.0, 1.15], hspace=0.42, left=0.062, right=0.99, top=0.925, bottom=0.10)
top = gs[0].subgridspec(1, 5, width_ratios=[1, 0.12, 1, 1, 1], wspace=0.10)
bot = gs[1].subgridspec(1, 4, width_ratios=[1, 1, 0.30, 1.05], wspace=0.06)
mp = []
for i, (lab, (pol, ug, tr, bn), T) in enumerate(maps):
    ax = fig.add_subplot(top[0, 0 if i == 0 else i + 1]); mp.append(ax)
    for oy in (DY - 1000, DY):
        P = pol.copy(); P[..., 1] += oy
        ax.add_collection(PolyCollection(P, facecolors=[PAL[g % len(PAL)] for g in ug], edgecolors="face", linewidths=0.15, rasterized=True))
        ax.tricontour(mtri.Triangulation(tr.x, tr.y + oy, tr.triangles), bn, levels=[0.75], colors="#303030", linewidths=0.5)
    ax.set_xlim(0, 1000); ax.set_ylim(0, 1000); ax.set_aspect("equal"); ax.set_xticks([]); ax.set_yticks([])
    for s in ax.spines.values():
        s.set_visible(True); s.set_linewidth(1.0 if T else 0.5); s.set_color(COL[T] if T else "#808080")
    c = TXT[T] if T else "k"
    ax.text(0.0, 1.02, lab, transform=ax.transAxes, ha="left", va="bottom", fontsize=8, color=c)
    ax.text(1.0, 1.02, f"N = {np.unique(ug).size}", transform=ax.transAxes, ha="right", va="bottom", fontsize=8, fontweight="bold", color=c)
    if i == 0:
        ax.plot([60, 310], [70, 70], color="k", lw=1.6, solid_capstyle="butt")
        ax.text(185, 100, "250 nm", ha="center", va="bottom", fontsize=7, bbox=dict(boxstyle="square,pad=0.1", fc="white", ec="none", alpha=0.85))
fig.text(0.012, 0.99, "a", fontsize=9, fontweight="bold", va="top")
fig.text(mp[1].get_position().x0, 0.99, "After 4000 ns", fontsize=8, va="top", color="#404040")

axs = [fig.add_subplot(bot[0, 0]), fig.add_subplot(bot[0, 1]), fig.add_subplot(bot[0, 3])]
for ax, D, lab in ((axs[0], A, "AutoMOOSE input"), (axs[1], Hm, "Human-written input")):
    for T, (t, N) in D.items():
        ax.step(t, N, where="post", color=COL[T], lw=1.1)
        if T > 300:
            k, _ = fit(t, N); tt = np.linspace(0, 4000, 200)
            ax.plot(tt, 1 / (1 / N0 + k * tt), "--", color="#404040", lw=0.6, zorder=3)
        ax.text(4120, N[-1] + {300: 0.55, 450: -0.75}.get(T, 0), f"{T} K", color=TXT[T], fontsize=7, va="center", ha="left")
    ax.set_xlim(-80, 4800); ax.set_ylim(1.5, 16.2)
    ax.set_xticks([0, 1000, 2000, 3000, 4000]); ax.set_xticklabels(["0", "", "2000", "", "4000"])
    ax.set_yticks([3, 6, 9, 12, 15]); ax.set_xlabel("Time (ns)"); ax.set_title(lab, loc="left")
axs[0].set_ylabel("Number of grains N"); axs[1].tick_params(labelleft=False)
axs[0].legend(handles=[Line2D([], [], color="#404040", lw=0.6, ls="--")], labels=["1/N fit"], loc="lower left", handlelength=1.8, borderaxespad=0.2)

ax = axs[2]; Ts = np.array([450, 600, 750]); xx = np.linspace(1.25, 2.32, 20); out = []
for D, mk, filled, ls in ((A, "o", True, "-"), (Hm, "s", False, "--")):
    ks, ses = np.array([fit(*D[T]) for T in Ts]).T
    p = np.polyfit(1 / Ts, np.log(ks), 1); out.append(-p[0] * kB)
    ax.plot(xx, np.polyval(p, xx / 1000) + np.log(1e6), ls, color="#404040", lw=0.8, zorder=1)
    for xi, yi, e, T in zip(1000 / Ts, np.log(ks * 1e6), ses / ks, Ts):
        ax.errorbar(xi, yi, yerr=e, fmt=mk, ms=4.5, mfc=COL[T] if filled else "white", mec="k" if filled else COL[T],
                    mew=0.4 if filled else 0.9, ecolor="k", elinewidth=0.6, zorder=3)
ax.legend(handles=[Line2D([], [], color="#404040", marker="o", ms=4, mfc="#808080", mec="k", mew=0.4, lw=0.8),
                   Line2D([], [], color="#404040", marker="s", ms=4, mfc="white", mec="#404040", ls="--", lw=0.8)],
          labels=[f"AutoMOOSE, Q$_{{fit}}$ = {out[0]:.3f} eV", f"human-written, Q$_{{fit}}$ = {out[1]:.3f} eV"],
          loc="lower left", handlelength=2.0, borderaxespad=0.2, labelspacing=0.3)
ax.set_xlim(1.25, 2.32); ax.set_ylim(-1.4, 4.6)
ax.set_xticks([1.4, 1.6, 1.8, 2.0, 2.2]); ax.set_xticklabels(["1.4", "", "1.8", "", "2.2"])
ax.set_xlabel("1000/T (K$^{-1}$)"); ax.set_ylabel("ln k  (10$^{-6}$ ns$^{-1}$)"); ax.set_title("Arrhenius fit of k(T)", loc="left")
for ax, l in zip(axs, "bcd"):
    pa = ax.get_position()
    xl = 0.012 if l == "b" else (pa.x0 - 0.008 if l == "c" else pa.x0 - 0.062)
    fig.text(xl, pa.y1 + 0.045, l, fontsize=9, fontweight="bold", ha="left", va="bottom")
print("Q_fit (eV): AutoMOOSE %.3f, human-written %.3f" % tuple(out))
fig.savefig(HERE / "Fig_8_kinetics_v2.pdf", dpi=400)
