#!/bin/bash
echo "===P4_START==="
echo "===CAPS==="; grep -E "CapEff|CapPrm|Seccomp" /proc/self/status 2>&1
echo "===ROUTE==="; ip route 2>/dev/null || cat /proc/net/route
echo "===DNSENUM==="
for s in kube-dns.kube-system.svc.cluster.local ie-redis-service.gmi-inference-engine.svc.cluster.local cmdb.default.svc.cluster.local; do
  echo -n "$s → "; getent hosts $s 2>&1 | head -1
done
echo "===KUBELET_SCAN==="
for ip in 10.20.0.1 10.20.3.1 10.20.3.2 10.20.255.1 10.24.0.1; do
  for p in 10250 10255 6443 443; do
    timeout 1 bash -c "echo > /dev/tcp/$ip/$p" 2>/dev/null && echo "  ★ $ip:$p OPEN"
  done
done
echo "===POD_SCAN==="
for i in 1 2 3 4 5 121 122 123; do
  timeout 1 bash -c "echo > /dev/tcp/10.20.3.$i/8080" 2>/dev/null && echo "  ★ 10.20.3.$i:8080"
done
echo "===ENVALL==="; env | sort | head -30
echo "===P4_END==="
sleep 900
