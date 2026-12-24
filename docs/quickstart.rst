Quick Start
===========

Start All Services
------------------

Open three terminal tabs from the ``AutoMOOSE/`` root:

**Terminal 1 — FastAPI backend (port 8000):**

.. code-block:: bash

   export $(grep -v '^#' config.env | xargs)
   uvicorn automoose.server:app --host 127.0.0.1 --port 8000

**Terminal 2 — MCP server (port 8001):**

.. code-block:: bash

   export $(grep -v '^#' config.env | xargs)
   uvicorn automoose.mcp_server:app --host 127.0.0.1 --port 8001

**Terminal 3 — Frontend (port 5174):**

.. code-block:: bash

   cd frontend
   npm run dev

Then open ``http://localhost:5174`` in your browser.

.. tip::
   Use ``127.0.0.1`` rather than ``localhost`` to avoid IPv4/IPv6 ambiguity in
   local API calls. Stop the backend with ``Ctrl+C`` (never ``Ctrl+Z``); if a
   port is stuck, free it with ``lsof -ti:8000 | xargs kill -9``.

Run Your First Simulation
--------------------------

In the AutoMOOSE UI, choose **Grain growth**, set ``T = 600`` and
``num_grains = 50`` in the parameter form, and press **Run**. From an MCP
client (Claude Code, Claude Desktop) the same run is

.. code-block:: text

   run_simulation(physics="grain_growth", params={"T": 600, "num_grains": 50})

The chat box answers questions about runs; it launches runs only for the
sweep syntax, e.g. ``sweep T 500 600 700``.

AutoMOOSE will:

1. Record a one-sentence plausibility note on the parameters (f₁ Architect, language model, non-gating)
2. Generate the MOOSE input from the plugin template and check it with ``--check-input`` (f₂ Input Writer)
3. Execute the simulation on the configured backend (f₃ Runner)
4. Attach a one-sentence note on the run metrics (f₄ Reviewer, language model, non-gating)
5. Verify the result against physics invariants (f₆ Skeptic, deterministic)
6. Extract kinetics and plots, with a short narrated interpretation (f₅ Visualization)

Convergence failures are handled by the recovery module (bounded time-step,
mesh or integration-window corrections, re-checked by the Skeptic).

Results are saved under ``runs/<timestamp>_<physics>/``, and the Skeptic
reports a credibility verdict for the run.

Headless / scripted runs
------------------------

You can also drive the full pipeline from the command line, which is the basis
for batch benchmarks and HPC sweeps:

.. code-block:: bash

   python -m automoose.agents.orchestrator --physics grain_growth \
       --params '{"T":800,"num_grains":50}'

Choosing where it runs
----------------------

The backend starts MOOSE as a local process, using the executable set by
``MOOSE_EXEC`` in ``config.env``. Large batches (for example the benchmark on
NERSC Perlmutter) are generated locally, run by a Slurm script on the cluster,
and scored afterwards; see :doc:`execution`.

Monitor Runs
------------

Check run status directly from JSON records:

.. code-block:: bash

   python3 -c "
   import json, glob
   for p in sorted(glob.glob('runs/2026*/record.json')):
       r = json.load(open(p))
       print(r.get('status'), p)
   "
