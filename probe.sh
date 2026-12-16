#!/bin/bash
echo "===P3_START==="
echo "===DNS==="
getent hosts ie-redis-service.gmi-inference-engine.svc.cluster.local 2>&1
getent hosts kubernetes.default.svc.cluster.local 2>&1
echo "===REDIS6379==="
(printf 'PING\r\n'; sleep 1) | nc -w 3 ie-redis-service.gmi-inference-engine.svc.cluster.local 6379 2>&1 | head -c 200
echo
echo "===REDIS_DIRECT==="
(printf 'PING\r\n'; sleep 1) | nc -w 3 10.24.0.1 6379 2>&1 | head -c 100
echo
echo "===K8S_API==="
curl -sk --max-time 5 https://10.24.0.1:443/version 2>&1 | head -c 400
echo
echo "===K8S_ANON==="
curl -sk --max-time 5 https://10.24.0.1:443/api/v1/namespaces 2>&1 | head -c 300
echo
echo "===SHARE==="
ls -la /share 2>&1 | head -15
echo "===P3_END==="
sleep 900
