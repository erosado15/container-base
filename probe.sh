#!/bin/bash
echo "===P18_START==="
for H in api-prod1.gmi-ie.com api-tot.gmi-ie.com; do
echo "=== $H ==="
for p in /health /healthz /ready /version /metrics /api /api/v1 /v1 /v1/models /api/v1/models \
         /api/v1/ie/requestqueue/models /v1/chat/completions /debug/pprof/ /debug/vars \
         /swagger.json /openapi.json /admin /internal /status /config /actuator; do
  c=$(curl -s -m 4 -o /tmp/r.bin -w "%{http_code}" "https://$H$p" 2>/dev/null)
  case "$c" in 200|201|301|302|401|403|405) echo "  $p → $c [$(head -c 80 /tmp/r.bin)]";; esac
done
done
echo "===P18_END==="
sleep 900
