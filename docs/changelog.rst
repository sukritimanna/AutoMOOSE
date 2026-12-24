Changelog
=========

v1.1.3 (2026-12)
----------------

- Grain-growth plugin: the input writes Exodus field output
  (``exodus = true``), or Nemesis output when ``use_nemesis`` is set.
  No change to the physics or solver settings.
- Regression tests (``tests/test_v113_exodus.py``).

v1.1.2 (2026-12)
----------------

- Spinodal plugin: nonlinear tolerances 10⁻¹¹ (absolute) and 10⁻¹⁰ (relative);
  the mass-conservation drift is set by the solver tolerance.
- Skeptic: spinodal coarsening test (S3) measured from the peak domain count;
  numerical-integrity test (S0) no longer counts normal time-step cutbacks as
  fatal, and reads ``run.log``.
- Regression tests (``tests/test_v112_spinodal.py``).

v1.1.1 (2026-12)
----------------

- The backend runs the Skeptic before the interpretation, and the
  interpretation receives its verdict.
- Skeptic ignores the zero grain counts that the grain tracker reports during
  warm-up.
- ``LinearizedInterface``: interface width and the pre-run gate follow ``wGB``.

v1.1 (2026-12)
--------------

- Architect: free-text request → validated plan, clarifying question, or
  refusal (``POST /plan``, MCP ``plan_simulation``; eleven MCP tools).
- Pre-run plausibility gate on every request.
- Pinned environment (``requirements-lock.txt``) and per-run provenance.

v1.0.1 (2026)
-------------

- Reviewer verdict parsed from an explicit ``VERDICT:`` token.
- Plugin kinetics fit uses 1/N, as the Skeptic and the scorer do.
- G1 recorded as a MOOSE ``--check-input`` parse.
- Narration and chat work with any configured language-model backend.

v1.0
----

- Six-stage pipeline, plugin registry (grain growth, spinodal), MCP server,
  FastAPI backend, React frontend.
