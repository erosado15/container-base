#!/bin/bash
echo "===P5_START==="
echo "===API_LONG==="
curl -sk --max-time 12 https://10.24.0.1:443/version 2>&1 | head -c 300; echo
curl -sk --max-time 12 https://10.24.0.1/api 2>&1 | head -c 200; echo
echo "===SCAN24==="
for i in 1 2 3 4 5 6 10 50 100 150 200 250 254; do
  timeout 1 bash -c "echo > /dev/tcp/10.20.3.$i/443" 2>/dev/null && echo "  ★10.20.3.$i:443"
  timeout 1 bash -c "echo > /dev/tcp/10.20.3.$i/8080" 2>/dev/null && echo "  ★10.20.3.$i:8080"
  timeout 1 bash -c "echo > /dev/tcp/10.20.3.$i/80" 2>/dev/null && echo "  ★10.20.3.$i:80"
done
echo "===SVC_NS==="
for ns in default kube-system gmi-inference-engine gmi-ce ieops monitoring; do
  for svc in redis mysql api gateway admin console; do
    h="$svc.$ns.svc.cluster.local"
    r=$(getent hosts $h 2>/dev/null | head -1 | awk '{print $1}')
    [ -n "$r" ] && echo "  ★ $h → $r"
  done
done
echo "===SHARE==="
touch /share/t$(date +%s) 2>&1 && echo "share WRITABLE" || echo "share ro"
echo "===P5_END==="
sleep 900
