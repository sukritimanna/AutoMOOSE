"""Draw DD Fig. 7 (450 K grain-structure time series of the AutoMOOSE worked example).

Run from anywhere: python validation/figures/make_fig7.py [data_dir]
Reads, from data/ next to this script (or data_dir):
  worked_exodus/T450/worked_T450_exodus.e            (t = 0 ns)
  worked_exodus/T450/worked_T450_exodus.e-s00{2..5}  (t = 500, 1000, 2000, 4000 ns)
  worked_exodus/T450/worked_T450_exodus.csv          (GrainTracker N(t))
Writes Fig_7_microstructure_v2.pdf next to this script and prints the numbers quoted in the caption.
Needs numpy, pandas, scipy, matplotlib.
"""
import sys
from pathlib import Path
import numpy as np
import pandas as pd
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import matplotlib.tri as mtri
from matplotlib.collections import PolyCollection
from scipy.io import netcdf_file

HERE = Path(__file__).resolve().parent
DATA = Path(sys.argv[1]).resolve() if len(sys.argv) > 1 else HERE / "data"
EX = DATA / "worked_exodus/T450"
FILES = [EX / "worked_T450_exodus.e"] + [EX / f"worked_T450_exodus.e-s00{i}" for i in (2, 3, 4, 5)]
plt.rcParams.update({
    "font.family": "TeX Gyre Heros", "font.size": 8, "axes.labelsize": 8, "axes.titlesize": 8,
    "xtick.labelsize": 7, "ytick.labelsize": 7, "axes.spines.top": False, "axes.spines.right": False,
    "xtick.direction": "out", "ytick.direction": "out", "svg.fonttype": "none", "pdf.fonttype": 42,
    "mathtext.default": "regular"})

PAL = ["#9ecae1", "#fdae6b", "#a1d99b", "#bcbddc", "#fdd0a2", "#c7e9c0", "#fa9fb5", "#d9d9d9",
       "#6baed6", "#fd8d3c", "#74c476", "#9e9ac8", "#fcbba1", "#c6dbef", "#e7cb94"]  # same as Fig. 8a
GONE = {1: "#b2182b", 14: "#2c3e8f"}   # grain indices absent at 4000 ns -> outline colour
LAB = {1: "A", 14: "B"}
DY = 250.0                              # periodic view shift in y (nm), as in Fig. 8a


def load(path):
    f = netcdf_file(path, "r", mmap=False); v = f.variables
    en = [b"".join(r).decode().strip("\x00").strip() for r in v["name_elem_var"][:]]
    nn = [b"".join(r).decode().strip("\x00").strip() for r in v["name_nod_var"][:]]
    ug = np.rint(v[f"vals_elem_var{en.index('unique_grains') + 1}eb1"][0]).astype(int)
    bn = v[f"vals_nod_var{nn.index('bnds') + 1}"][0].copy()
    t = float(v["time_whole"][0])
    x = v["coordx"][:].copy(); y = v["coordy"][:].copy(); c = v["connect1"][:].astype(int) - 1
    f.close()
    X, Y = x[c], y[c]
    ea = 0.5 * np.abs(np.sum(X * np.roll(Y, -1, 1) - np.roll(X, -1, 1) * Y, 1))   # element areas
    ind = {}
    for g in GONE:   # element indicator averaged onto nodes, for an outline contour
        e = (ug == g).astype(float); s = np.zeros(len(x)); n = np.zeros(len(x))
        for k in range(4):
            np.add.at(s, c[:, k], e); np.add.at(n, c[:, k], 1)
        ind[g] = s / np.maximum(n, 1)
    tri = np.vstack([c[:, [0, 1, 2]], c[:, [0, 2, 3]]])
    return dict(t=t, ug=ug, bn=bn, pol=np.stack([X, Y], -1), tri=mtri.Triangulation(x, y, tri), ind=ind,
                area={g: ea[ug == g].sum() for g in GONE})


def cmean(v, L=1000.0):
    """Mean position on a periodic axis of length L."""
    a = 2 * np.pi * v / L
    return (np.arctan2(np.sin(a).mean(), np.cos(a).mean()) % (2 * np.pi)) * L / (2 * np.pi)


S = [load(f) for f in FILES]
cen = {}
for g in GONE:
    P = S[0]["pol"][S[0]["ug"] == g].mean(1)
    cen[g] = (min(max(cmean(P[:, 0]), 40), 960), (cmean(P[:, 1]) + DY) % 1000)

df = pd.read_csv(EX / "worked_T450_exodus.csv")
tc, Nc = df["time"].values, df["grain_tracker"].values
losses = [tc[i] for i in range(1, len(Nc)) if Nc[i] < Nc[i - 1]]
tgone = {1: losses[0], 14: losses[1]}
fits = {}
for g in GONE:
    tt = np.array([s_["t"] for s_ in S if s_["area"][g] > 0])
    aa = np.array([s_["area"][g] for s_ in S if s_["area"][g] > 0])
    p = np.polyfit(tt, aa, 1)
    r2 = 1 - ((aa - np.polyval(p, tt)) ** 2).sum() / ((aa - aa.mean()) ** 2).sum()
    fits[g] = dict(t=tt, a=aa, slope=p[0], t0=-p[1] / p[0], r2=r2)
    print(f"grain {LAB[g]}: slope {p[0]:.2f} nm2/ns, R2 {r2:.4f}, zero at {-p[1] / p[0]:.0f} ns, "
          f"GrainTracker loss at {tgone[g]:.0f} ns")

fig = plt.figure(figsize=(7.2, 3.75))
gs = fig.add_gridspec(2, 1, height_ratios=[1.0, 0.95], hspace=0.55, left=0.075, right=0.985, top=0.905, bottom=0.115)
top = gs[0].subgridspec(1, 5, wspace=0.06)
bot = gs[1].subgridspec(1, 2, wspace=0.28)
for i, s_ in enumerate(S):
    ax = fig.add_subplot(top[0, i])
    for oy in (DY - 1000, DY):
        P = s_["pol"].copy(); P[..., 1] += oy
        ax.add_collection(PolyCollection(P, facecolors=[PAL[g % len(PAL)] for g in s_["ug"]],
                                         edgecolors="face", linewidths=0.15, rasterized=True))
        T2 = mtri.Triangulation(s_["tri"].x, s_["tri"].y + oy, s_["tri"].triangles)
        ax.tricontour(T2, s_["bn"], levels=[0.75], colors="#303030", linewidths=0.5)
        for g, col in GONE.items():
            if (s_["ug"] == g).any():
                ax.tricontour(T2, s_["ind"][g], levels=[0.5], colors=[col], linewidths=1.5, linestyles="--")
    ax.set_xlim(0, 1000); ax.set_ylim(0, 1000); ax.set_aspect("equal"); ax.set_xticks([]); ax.set_yticks([])
    for sp in ax.spines.values():
        sp.set_visible(True); sp.set_linewidth(0.5); sp.set_color("#808080")
    ax.text(0.0, 1.03, f"t = {s_['t']:.0f} ns", transform=ax.transAxes, ha="left", va="bottom", fontsize=8)
    ax.text(1.0, 1.03, f"N = {np.unique(s_['ug']).size}", transform=ax.transAxes, ha="right", va="bottom",
            fontsize=8, fontweight="bold")
    if i == 0:
        ax.plot([690, 940], [820, 820], color="k", lw=1.6, solid_capstyle="butt")
        ax.text(815, 850, "250 nm", ha="center", va="bottom", fontsize=7,
                bbox=dict(boxstyle="square,pad=0.1", fc="white", ec="none", alpha=0.85))
        for g in GONE:
            ax.text(*cen[g], LAB[g], ha="center", va="center", fontsize=8, fontweight="bold", color=GONE[g],
                    bbox=dict(boxstyle="square,pad=0.12", fc="white", ec="none", alpha=0.85))
fig.text(0.012, 0.985, "a", fontsize=9, fontweight="bold", va="top")

axb = fig.add_subplot(bot[0, 0])
axb.step(tc, Nc, where="post", color="#2c7fd6", lw=1.2)
for g in GONE:
    axb.axvline(tgone[g], color=GONE[g], lw=0.8, ls=":")
axb.text(tgone[1] - 50, 13.45, f"A gone\n{tgone[1]:.0f} ns", color=GONE[1], fontsize=7, va="center", ha="right", linespacing=1.1)
axb.text(tgone[14] + 50, 14.45, f"B gone\n{tgone[14]:.0f} ns", color=GONE[14], fontsize=7, va="center", ha="left", linespacing=1.1)
for s_ in S:
    axb.plot(s_["t"], 1.0, marker="v", ms=3.2, color="#6B6B6B", transform=axb.get_xaxis_transform(), clip_on=False)
axb.set_xlim(-60, 4100); axb.set_ylim(12.4, 15.6); axb.set_yticks([13, 14, 15]); axb.set_xticks([0, 1000, 2000, 3000, 4000])
axb.set_xlabel("Time (ns)"); axb.set_ylabel("Number of grains N"); axb.set_title("Grain count (GrainTracker)", loc="left", pad=8)

axc = fig.add_subplot(bot[0, 1])
for g in GONE:
    F = fits[g]; xx = np.linspace(0, F["t0"], 50)
    axc.plot(xx, np.polyval([F["slope"], -F["slope"] * F["t0"]], xx) / 1e3, "-", color=GONE[g], lw=0.9, alpha=0.8)
    axc.plot(F["t"], F["a"] / 1e3, "o", color=GONE[g], ms=4, mec="white", mew=0.5, zorder=3)
    axc.axvline(tgone[g], color=GONE[g], lw=0.8, ls=":")
lab = lambda g: f"grain {LAB[g]}: {fits[g]['slope']:.1f} nm²/ns".replace("-", "\u2212")
axc.text(100, 27.6, lab(14), color=GONE[14], fontsize=7, va="bottom", ha="left")
axc.text(40, 0.8, lab(1), color=GONE[1], fontsize=7, va="bottom", ha="left")
axc.set_xlim(-60, 4100); axc.set_ylim(0, 31); axc.set_xticks([0, 1000, 2000, 3000, 4000])
axc.set_xlabel("Time (ns)"); axc.set_ylabel(r"Grain area (10$^{3}$ nm$^{2}$)")
axc.set_title("Shrinking grains: area falls at a constant rate", loc="left", pad=8)
axc.text(0.98, 0.45, "line: linear fit,\nextended to zero\ndotted: loss time\nfrom b", transform=axc.transAxes,
         ha="right", va="top", fontsize=7, color="#404040", linespacing=1.15)
for ax, l in ((axb, "b"), (axc, "c")):
    pa = ax.get_position()
    fig.text(0.012 if l == "b" else pa.x0 - 0.062, pa.y1 + 0.055, l, fontsize=9, fontweight="bold", va="bottom")
fig.savefig(HERE / "Fig_7_microstructure_v2.pdf", dpi=400)
