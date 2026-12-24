Architecture
============

AutoMOOSE implements a six-stage pipeline with a plugin registry, a
model-agnostic language-model client, a pre-run gate, and an MCP interface.
Only three stages call a language model: the Architect (free-text planning),
the Reviewer (a non-gating note) and the Visualization agent (interpretation).

Agent Pipeline
--------------

.. code-block:: text

   Request (form · REST · MCP · free text)
       │
       ▼
   f₁  Architect (LLM; free text only) ──► Plugin Registry
       │
       ▼
   pre-run gate ──► parameter ranges, mesh vs. interface width
       │
       ▼
   f₂  Input Writer ◄── generate_input(**params)   (validated template)
       │
       ▼
   f₃  Runner ──► MOOSE (local process) ──► solver log + CSV
       │
       ▼
   f₆  Skeptic ──► physics tests → binding verdict
       │
       ▼
   f₅  Visualization ──► fits + interpretation (LLM, given the verdict)

   Orchestrator (separate client of the backend):
       f₄  Reviewer ──► completed? + non-gating LLM note
       recovery.py ──► failed or falsified → one rule-based correction → re-run

The pipeline is formally :math:`\mathcal{S} = f_5 \circ f_6 \circ f_4 \circ
f_3 \circ f_2 \circ f_1(\mathcal{U})`. The backend runs
f₁ → f₂ → f₃ → f₆ → f₅; the Reviewer and the recovery module run in the
orchestrator.

Agents
------

f₁ Architect
~~~~~~~~~~~~
Turns a free-text request into a plan validated against the plugin's parameter
schema, with the provenance of each value (user, inferred or default), or
returns a clarifying question, or declines unsupported physics. Solver
numerics are locked; material parameters are taken only from values the user
states. Structured requests skip planning. See :doc:`agents`.

f₂ Input Writer
~~~~~~~~~~~~~~~
Deterministic code: fills the plugin's validated template, which contains the
six MOOSE input blocks (mesh, variables, kernels, materials, postprocessors,
executioner). ``POST /check_input`` lets MOOSE parse the input without running
it (gate G1).

f₃ Runner
~~~~~~~~~
Starts MOOSE as a local process, streams the solver log, and writes a
self-contained, timestamped run directory under ``runs/`` with a provenance
record. For HPC batches see :doc:`execution`.

f₄ Reviewer
~~~~~~~~~~~
Runs in the orchestrator. Completion is read from the run status and solver
log; a language model adds a one-sentence note opening with
``VERDICT: VALID`` or ``VERDICT: INVALID``, which is recorded but gates nothing.

f₆ Skeptic
~~~~~~~~~~
Deterministic and binding. For grain growth: grain-count monotonicity (T1),
initial grain count (T2), parabolic 1/N–t scaling with R² ≥ 0.90 (T3), and
reaching the target end time (T5), plus cross-run Arrhenius consistency. For
spinodal decomposition: mass conservation to a relative drift of 10⁻⁶ (S1), no
increase of the free energy (S2), and coarsening measured from the peak domain
count (S3). Each failed test comes with a diagnosis.

f₅ Visualization
~~~~~~~~~~~~~~~~
Reads the postprocessor CSV via ``parse_results()``, fits the kinetics in code,
and asks the language model for a short interpretation, given the Skeptic's
verdict.

Recovery
~~~~~~~~
Driven by the orchestrator (``orchestrate_with_recovery``). ``recovery.py``
classifies a failed or falsified run and applies one rule: kinetics not
asymptotic → ``end_time`` × 2 (up to 16 000); divergence or NaN → initial time
step ÷ 2 and a tighter cutback; spurious nucleation → one more refinement and
time step ÷ 2; mesh resolution → ``nx``, ``ny`` × 1.5; otherwise no automatic
edit. At most three attempts; physical parameters are never changed, and every
edit is recorded as ``{from, to, why}``. A corrected run is accepted only if it
completes and the Skeptic admits it.

Model-Agnostic Backend
----------------------

Every agent is driven by a configurable language-model backend. A
provider-agnostic client reads the provider, model, and endpoint from
configuration and dispatches to either a hosted API or a self-hosted
open-weights model behind an OpenAI-compatible endpoint. Switching backends is
a configuration change, not a code change, so the framework does not depend on
any single model or provider remaining available.

Where Simulations Run
---------------------

The backend runs MOOSE as a local process. HPC batches are generated locally,
run by a Slurm script and scored afterwards; see :doc:`execution`.

Plugin Registry
---------------

The plugin registry decouples physics implementations from the agent pipeline.
Each plugin is a directory under ``automoose/plugins/`` whose ``plugin.py``
exposes a ``PLUGIN`` metadata dict and a module-level
``generate_input(**params) -> str`` (with an optional
``parse_results(csv_data) -> dict``); the registry auto-discovers it at
start-up. Currently registered plugins:

.. list-table::
   :header-rows: 1
   :widths: 40 20 40

   * - Plugin
     - Status
     - Notes
   * - Grain Growth (Allen–Cahn)
     - ready
     - Non-conserved; two formulations, 2D/3D, seven presets
   * - Spinodal (Cahn–Hilliard)
     - ready
     - Conserved; CALPHAD Fe–Cr free-energy mode
   * - Ferroelectric (LGD)
     - stub
     - Future implementation
   * - Solidification (dendritic)
     - stub
     - Future implementation

MCP Interface
-------------

AutoMOOSE exposes its capabilities via a **Model Context Protocol (MCP)**
server (Starlette/uvicorn, port 8001) with eleven tools over stdio and SSE
transports; each tool is one HTTP call to the backend.
See :doc:`mcp_interface` for full tool documentation.
