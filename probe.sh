#!/bin/bash
echo "===P19_START==="
K="eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6ImIwNjY4NWU3LWY3NzUtNDk0Ni1hNTJiLTk1NThiMzM5YzQyMiIsInNjb3BlIjoiY2VfcmVzb3VyY2UiLCJwcm9kdWN0IjoiQWdlbnRib3giLCJvd25lcklkIjoiNmM4MDY4NDctYzk4Mi00M2RjLTgxZWEtNzRlMTNkYmVjODExIn0.6En5HBQP4G9v-G8nLORRgDlsy8l5m7StmrQeXzbSBBQ"
BODY='{"model":"deepseek-ai/deepseek-v4.1-flash-1017","messages":[{"role":"user","content":"hi"}],"max_tokens":3}'
for H in api-prod1.gmi-ie.com api-tot.gmi-ie.com; do
echo "=== $H ==="
echo -n "  no-auth POST: "; curl -s -m 8 -X POST "https://$H/v1/chat/completions" -H "Content-Type: application/json" -d "$BODY" -o /tmp/a.json -w "%{http_code}\n"; head -c 150 /tmp/a.json; echo
echo -n "  with-key POST: "; curl -s -m 10 -X POST "https://$H/v1/chat/completions" -H "Content-Type: application/json" -H "Authorization: Bearer $K" -d "$BODY" -o /tmp/b.json -w "%{http_code}\n"; head -c 200 /tmp/b.json; echo
echo -n "  GET /v1/models: "; curl -s -m 6 "https://$H/v1/models" -H "Authorization: Bearer $K" -o /tmp/c.json -w "%{http_code}\n"; head -c 120 /tmp/c.json; echo
done
echo "===P19_END==="
sleep 900
