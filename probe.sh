#!/bin/bash
echo "===P25_START==="
K="eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6ImIwNjY4NWU3LWY3NzUtNDk0Ni1hNTJiLTk1NThiMzM5YzQyMiIsInNjb3BlIjoiY2VfcmVzb3VyY2UiLCJwcm9kdWN0IjoiQWdlbnRib3giLCJvd25lcklkIjoiNmM4MDY4NDctYzk4Mi00M2RjLTgxZWEtNzRlMTNkYmVjODExIn0.6En5HBQP4G9v-G8nLORRgDlsy8l5m7StmrQeXzbSBBQ"
for H in asia-northeast1.ie-gateway.gmi-serving.com us-west1.ie-gateway.gmi-serving.com poc.inference-engine.gmi-serving.com experiment1.gmi-serving.com experiment2.gmi-serving.com gemma3.ie2.gmi-serving.com llm-proxy3.gateway-prod-us.gmi-serving.com; do
  echo "=== $H ==="
  for p in / /health /healthz /ready /v1/models; do
    c=$(curl -s -m 4 -o /tmp/x.bin -w "%{http_code}" "https://$H$p" 2>/dev/null)
    case "$c" in 200|201|401|403|405) echo "  $p → $c [$(head -c 70 /tmp/x.bin | tr -d '\n')]";; esac
  done
  echo -n "  POST chat: "
  curl -s -m 8 -X POST "https://$H/v1/chat/completions" -H "Content-Type: application/json" -H "Authorization: Bearer $K" \
    -d '{"model":"deepseek-ai/deepseek-v4.1-flash-1017","messages":[{"role":"user","content":"hi"}],"max_tokens":3}' -o /tmp/y.bin -w "%{http_code}\n"
  head -c 120 /tmp/y.bin; echo
done
echo "===P25_END==="
sleep 900
