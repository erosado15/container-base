#!/bin/bash
echo "===P32_START==="
K=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6ImQ0ZWE4OGRmLWIzODgtNDJhZC1hOTcyLTEzNmI4MGM0MjhkNSIsInNjb3BlIjoiY2VfcmVzb3VyY2UiLCJwcm9kdWN0IjoiQWdlbnRib3giLCJvd25lcklkIjoiMGZlMjBkMTItZjMzMS00NjBkLWEwODEtOWQzNDViNmQzMTEyIn0.YiPskoNWhSYrtCSlh3pfWpx96oV5_V1r9jCK06aZ5Zs
echo "K_TAIL=${K: -20}"
H="https://api-prod1.gmi-ie.com"
echo "=== chat/completions ==="
curl -sS -m 25 -X POST "$H/v1/chat/completions" -H "Content-Type: application/json" -H "Authorization: Bearer $K" \
 -d '{"model":"deepseek-ai/deepseek-v4.1-flash-1017","messages":[{"role":"user","content":"say OK1"}],"max_tokens":10}' \
 -o /tmp/a.json -w "  %{http_code}\n"; head -c 200 /tmp/a.json; echo
echo "=== /v1/messages (Anthropic) ==="
curl -sS -m 25 -X POST "$H/v1/messages" -H "Content-Type: application/json" -H "x-api-key: $K" -H "anthropic-version: 2023-06-01" \
 -d '{"model":"claude-sonnet-4-5-20250929","max_tokens":10,"messages":[{"role":"user","content":"say CLAUDE_OK"}]}' \
 -o /tmp/b.json -w "  %{http_code}\n"; head -c 300 /tmp/b.json; echo
echo "=== /v1/responses (OpenAI) ==="
curl -sS -m 25 -X POST "$H/v1/responses" -H "Content-Type: application/json" -H "Authorization: Bearer $K" \
 -d '{"model":"gpt-5.5","input":"say RESP_OK"}' -o /tmp/c.json -w "  %{http_code}\n"; head -c 300 /tmp/c.json; echo
echo "=== /v1/embeddings ==="
curl -sS -m 20 -X POST "$H/v1/embeddings" -H "Content-Type: application/json" -H "Authorization: Bearer $K" \
 -d '{"model":"text-embedding-3-small","input":"hi"}' -o /tmp/d.json -w "  %{http_code}\n"; head -c 200 /tmp/d.json; echo
echo "=== /v1/models ==="
curl -sS -m 10 "$H/v1/models" -H "Authorization: Bearer $K" -o /tmp/e.json -w "  %{http_code}\n"; head -c 200 /tmp/e.json; echo
echo "===P32_END==="
sleep 900
