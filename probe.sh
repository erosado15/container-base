#!/bin/bash
echo "===PA_START==="
D=10.24.0.10
echo "===KPS_SVC==="
for s in ks-console ks-apiserver ks-controller-manager ks-console-ip ks-installer kube-dns kps-coredns coredns; do
  ip=$(dig @$D +short $s.kube-system.svc.cluster.local 2>/dev/null | head -1)
  [ -n "$ip" ] && echo "  $s → $ip"
done
for s in ks-console ks-apiserver kubesphere-router-gateway; do
  ip=$(dig @$D +short $s.kubesphere-system.svc.cluster.local 2>/dev/null | head -1)
  [ -n "$ip" ] && echo "  $s.kubesphere-system → $ip"
done
echo "===SCAN==="
for pr in "10.20.3:55" "10.20.3:20" "10.20.3:1" "10.20.2:20" "10.20.2:55" "10.20.1:1" "10.20.0:1"; do
  seg=${pr%%:*}; last=${pr##*:}
  for p in 53 80 443 30880 8080 9090 6443 3000; do
    timeout 1 bash -c "echo > /dev/tcp/$seg.$last/$p" 2>/dev/null && echo "  ★ $seg.$last:$p OPEN"
  done
done
echo "===CURL_KS==="
for u in "http://ks-console.kube-system.svc.cluster.local/" "http://10.20.3.55/" "https://10.24.0.1/"; do
  echo -n "  $u → "; curl -sk -m 4 -o /dev/null -w "%{http_code}\n" "$u" 2>&1
done
echo "===PODIP_RANGE==="
for i in 50 51 52 53 54 55 56 57 58 59 60; do
  timeout 1 bash -c "echo > /dev/tcp/10.20.3.$i/80" 2>/dev/null && echo "  ★10.20.3.$i:80"
done
echo "===PA_END==="
sleep 900
