#!/usr/bin/env bash
# AutoMOOSE — Start
# Usage: bash start.sh

if [ -f "config.env" ]; then
    export $(grep -v '^#' config.env | xargs)
    echo "✓ Loaded config.env"
else
    echo "✗ config.env not found"; exit 1
fi

MOOSE_OK=false
[ -f "$MOOSE_EXEC" ] && MOOSE_OK=true
$MOOSE_OK && echo "✓ MOOSE found: $MOOSE_EXEC" || echo "⚠  MOOSE not found — input-only mode"
if [ -n "$LLM_API_KEY$ANTHROPIC_API_KEY$LLM_BASE_URL" ] && [ "$ANTHROPIC_API_KEY" != "sk-ant-..." ]; then
    echo "✓ LLM backend: ${LLM_PROVIDER:-anthropic} ${LLM_MODEL:-} ${LLM_BASE_URL:-}"
else
    echo "⚠  No LLM backend configured — narration and chat disabled"
fi

echo ""
echo "Backend  → http://localhost:8000"
echo "Frontend → http://localhost:5173"
echo "Ctrl+C to stop both."
echo ""

conda activate moose 2>/dev/null || true
uvicorn automoose.server:app --port 8000 &
BACKEND_PID=$!
sleep 2
cd frontend && npm run dev &
FRONTEND_PID=$!
cd ..

trap "kill $BACKEND_PID $FRONTEND_PID 2>/dev/null; echo 'Stopped.'" INT
wait
