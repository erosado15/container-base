#!/bin/bash
echo "===PF_START==="
echo "===GMI_INTERNAL==="
for h in api-prod1.gmi-ie.com gw-prod1-us-west1.gmi-ie.com api-tot.gmi-ie.com console.gmicloud.ai api.gmi-serving.com; do
  echo -n "  $h → "
  curl -s -m 6 -o /dev/null -w "%{http_code}\n" "https://$h/" 2>&1
done
echo "===INTERNAL_API==="
for u in "https://api-prod1.gmi-ie.com/api/v1/models" "https://api-prod1.gmi-ie.com/v1/models" "https://gw-prod1-us-west1.gmi-ie.com/health"; do
  echo -n "  $u → "; curl -s -m 6 -o /dev/null -w "%{http_code}\n" "$u" 2>&1
done
echo "===K8S_VIA_DNS==="
for n in kubernetes.default gmi-ce-console ce-console api console; do
  ip=$(dig @10.24.0.10 +short $n.svc.cluster.local 2>/dev/null | head -1)
  [ -n "$ip" ] && echo "  ★ $n → $ip"
done
echo "===PF_END==="
sleep 900
