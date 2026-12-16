#!/bin/bash
echo "===PC_START==="
D=10.24.0.10
echo "===EGRESS_IP==="
curl -s -m 5 https://api.ipify.org; echo
echo "===DNS_ENUM==="
NAMES="api gateway console admin backend redis mysql postgres mongo kafka rabbitmq minio s3 ie-api ie-gateway server inference engine model maas auth user billing scheduler console-api ks-console ks-apiserver"
NSS="default kube-system gmi gmi-ce ce prod ie gmi-inference-engine monitoring ieops kubesphere-system gmi-serving"
for ns in $NSS; do
  for s in $NAMES; do
    ip=$(dig @$D +short ${s}.${ns}.svc.cluster.local 2>/dev/null | head -1)
    if [ -n "$ip" ] && [ "${ip:0:1}" = "1" ]; then echo "  ★ ${s}.${ns} → $ip"; fi
  done
done
echo "===HOST_ENUM==="
for h in ie-redis-service.gmi-inference-engine.gmi-inference-engine.svc.cluster.local \
         ie-redis.gmi-inference-engine.svc.cluster.local \
         redis-master.gmi-inference-engine.svc.cluster.local \
         api-prod1.gmi-ie.com gateway-prod-us.gmi-serving.com; do
  ip=$(dig @$D +short $h 2>/dev/null | head -1)
  [ -n "$ip" ] && echo "  ★ $h → $ip"
done
echo "===GCS_TEST==="
curl -s -m 6 -o /dev/null -w "  gmi-video bucket: %{http_code}\n" "https://storage.googleapis.com/storage/v1/b/gmi-video-assests-prod/o?maxResults=1"
echo "===PC_END==="
sleep 900
