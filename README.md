<p align="center">
  <img src="docs/_static/AutoMOOSE.png" alt="AutoMOOSE Logo" width="220"/>
</p>

<h1 align="center">AutoMOOSE</h1>

<p align="center">
  <b>An LLM-driven agentic framework for automated MOOSE phase-field simulations</b>
</p>

<p align="center">
  From a structured simulation request (parameter form, REST or MCP) to an executed, screened, and physics-checked simulation —
  <br/>with detection deliberately separated from correction.
</p>

<p align="center">
  <a href="https://github.com/sukritimanna/AutoMOOSE/actions/workflows/ci.yml">
    <img src="https://github.com/sukritimanna/AutoMOOSE/actions/workflows/ci.yml/badge.svg" alt="CI"/>
  </a>
  <a href="https://automoose.readthedocs.io/en/latest/?badge=latest">
    <img src="https://readthedocs.org/projects/automoose/badge/?version=latest" alt="Documentation Status"/>
  </a>
  <img src="https://img.shields.io/badge/python-3.10%2B-blue?style=flat-square" alt="Python 3.10+"/>
  <img src="https://img.shields.io/badge/MOOSE-phase--field-orange?style=flat-square" alt="MOOSE"/>
  <img src="https://img.shields.io/badge/license-MIT-green?style=flat-square" alt="License MIT"/>
</p>

<p align="center">
  <a href="#overview">Overview</a> &nbsp;•&nbsp;
  <a href="#architecture">Architecture</a> &nbsp;•&nbsp;
  <a href="#quick-start">Quick Start</a> &nbsp;•&nbsp;
  <a href="#plugin-development">Plugins</a> &nbsp;•&nbsp;
  <a href="#mcp-interface">MCP</a> &nbsp;•&nbsp;
  <a href="#testing">Testing</a> &nbsp;•&nbsp;
  <a href="#citation">Citation</a>
</p>

---

## Overview

**AutoMOOSE** is an agentic AI framework that automates the full lifecycle of [MOOSE](https://mooseframework.inl.gov/) phase-field simulations — from a structured request, or a free-text request that the Architect turns into one, through input-file generation from a validated physics plugin, execution, **physics-grounded falsification**, rule-based recovery, and interpretation.

#### Highlights

- 🧠 &nbsp;**Structured or free-text requests** — a parameter form, REST or MCP call, or a free-text request that the Architect turns into a validated plan (or a clarifying question). The MOOSE `.i` file comes from the plugin's validated template, not from a language model.
- 🔬 &nbsp;**Six-stage pipeline** with separated responsibilities — planning, input generation, execution, completion review, falsification, and interpretation. Only three stages call a language model: the Architect's planning, the Reviewer's (non-gating) note, and the interpretation text.
- 🛡️ &nbsp;**Detection separated from correction** — the Skeptic falsifies against physics invariants; a distinct recovery module acts on its verdict.
- ♻️ &nbsp;**Bounded, rule-based recovery** — one numerical correction per diagnosed failure (integration time, time step, mesh refinement or resolution), capped at `MAX_ATTEMPTS = 3`, with a `{from, to, why}` record for every edit and physical parameters left untouched.
- 🚦 &nbsp;**Pre-run gate** — every request is checked against the plugin's parameter ranges and a mesh-resolution rule before any compute is spent.
- 🔌 &nbsp;**Plugin registry** — add a new physics domain without changing the agents, backend, MCP server, or UI.
- 🔗 &nbsp;**Programmatic interfaces** — a Model Context Protocol (MCP) server with eleven tools, a FastAPI REST API, and a React frontend.
- 🧩 &nbsp;**Model-agnostic** — Anthropic models, or any model behind an OpenAI-compatible endpoint (e.g. vLLM or Ollama serving an open-weights model); a config change, not a code change.

#### The six-stage pipeline

Formally, `S = f₅ ∘ f₆ ∘ f₄ ∘ f₃ ∘ f₂ ∘ f₁(U)`. The backend runs `f₁ → f₂ → f₃ → f₆ → f₅` (the Skeptic before interpretation, which receives its verdict); the Reviewer `f₄` and the recovery module run in the orchestrator, a separate client of the backend.

| Agent | Symbol | Role |
|-------|:------:|------|
| Architect | `f₁` | LLM: turns a free-text request into a plan validated against the plugin schema, or asks a question, or declines unsupported physics |
| Input Writer | `f₂` | Code: fills the plugin's validated template (mesh, variables, kernels, materials, postprocessors, executioner); `POST /check_input` lets MOOSE parse it without running |
| Runner | `f₃` | Code: starts MOOSE as a local process and streams the solver log to a run record |
| Reviewer | `f₄` | Code checks completion; an LLM adds a non-gating note (`VERDICT: VALID/INVALID`) |
| Skeptic | `f₆` | Code: binding physics tests — grain growth T1 monotonicity, T2 initial count, T3 parabolic 1/N–t (R² ≥ 0.90), T5 reached end time; spinodal S1 mass conservation (≤ 10⁻⁶), S2 no energy rise, S3 coarsening |
| Visualization | `f₅` | Code fits the kinetics; an LLM writes the interpretation, given the Skeptic's verdict |

Detection is deliberately separated from correction: the Skeptic falsifies, and a distinct module (`recovery.py`) acts on its verdict. It classifies the failure and applies one rule:

| Diagnosis | Correction |
|---|---|
| kinetics not asymptotic (T3) | `end_time` × 2 (up to 16 000) |
| solver divergence or NaN | initial time step ÷ 2 (floored at `MIN_DT0`), tighter cutback; more nonlinear iterations for `LinearizedInterface` |
| spurious nucleation | `uniform_refine` + 1 (up to 4), time step ÷ 2 |
| mesh resolution | `nx`, `ny` × 1.5 |
| anything else | no automatic edit; reported |

Recovery is capped at `MAX_ATTEMPTS = 3`, never changes physical parameters, and records `{from, to, why}` for every edit. A corrected run is accepted only if it completes **and** the Skeptic admits it. Recovery runs in the orchestrator's Python API (`automoose.agents.orchestrator.orchestrate_with_recovery`, used by `validate_recovery.py`); the web interface and the MCP tools do not trigger it.

The scientific validation of the framework (a pre-registered grain-growth benchmark, an ensemble Arrhenius analysis, and a second conserved-dynamics domain) is reported in the companion article (see [Citation](#citation)).

---

## Architecture

```
Request (form · REST · MCP · free text)
    │
    ▼
f₁ Architect (LLM, free text only) ──► Plugin Registry
    │                   │
    ▼                   ▼
pre-run gate ──► parameter ranges, mesh vs. interface width (refuse before compute)
    │
    ▼
f₂ Input Writer  ◄── generate_input(**params)   (template: mesh · variables · kernels ·
    │                                             materials · postprocessors · executioner)
    ▼
f₃ Runner ──► MOOSE (local process) ──► solver log + CSV
    │
    ▼
f₆ Skeptic ──► physics tests → binding verdict
    │
    ▼
f₅ Visualization ──► parse_results(csv_data) → fits + interpretation (LLM, given the verdict)

Orchestrator (separate client of the backend):
    f₄ Reviewer ──► completed? + non-gating LLM note
    recovery.py ──► failed or falsified → one rule-based correction → re-run (≤ 3 attempts)
```

The backend starts MOOSE locally. For HPC batches (e.g. the benchmark on NERSC Perlmutter), `stage_inputs.py` generates the inputs through the backend, a Slurm script (`run_evalset_perlmutter.sh`) runs MOOSE on them, and `score_evalset.py` and the Skeptic score the results afterwards; see `docs/execution.md`.

#### Interfaces

| Surface | Tech | Port | Notes |
|---------|------|:----:|-------|
| REST API | FastAPI | `8000` | Agent sequencing, SSE log streaming, run records |
| MCP server | Starlette/uvicorn | `8001` | Eleven tools, stdio + SSE transports |
| Frontend | Vite / React | `5173` | Chat, configuration, live logs, results (optional) |

---

## Quick Start

### Prerequisites

- Python 3.10+
- MOOSE framework compiled (set `MOOSE_EXEC` in `config.env`)
- Node.js 18+ (for the optional frontend)

### Installation

```bash
git clone https://github.com/sukritimanna/AutoMOOSE.git
cd AutoMOOSE

# Backend
pip install -r requirements.txt          # or the pinned set: requirements-lock.txt
cp config.env.example config.env   # set MOOSE_EXEC and the LLM backend

# Frontend (optional)
cd frontend && npm install && cd ..
```

### Running

```bash
# Start the FastAPI backend (port 8000) and the frontend
bash start.sh

# MCP server — stdio (Claude Desktop) or SSE (remote / Claude Code)
python automoose/mcp_server.py                              # stdio
python automoose/mcp_server.py --transport sse --port 8001  # SSE
```

The pipeline is **model-agnostic**: the provider, model, and endpoint are read from `config.env`, so the same agents run on an Anthropic model or on any model behind an OpenAI-compatible endpoint (`LLM_PROVIDER=openai`, `LLM_BASE_URL=...`, e.g. vLLM or Ollama) — a configuration change, not a code change.

---

## Plugin Development

A physics plugin is a directory under `automoose/plugins/<name>/` containing a `plugin.py` that exposes a `PLUGIN` metadata dict and a module-level `generate_input(**params)`. The registry (`plugin_registry.py`) auto-discovers it at start-up — no change to the agents, backend, MCP server, or UI:

```python
# automoose/plugins/myphysics/plugin.py

PLUGIN = {
    "label":          "My Physics",
    "status":         "ready",          # "ready" | "stub"
    "params":         {...},            # name -> {default, range, ...}
    "sweepable":      ["T", "..."],     # parameters a sweep may vary
    "executable_key": "MOOSE_EXEC",     # env var holding the solver path
}

def generate_input(**params) -> str:
    """Return a complete MOOSE .i input file as a string."""
    ...

def parse_results(csv_data) -> dict:    # optional
    """Map MOOSE postprocessor CSV output to a metrics dict."""
    ...
```

### Registered plugins

| Plugin | Physics domain | Status | Key parameters |
|--------|----------------|:------:|----------------|
| `grain_growth` | Allen–Cahn grain growth | **ready** | `num_grains`, `T`, `GBenergy`, `GBmob0`, `op_num` |
| `spinodal` | Cahn–Hilliard phase separation | **ready** | `c0`, `kappa`, `M`, `W`, `noise`, `end_time` |
| `solidification` | dendritic solidification | stub | — |
| `ferro` | ferroelectric (Landau–Devonshire) | stub | — |

A `stub` plugin is an extension template: its `generate_input` raises `NotImplementedError`, and the backend rejects any generate/run request for it with an HTTP 400 before the pipeline starts.

---

## MCP Interface

The backend exposes a **Model Context Protocol** server (`automoose/mcp_server.py`) with eleven tools, so an external agent or active-learning loop can drive AutoMOOSE programmatically. Each tool is one HTTP call to the backend:

```
plan_simulation · health_check · list_plugins · generate_input · run_simulation · run_sweep
get_run_status · get_results · list_runs · get_log_tail · stop_run
```

Falsification is not a separate tool — the Skeptic runs inside the backend on every completed run, and `get_results` returns its verdict. Recovery is not reachable through MCP; it runs from the orchestrator. A sweep launches one independent pipeline run per parameter value, each with its own run record and fresh model context.

---

## Testing

The test suite runs fully offline — no MOOSE binary and no language-model API key — using deterministic inputs:

```bash
pip install pytest mcp httpx
pytest -q tests/
```

It covers plugin discovery and the `PLUGIN` schema, stub enforcement, recovery policy bounds, the Skeptic's invariant math on toy trajectories, the MCP tool contract, and run-record serialization. Continuous integration runs the same suite on Python 3.10–3.12 via [`.github/workflows/ci.yml`](.github/workflows/ci.yml).

---

## Documentation

Full documentation is available at **[automoose.readthedocs.io](https://automoose.readthedocs.io)**.

---

## Citation

If you use AutoMOOSE in your research, please cite both papers:

1. S. Manna, H. Chan and S. Sankaranarayanan, "AutoMOOSE: An Agentic AI for Autonomous Phase-Field Simulation", *Digital Discovery* (in revision, 2026); preprint [arXiv:2603.20986](https://arxiv.org/abs/2603.20986).
2. S. Manna, H. Chan and S. Sankaranarayanan, "AutoMOOSE: Use Case and Logical Views of Agentic Phase-Field Simulation Software", *Software Impacts* (under review, 2026); preprint [arXiv:2608.20571](https://arxiv.org/abs/2608.20571).

```bibtex
@article{manna2026automoose,
  title         = {{AutoMOOSE}: An Agentic {AI} for Autonomous Phase-Field Simulation},
  author        = {Manna, Sukriti and Chan, Henry and Sankaranarayanan, Subramanian},
  journal       = {Digital Discovery},
  year          = {2026},
  note          = {In revision},
  eprint        = {2603.20986},
  archivePrefix = {arXiv}
}

@article{manna2026automoose_software,
  title   = {{AutoMOOSE}: Use Case and Logical Views of Agentic Phase-Field Simulation Software},
  author  = {Manna, Sukriti and Chan, Henry and Sankaranarayanan, Subramanian},
  journal       = {Software Impacts},
  year          = {2026},
  note          = {Under review},
  eprint        = {2608.20571},
  archivePrefix = {arXiv}
}
```

The version described in both papers is release v1.1.3 (tag `v1.1.3`, commit `a14f31c`). The evaluation data behind the second revisions (Architect planning, input-generation baselines) are in `validation/planning/` and `validation/baselines_r2/`.

---

## License

MIT © 2026 AutoMOOSE Contributors

<p align="center">
  <sub>Built at the Center for Nanoscale Materials, Argonne National Laboratory, and the University of Illinois Chicago.</sub>
</p>
