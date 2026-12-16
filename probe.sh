#!/bin/bash
echo "===P31_START==="
K=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6ImQ0ZWE4OGRmLWIzODgtNDJhZC1hOTcyLTEzNmI4MGM0MjhkNSIsInNjb3BlIjoiY2VfcmVzb3VyY2UiLCJwcm9kdWN0IjoiQWdlbnRib3giLCJvd25lcklkIjoiMGZlMjBkMTItZjMzMS00NjBkLWEwODEtOWQzNDViNmQzMTEyIn0.YiPskoNWhSYrtCSlh3pfWpx96oV5_V1r9jCK06aZ5Zs
echo "K_LEN=${#K}"
echo "=== ONE REQUEST, FULL OUTPUT ==="
curl -sS -m 25 -X POST "https://api-prod1.gmi-ie.com/v1/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $K" \
  -d '{"model":"deepseek-ai/deepseek-v4.1-flash-1017","messages":[{"role":"user","content":"Reply exactly: STRICT_TEST"}],"max_tokens":20}' \
  -D /tmp/hdrs.txt -o /tmp/body.txt -w "HTTP_CODE=%{http_code}\n"
echo "--- HEADERS ---"; cat /tmp/hdrs.txt | head -8
echo "--- BODY (full) ---"; cat /tmp/body.txt
echo
echo "=== SECOND REQUEST (same) ==="
curl -sS -m 25 -X POST "https://api-prod1.gmi-ie.com/v1/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $K" \
  -d '{"model":"deepseek-ai/deepseek-v4.1-flash-1017","messages":[{"role":"user","content":"hi"}],"max_tokens":3}' \
  -o /tmp/b2.txt -w "HTTP_CODE=%{http_code}\n"
cat /tmp/b2.txt
echo
echo "===P31_END==="
sleep 900
