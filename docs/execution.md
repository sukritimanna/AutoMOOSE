# Where simulations run

The AutoMOOSE backend runs MOOSE **as a local process** on the machine where the
backend runs. There is no remote execution backend: HPC batches are run by
staging inputs and submitting a Slurm script, then scoring the results.

(local-execution)=
## 1. Local execution

Set the MOOSE executable in `config.env`:

```bash
MOOSE_EXEC=/path/to/phase_field-opt     # or your app's -opt binary
```

Start the backend (`bash start.sh`). A run started from the web interface, the
REST API (`POST /run`) or the MCP tool `run_simulation` passes the pre-run gate,
generates the input from the plugin, starts MOOSE in a timestamped directory
under `runs/`, streams the solver log, and on completion runs the Skeptic and
then the interpretation. `POST /check_input` asks MOOSE to parse an input
(`--check-input`) without running it.

(hpc-execution)=
## 2. HPC batches (NERSC Perlmutter)

The 25-task benchmark was run this way:

1. **Generate inputs locally.** With the backend running,
   ```bash
   export BACKEND_URL=http://127.0.0.1:8000
   python stage_inputs.py --evalset validation/evalset_grain_growth_prod.json --out staging_prod
   ```
   writes `staging_prod/<TASK>/<TASK>.i` and `metadata.json` for every task.
2. **Copy to the cluster** (`scp -r staging_prod perlmutter:$SCRATCH/...`).
3. **Run** with the Slurm script `run_evalset_perlmutter.sh` (edit the account,
   paths and MOOSE binary at the top first). It runs MOOSE on each staged input
   and records the status in each task's `metadata.json`.
4. **Score** the finished runs with `score_evalset.py` (gates G1–G5) and the
   Skeptic (`automoose.agents.skeptic.falsify`).

Recovery is not part of the batch script; it runs through
`automoose.agents.orchestrator.orchestrate_with_recovery` against a running
backend.
