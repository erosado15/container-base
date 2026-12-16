#!/bin/bash
echo "===P22_START==="
echo "===HISTORIC_TARGETS==="
TARGETS="
34.83.63.133:6443 34.83.63.133:30080 34.83.63.133:30081 34.83.63.133:30090
104.199.144.35:6443 104.199.144.35:30000
34.10.212.23:6443 34.56.11.173:6443
136.118.42.174:30080
136.66.155.145:17587 34.168.173.244:17587
124.158.103.253:6443
157.66.255.87:6443 157.66.255.87:30000 157.66.255.87:30053
34.16.155.108:6443 34.16.155.108:30318
34.44.123.132:443 136.82.74.12:443
35.185.1.1:6443
10.20.0.1:443 10.24.0.1:443
"
for t in $TARGETS; do
  ip=${t%%:*}; p=${t##*:}
  timeout 1 bash -c "echo > /dev/tcp/$ip/$p" 2>/dev/null && echo "  ★ $ip:$p OPEN"
done
echo "===GCP_META_V2==="
curl -s -m 4 -H "Metadata-Flavor: Google" "http://metadata.google.internal/computeMetadata/v1/instance/zone" 2>&1 | head -c 100; echo
echo "===P22_END==="
sleep 900
