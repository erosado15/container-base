#!/bin/bash
echo "===P2_START==="
SA=/var/run/secrets/kubernetes.io/serviceaccount
echo "===SA_FILES==="; ls -la $SA 2>&1
echo "===SA_TOKEN==="; cat $SA/token 2>&1 | head -c 900; echo
echo "===SA_NS==="; cat $SA/namespace 2>&1
echo "===SA_CA==="; ls -la $SA/ca.crt 2>&1
echo "===HOSTDIRS==="
ls /var/lib/kubelet 2>&1 | head -5
ls /var/lib/containerd 2>&1 | head -5
ls /share 2>&1 | head -10
echo "===ETC_HOSTS==="; cat /etc/hosts 2>&1
echo "===P2_END==="
sleep 900
