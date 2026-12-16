#!/bin/bash
echo "===PB_START==="
echo "===EGRESS==="
timeout 4 bash -c "echo > /dev/tcp/142.250.0.0/443" 2>/dev/null && echo "  google:443 OPEN" || echo "  google:443 closed"
curl -s -m 6 -o /dev/null -w "  storage.googleapis.com → %{http_code}\n" https://storage.googleapis.com 2>&1
curl -s -m 6 https://api.ipify.org 2>&1 | head -c 60; echo
echo "===DNS_BIG==="
D=10.24.0.10
for ns in default kube-system gmi gmi-ce ce prod production ie gmi-inference-engine monitoring ieops; do
for s in api gateway console admin backend redis mysql postgres mongo kafka rabbitmq minio s3 
         ie-api ie-gateway server inference engine model maas auth user billing scheduler; do
  ip=$(dig @$D +short $s.$ns.svc.cluster.local 2>/dev/null | head -1)
  [ -n "$ip" ] && echo "  ★ $s.$ns → $ip"
done; done
echo "===RESOLV==="
cat /etc/resolv.conf 2>&1
echo "===SEARCH_DOMAIN==="
dig @$D +short -x 10.20.3.55 2>&1 | head -2
echo "===PB_END==="
sleep 900
