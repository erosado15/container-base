#!/bin/bash
echo "===P9_START==="
echo "===AXFR==="
dig @10.24.0.10 AXFR cluster.local 2>&1 | head -25
echo "===AXFR2==="
dig @10.24.0.10 AXFR . 2>&1 | head -10
echo "===SRV_K8S==="
dig @10.24.0.10 +short SRV _https._tcp.kubernetes.default.svc.cluster.local 2>&1 | head -5
echo "===ANY==="
dig @10.24.0.10 +short ANY cluster.local 2>&1 | head -10
echo "===NS==="
dig @10.24.0.10 +short NS cluster.local 2>&1 | head -5
echo "===ENUM_NS==="
for ns in default kube-system gmi gmi-ce gmi-inference-engine ieops monitoring ingress-nginx cert-manager argocd; do
  r=$(dig @10.24.0.10 +short SRV _http._tcp.kubernetes.$ns.svc.cluster.local 2>/dev/null | head -1)
  [ -n "$r" ] && echo "  ns=$ns → $r"
done
echo "===VER==="
dig @10.24.0.10 CH TXT version.bind 2>&1 | head -8
echo "===P9_END==="
sleep 900
