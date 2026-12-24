# Second-revision baselines (Digital Discovery, Section 3.8, Table 13; SI S6)
- `single_call/`: 4 current API models x 8 core tasks x 3 repeats (96 inputs), run log with token usage, stated-value scores, script.
- `tutorial_substitution/` and `g1/`: added from the Perlmutter G1 run (g1_out.tgz).
- `codex_pilot/`: Codex CLI coding-agent pilot on 5 benchmark tasks (codex_out.tgz).
- Architect (Qwen2.5-32B) plans are in `../planning/`.
- `single_call_haiku/`: Claude Haiku 5.5 (claude-haiku-5-5), same protocol (8 core tasks x 3 repeats), with its MOOSE parse check (0/24 strict and lenient; tutorial control passes).
