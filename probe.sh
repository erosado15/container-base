#!/bin/bash
echo "===P17_START==="
echo "===SCAN_ALL==="
HOSTS="console.gmicloud.ai api.gmi-serving.com api-prod1.gmi-ie.com gw-prod1-us-west1.gmi-ie.com api-tot.gmi-ie.com nacos.gateway-prod-us.gmi-serving.com nacos.prod-ie-observe.gmi-serving.com keycloak-infra-denver.gmicloud.ai keycloak-infra-gcp.gmicloud.ai netbox-api.iowa.infra.gmicloud.ai netbox-infra-gcp.gmicloud.ai grafana-infra-gcp.gmicloud.ai harbor.twlab02.infra.gmicloud.ai docs.gmicloud.ai asset.gmicloud.ai"
PATHS="/ /health /healthz /api /api/v1 /api/v1/models /metrics /version /status /openapi.json"
for h in $HOSTS; do
  for p in $PATHS; do
    c=$(curl -s -m 4 -o /dev/null -w "%{http_code}" "https://$h$p" 2>/dev/null)
    case "$c" in 200|201|204|301|302) echo "  ★ $h$p → $c";; esac
  done
done
echo "===USAGELOG_FROM_GCP==="
curl -s -m 5 "https://console.gmicloud.ai/api/v1/ie/usagelog/get_usagelogs" 2>&1 | head -c 150; echo
echo "===P17_END==="
sleep 900
