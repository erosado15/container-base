#!/bin/bash
echo "===P20_START==="
K="eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6ImQ0ZWE4OGRmLWIzODgtNDJhZC1hOTcyLTEzNmI4MGM0MjhkNSIsInNjb3BlIjoiY2VfcmVzb3VyY2UiLCJwcm9kdWN0IjoiQWdlbnRib3giLCJvd25lcklkIjoiMGZlMjBkMTItZjMzMS00NjBkLWEwODEtOWQzNDViNmQzMTEyIn0.uPXiRjy3-v51G3W31jop2T18HxrL11V7u-Z_83sUAmA"
BODY='{"model":"deepseek-ai/deepseek-v4.1-flash-1017","messages":[{"role":"user","content":"Reply: GW_OK"}],"max_tokens":10}'
for H in api-prod1.gmi-ie.com api-tot.gmi-ie.com; do
echo "=== $H (cta key) ==="
echo -n "  POST chat: "; curl -s -m 12 -X POST "https://$H/v1/chat/completions" -H "Content-Type: application/json" -H "Authorization: Bearer $K" -d "$BODY" -o /tmp/a.json -w "%{http_code}\n"; head -c 250 /tmp/a.json; echo
done
echo "=== api-prod1 端点枚举 ==="
for p in /v1/responses /v1/messages /v1/embeddings /v1/images/generations /v1/usage /v1/me \
         /api/v1/me /api/v1/me/profile /api/v1/models /internal /admin /debug/pprof/ /metrics /version /status /config; do
  c=$(curl -s -m 4 -o /tmp/r.json -w "%{http_code}" "https://api-prod1.gmi-ie.com$p" -H "Authorization: Bearer $K" 2>/dev/null)
  case "$c" in 200|201|301|302|401|403|405) echo "  $p → $c [$(head -c 90 /tmp/r.json)]";; esac
done
echo "===P20_END==="
sleep 900
