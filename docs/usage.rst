Usage
=====

See :doc:`quickstart` to get up and running, and :doc:`execution` for running
locally versus on HPC.

Selecting an execution backend
------------------------------

The backend runs MOOSE as a local process (``MOOSE_EXEC`` in ``config.env``).
Large batches on NERSC Perlmutter are generated locally, run by a Slurm script
and scored afterwards; see :doc:`execution`.

Selecting a model backend
-------------------------

The pipeline is model-agnostic. Set the backend in ``config.env``:

.. code-block:: bash

   LLM_PROVIDER=anthropic            # or an OpenAI-compatible endpoint
   LLM_MODEL=claude-sonnet-4-6       # or a self-hosted open-weights model

Switching backends is a configuration change; no code changes are required.

Driving the pipeline headlessly
-------------------------------

Beyond the web UI, the full pipeline can be run from the command line:

.. code-block:: bash

   python -m automoose.agents.orchestrator --physics grain_growth \
       --params '{"T":800,"num_grains":50}'

Each completed run is automatically verified by the Skeptic agent (f₆), which
reports a credibility verdict alongside the extracted metrics.
