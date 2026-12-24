Agents
======

AutoMOOSE orchestrates the MOOSE simulation lifecycle through a sequential
multi-agent pipeline,

.. math::

   \mathcal{S} = f_5 \circ f_6 \circ f_4 \circ f_3 \circ f_2 \circ f_1(\mathcal{U}),

where :math:`\mathcal{U}` is the (structured) simulation request and each agent
:math:`f_i` enriches a shared simulation plan. The pipeline partitions into
three functional layers — **cognitive**, **execution**, and **epistemic** —
reframing the workflow from software stages into epistemic roles: *generate*,
*execute*, and *verify*.

Cognitive layer
---------------

**Architect** (:math:`f_1`)
   Turns a natural-language request into a validated simulation plan
   (``automoose/agents/architect.py``, v1.1). The language model proposes a
   JSON plan; deterministic code validates it against the plugin's typed
   parameter schema (``PARAM_SPEC``): unknown or locked parameters (solver
   numerics, time stepping, adaptivity, outputs) are rejected, values marked
   as the user's must appear in the request, material parameters are taken
   only from the user, and the pre-run plausibility gate must pass. The
   result is a **plan** (with per-parameter provenance: user, inferred or
   default), a **clarify** request with questions, or **unsupported** when no
   ready plugin covers the physics. One repair round is allowed. Structured
   calls (parameter form, ``run_simulation``) skip planning but still pass the
   gate. Available as ``POST /plan``, the MCP tool ``plan_simulation`` and
   ``python -m automoose.agents.orchestrator --prompt "..."``.

**Input Writer** (:math:`f_2`)
   Deterministic code (no language model): renders a complete MOOSE ``.i``
   input file from the plugin template, checked by MOOSE's own
   ``--check-input`` parse, coordinating block generation in dependency order
   and enforcing constraints such as interface resolution.

Execution layer
---------------

**Runner** (:math:`f_3`)
   Starts MOOSE as a local process (for HPC batches, inputs are generated
   locally and run by a Slurm script, then scored; see :doc:`execution`),
   creates a timestamped,
   self-contained run directory, and records a full provenance manifest.

**Reviewer** (:math:`f_4`)
   Attaches a one-sentence language-model reading of the run metrics, opening
   with ``VERDICT: VALID`` or ``VERDICT: INVALID``. It is recorded but does not
   gate anything; completion is read from the run status and solver log. The
   Reviewer runs in the orchestrator, a separate client of the backend.
   Correction is handled by the recovery module acting on the Skeptic's
   verdict.

Epistemic layer
---------------

**Visualization** (:math:`f_5`)
   Extracts quantitative observables (e.g. coarsening kinetics, Arrhenius fits)
   from the completed run (deterministic fits) and asks the language model for a
   short interpretation that does not alter the metrics. It runs after the
   Skeptic and is given its verdict (v1.1.1), so the interpretation states
   first when a run is not credible.

**Skeptic** (:math:`f_6`)
   Adversarially tests each completed, successful run against physics-grounded
   falsification invariants — distinct from the Reviewer, this is a *physical*
   check: should we believe the result? For grain growth it tests grain-count
   monotonicity, asymptotic behavior, parabolic Burke–Turnbull scaling,
   numerical integrity, and cross-run Arrhenius consistency. For conserved
   Cahn–Hilliard dynamics it tests the exact laws of mass conservation and
   free-energy dissipation, plus coarsening measured from the peak domain count
   (v1.1.2; S1 tolerance 10⁻⁶ relative drift). Each invariant returns a verdict
   and, on failure, a diagnosis that localizes the likely cause. The Skeptic
   falsifies.

Closed-loop recovery
--------------------

When a run fails or the Skeptic falsifies it, ``recovery.py`` (driven by the
orchestrator's ``orchestrate_with_recovery``) classifies the failure and
applies one rule before re-running: kinetics not yet asymptotic →
``end_time`` × 2 (up to 16 000); solver divergence or NaN → initial time step
÷ 2 and a tighter cutback; spurious nucleation → one more uniform refinement
and time step ÷ 2; insufficient mesh resolution → ``nx``, ``ny`` × 1.5;
anything else → no automatic edit. At most three attempts are made.
Detection is kept separate from correction, and a corrected run is accepted
only if it re-completes **and** the Skeptic re-admits it. Recovery actions are
logged, so an automatically corrected run carries an audit trail from prompt
to accepted result.

Model-agnostic backend
----------------------

Every agent is driven by a configurable language-model backend rather than any
hard-coded model. A provider-agnostic client reads the provider, model, and
endpoint from configuration and dispatches to either a hosted API or a
self-hosted open-weights model behind an OpenAI-compatible endpoint; switching
backends is a configuration change, not a code change.

.. note::
   Per-agent API documentation is generated from docstrings; see :doc:`api`.
