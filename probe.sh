#!/bin/bash
echo "===P23_START==="
for h in netbox-api.iowa.infra.gmicloud.ai netbox-infra-denver.gmicloud.ai netbox-infra-gcp.gmicloud.ai; do
echo "=== $h ==="
for p in / /api/ /api/status/ /api/dcim/devices/ /api/ipam/prefixes/ /api/secrets/secrets/ /login/ /api/users/users/; do
  c=$(curl -s -m 5 -o /tmp/x.bin -w "%{http_code}" "https://$h$p" 2>/dev/null)
  case "$c" in 200|201|301|302|401|403) echo "  $p → $c [$(head -c 100 /tmp/x.bin | tr -d '\n')]";; esac
done
done
echo "=== BARE_IP ==="
curl -s -m 5 -o /tmp/y.bin -w "136.82.74.12/ → %{http_code}\n" "https://136.82.74.12/"
head -c 200 /tmp/y.bin; echo
echo "===P23_END==="
sleep 900
