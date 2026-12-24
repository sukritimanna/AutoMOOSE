"""Draw DD Fig. 4 (Fe-Cr spinodal, v1.1.2 tolerances) from fecr_fig4_data.npz.
Usage: python make_fig4.py [path/to/fecr_fig4_data.npz]  -> Fig_4_spinodal_v3.pdf
"""
import sys
from pathlib import Path
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.lines import Line2D
from matplotlib.patches import Patch
import matplotlib.ticker

HERE = Path(__file__).resolve().parent
NPZ = Path(sys.argv[1]) if len(sys.argv) > 1 else HERE / "data" / "fecr_fig4_data.npz"
plt.rcParams.update({
    "font.family": "TeX Gyre Heros", "font.size": 8, "axes.labelsize": 8,
    "axes.titlesize": 8, "xtick.labelsize": 7, "ytick.labelsize": 7,
    "legend.fontsize": 7, "legend.frameon": False, "axes.spines.top": False,
    "axes.spines.right": False, "xtick.direction": "out", "ytick.direction": "out",
    "svg.fonttype": "none", "pdf.fonttype": 42, "mathtext.fontset": "custom",
    "mathtext.rm": "TeX Gyre Heros", "mathtext.it": "TeX Gyre Termes:italic",
    "mathtext.default": "regular"})

D = dict(np.load(NPZ))
runs = sorted({k.split("__")[0] for k in D if k.startswith("tens_")})
H = "tens_s42_n0p02"
BAND, HI, OLD, TOL, TRI = "#c6dbef", "#08519c", "#525252", "#cb181d", "#6B6B6B"
st = D["snap_t"]

def lbl(t):
    e = int(np.floor(np.log10(t))); m = t / 10**e
    return rf"t = $10^{{{e}}}$ s" if abs(m - 1) < 1e-9 else rf"t = ${m:g}\times10^{{{e}}}$ s"

def letter(ax, s, dx, dy):
    ax.text(dx, dy, s, transform=ax.transAxes, fontsize=9, fontweight="bold", va="bottom", ha="left")

tend = min(D[r + "__t"][-1] for r in runs)
G = np.logspace(-1, np.log10(tend), 400)

def envelope(fn, step=False):
    """Min and max over the 15 runs on a common log-spaced time grid."""
    Y = []
    for r in runs:
        t = D[r + "__t"]; y = fn(r); k = t > 0; t, y = t[k], y[k]
        if step:
            yi = y[np.clip(np.searchsorted(t, G, side="right") - 1, 0, len(t) - 1)].astype(float)
        else:
            yi = np.interp(np.log(G), np.log(t), y)
        yi[G < t[0]] = np.nan; Y.append(yi)
    Y = np.array(Y)
    return np.nanmin(Y, 0), np.nanmax(Y, 0)

drift = lambda r: (lambda m: np.abs(m - m[0]) / abs(m[0]))(D[r + "__mass"])
dE = lambda r: (lambda E: (E - E[0]) / abs(E[0]) * 100)(D[r + "__E"])
def NnZ(r):
    y = D[r + "__N"].astype(float); return np.where(y > 0, y, np.nan)

fig = plt.figure(figsize=(7.2, 3.85))
gs = fig.add_gridspec(2, 1, height_ratios=[1.0, 1.45], hspace=0.55, left=0.085, right=0.905, top=0.865, bottom=0.11)
top = gs[0].subgridspec(1, 6, wspace=0.07)
bot = gs[1].subgridspec(1, 4, wspace=0.62)
sc, L = D["snap_c"], float(D["snap_L"])
for i in range(6):
    ax = fig.add_subplot(top[0, i])
    im = ax.imshow(sc[i], origin="lower", extent=[0, L, 0, L], cmap="RdBu_r", vmin=0.23, vmax=0.83, interpolation="bilinear")
    ax.set_xticks([]); ax.set_yticks([])
    for s_ in ax.spines.values():
        s_.set_visible(True); s_.set_linewidth(0.4); s_.set_color("#999999")
    ax.text(0.5, 1.03, lbl(st[i]), transform=ax.transAxes, fontsize=7, va="bottom", ha="center")
    ax.plot(0.5, 1.22, marker="v", ms=3.0, color=TRI, transform=ax.transAxes, clip_on=False)
    ax.text(0.5, -0.05, f"c {sc[i].min():.2f}–{sc[i].max():.2f}", transform=ax.transAxes, ha="center", va="top", fontsize=7, color="#333333")
    if i == 0:
        ax.plot([1.5, 6.5], [2, 2], color="k", lw=1.6, solid_capstyle="butt")
        ax.text(4, 3, "5 nm", ha="center", va="bottom", fontsize=7)
    last = ax
pos = last.get_position()
cax = fig.add_axes([pos.x1 + 0.008, pos.y0, 0.011, pos.height])
cb = fig.colorbar(im, cax=cax, ticks=[0.236, 0.53, 0.823])
cb.ax.tick_params(labelsize=7, length=2, pad=1); cb.outline.set_linewidth(0.4)
cb.ax.set_yticklabels(["0.236", "0.53", "0.823"])
cb.set_label("Cr mole\nfraction c", fontsize=7, labelpad=2, linespacing=1.0)

LX = 0.012
fig.text(LX, 0.99, "a", fontsize=9, fontweight="bold", ha="left", va="top")
fig.text(fig.axes[0].get_position().x0, 0.99, "Composition field, seed 42, noise 0.02", fontsize=8, ha="left", va="top")
axes = [fig.add_subplot(bot[0, j]) for j in range(4)]
ax = axes[0]
lo, hi = envelope(drift); lo = np.clip(np.where(lo > 0, lo, 1.1e-15), 1.1e-15, None)
ax.fill_between(G, lo, hi, color=BAND, lw=0, zorder=1)
t = D[H + "__t"]; d = drift(H); k = (t > 0) & (d > 0); ax.plot(t[k], d[k], color=HI, lw=1.0, zorder=3)
t = D["ref1__t"]; d = drift("ref1"); k = (t > 0) & (d > 0); ax.plot(t[k], d[k], color=OLD, lw=0.9, ls=(0, (3, 1.5)), zorder=2)
ax.axhline(1e-6, color=TOL, lw=0.8, ls="--", zorder=1)
ax.set_yscale("log"); ax.set_ylim(1e-15, 1e-2); ax.set_yticks([1e-14, 1e-10, 1e-6])
ax.text(1.5e-1, 1.6e-6, "tolerance", color=TOL, fontsize=7, va="bottom")
ax.text(1.5e-1, 1.5e-4, "earlier tolerance (dashed)", color=OLD, fontsize=7, va="bottom")
ax.set_ylabel(r"Mass drift $|\Delta m|/m_0$"); ax.set_title("S1  Mass conservation", loc="left", pad=9)
ax = axes[1]
lo, hi = envelope(dE); ax.fill_between(G, lo, hi, color=BAND, lw=0, zorder=1)
t = D[H + "__t"]; y = dE(H); k = t > 0; ax.plot(t[k], y[k], color=HI, lw=1.0, zorder=3)
ax.set_ylabel("Free-energy change (%)"); ax.set_title("S2  Energy dissipation", loc="left", pad=9); ax.set_ylim(-0.52, 0.04)
ax.legend(handles=[Line2D([], [], color=HI, lw=1.0), Patch(color=BAND, lw=0)], labels=["seed 42, noise 0.02", "range of 15 runs"],
          loc="center left", bbox_to_anchor=(0.0, 0.42), handlelength=1.3, borderaxespad=0.15, labelspacing=0.25)
ax = axes[2]
lo, hi = envelope(NnZ, step=True); ax.fill_between(G, lo, hi, color=BAND, lw=0, zorder=1, step="post")
t = D[H + "__t"]; N = D[H + "__N"].astype(float); k = (t > 0) & (N > 0)
ax.step(t[k], N[k], where="post", color=HI, lw=1.0, zorder=3)
ax.set_ylabel("Number of domains"); ax.set_title("S3  Coarsening", loc="left", pad=9); ax.set_ylim(0, 52)
ax = axes[3]
cm = np.array([D[r + "__cmin"] for r in runs]); cM = np.array([D[r + "__cmax"] for r in runs]); ft = D[H + "__ft"]
for arr in (cm, cM):
    ax.fill_between(ft, arr.min(0), arr.max(0), color=BAND, lw=0, zorder=1)
ax.plot(ft, D[H + "__cmin"], "o-", color=HI, lw=1.0, ms=2.8, zorder=3)
ax.plot(ft, D[H + "__cmax"], "o-", color=HI, lw=1.0, ms=2.8, zorder=3)
for v in (0.236, 0.823):
    ax.axhline(v, color="k", lw=0.6, ls=":", zorder=2)
ax.text(1.2e6, 0.53, "dotted: tie-line\n0.236 / 0.823", fontsize=7, va="center", ha="center", linespacing=1.1)
ax.set_ylabel(r"$c_{min}$, $c_{max}$"); ax.set_title("Phase compositions", loc="left", pad=9); ax.set_ylim(0.2, 0.87)
for ax, l in zip(axes, "bcde"):
    ax.set_xscale("log"); ax.set_xlabel("Time (s)")
    if l != "e":
        ax.set_xlim(1e-1, 6e7); ax.set_xticks([1e0, 1e2, 1e4, 1e6])
    else:
        ax.set_xlim(6e2, 6e7); ax.set_xticks([1e3, 1e5, 1e7])
    ax.xaxis.set_minor_locator(matplotlib.ticker.NullLocator())
    for ti in st:
        ax.plot(ti, 1.0, marker="v", ms=3.0, color=TRI, transform=ax.get_xaxis_transform(), clip_on=False, zorder=5)
    pa = ax.get_position()
    fig.text(LX if l == "b" else pa.x0 - 0.062, pa.y1 + 0.055, l, fontsize=9, fontweight="bold", ha="left", va="bottom")
fig.savefig(HERE / "Fig_4_spinodal_v3.pdf")
