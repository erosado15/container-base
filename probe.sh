#!/bin/bash
echo "===P30_START==="
K="eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6ImQ0ZWE4OGRmLWIzODgtNDJhZC1hOTcyLTEzNmI4MGM0MjhkNSIsInNjb3BlIjoiY2VfcmVzb3VyY2UiLCJwcm9kdWN0IjoiQWdlbnRib3giLCJvd25lcklkIjoiMGZlMjBkMTItZjMzMS00NjBkLWEwODEtOWQzNDViNmQzMTEyIn0.uPXiRjy3-v51G3W31jop2T18HxrL11V7u-Z_83sUAmA"
echo "=== DNS ==="
getent ahostsv4 api-prod1.gmi-ie.com | awk '{print $1}' | sort -u
echo "=== 20 ROUNDS ==="
OK=0; BAD=0
for i in $(seq 1 20); do
  c=$(curl -s -m 12 -X POST "https://api-prod1.gmi-ie.com/v1/chat/completions" -H "Content-Type: application/json" -H "Authorization: Bearer $K" \
   -d '{"model":"deepseek-ai/deepseek-v4.1-flash-1017","messages":[{"role":"user","content":"Reply exactly: GW_HIT"}],"max_tokens":16}' -o /tmp/o$i.json -w "%{http_code}")
  if [ "$c" = "200" ]; then OK=$((OK+1)); echo "  [$i] 200 $(head -c 120 /tmp/o$i.json)"; else BAD=$((BAD+1)); echo "  [$i] $c"; fi
done
echo "RESULT: 200=$OK  non200=$BAD"
echo "===P30_END==="
sleep 900
