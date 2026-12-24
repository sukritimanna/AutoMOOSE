# Single-call baseline, Claude Haiku 5.5 (claude-haiku-5-5), 24 Dec 2026
Same prompt, system message, 8 core tasks x 3 repeats and 16000-token limit as ../single_call/run_single_call.py.
- inputs/: the 24 inputs as returned (Markdown fences stripped)
- full_log.jsonl: per-call time and token usage (total 4416 in / 184348 out)
- stated_values.json: stated-value scores (21/24 carry every stated value)
- run_g1_haiku.sh, g1_haiku.csv, g1_haiku_errors.txt: MOOSE --check-input, strict and lenient, with a MOOSE tutorial as control (control: Syntax OK; Haiku: 0/24 strict, 0/24 lenient)
