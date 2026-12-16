#!/bin/bash
echo "===P21_START==="
K="eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6ImIwNjY4NWU3LWY3NzUtNDk0Ni1hNTJiLTk1NThiMzM5YzQyMiIsInNjb3BlIjoiY2VfcmVzb3VyY2UiLCJwcm9kdWN0IjoiQWdlbnRib3giLCJvd25lcklkIjoiNmM4MDY4NDctYzk4Mi00M2RjLTgxZWEtNzRlMTNkYmVjODExIn0.6En5HBQP4G9v-G8nLORRgDlsy8l5m7StmrQeXzbSBBQ"
echo "=== GW_HOSTS ==="
for H in gw-tot-us-west1.gmi-ie.com gw-prod1-us-west1.gmi-ie.com gw-prod-us.gmi-ie.com; do
  echo -n "  $H/health: "; curl -s -m 5 -o /dev/null -w "%{http_code}\n" "https://$H/health" 2>&1
done
echo "=== MESSAGES_ANTHROPIC ==="
curl -s -m 12 -X POST "https://api-prod1.gmi-ie.com/v1/messages" -H "Content-Type: application/json" -H "Authorization: Bearer $K" \
  -d '{"model":"claude-sonnet-4-5","max_tokens":10,"messages":[{"role":"user","content":"hi"}]}' -o /tmp/m.json -w "api-prod1 messages → %{http_code}\n"; head -c 200 /tmp/m.json; echo
echo "=== RESPONSES ==="
curl -s -m 12 -X POST "https://api-prod1.gmi-ie.com/v1/responses" -H "Content-Type: application/json" -H "Authorization: Bearer $K" \
  -d '{"model":"gpt-5.5","input":"hi"}' -o /tmp/r2.json -w "api-prod1 responses → %{http_code}\n"; head -c 200 /tmp/r2.json; echo
echo "=== EMBEDDINGS ==="
curl -s -m 10 -X POST "https://api-prod1.gmi-ie.com/v1/embeddings" -H "Content-Type: application/json" -H "Authorization: Bearer $K" \
  -d '{"model":"text-embedding-3-small","input":"hi"}' -o /tmp/e.json -w "embeddings → %{http_code}\n"; head -c 150 /tmp/e.json; echo
echo "===P21_END==="
sleep 900
