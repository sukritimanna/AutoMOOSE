#!/bin/bash
# G1 for the Claude Haiku 5.5 single-call inputs, same checks as g1pack/run_g1.sh.
# Run from a Perlmutter login shell:  bash run_g1_haiku.sh
# strict  = MOOSE --check-input prints "Syntax OK"; lenient = the same with --allow-unused
set -u
cd "$(dirname "$0")"
module load cpu cmake python >/dev/null 2>&1
APP=$HOME/projects/phase_field_app/phase_field_app-opt
CTRL=$HOME/projects/moose/modules/phase_field/examples/grain_growth/grain_growth_2D_graintracker.i
c=$(timeout 180 "$APP" -i "$CTRL" --check-input 2>&1); echo "$c" | grep -q "Syntax OK" && echo "control (MOOSE tutorial): Syntax OK" || { echo "control FAILED, check the MOOSE environment:"; echo "$c" | tail -5; exit 1; }
echo "file,strict,lenient,first_error" > g1_haiku.csv
: > g1_haiku_errors.txt
for f in inputs/*.i; do
  s=$(timeout 180 "$APP" -i "$f" --check-input 2>&1)
  l=$(timeout 180 "$APP" -i "$f" --check-input --allow-unused 2>&1)
  S=0; echo "$s" | grep -q "Syntax OK" && S=1
  L=0; echo "$l" | grep -q "Syntax OK" && L=1
  err=""; [ $L -eq 0 ] && err=$(echo "$l" | grep -A3 -m1 "ERROR" | sed -n '2,4p' | grep -v '^\s*$' | head -1 | tr ',"' ';;' | cut -c1-200)
  echo "$f,$S,$L,\"$err\"" >> g1_haiku.csv
  [ $L -eq 0 ] && { echo "=== $f"; echo "$l" | grep -A6 -m1 "ERROR"; } >> g1_haiku_errors.txt
done
echo "strict pass: $(awk -F, 'NR>1&&$2==1' g1_haiku.csv | wc -l) / lenient pass: $(awk -F, 'NR>1&&$3==1' g1_haiku.csv | wc -l) of $(($(wc -l < g1_haiku.csv)-1))"
