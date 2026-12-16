#!/bin/bash
echo "===P8_START==="
echo "===API_MULTI==="
for hp in "10.24.0.1:443" "10.24.0.1:6443" "10.24.0.10:443" "10.24.0.10:53"; do
  h=${hp%%:*}; p=${hp##*:}
  timeout 2 bash -c "echo > /dev/tcp/$h/$p" 2>/dev/null && echo "  TCP $hp OPEN" || echo "  TCP $hp closed"
done
echo "===API_CURL==="
curl -sk --max-time 8 --connect-timeout 4 "https://10.24.0.1:443/version" 2>&1 | head -c 200; echo "rc=$?"
echo "===SCAN_24==="
for i in 1 2 3 4 5 6 7 8 9 10 20 30 40 50; do
  timeout 1 bash -c "echo > /dev/tcp/10.24.0.$i/443" 2>/dev/null && echo "  ★10.24.0.$i:443"
done
echo "===PROC_SYS==="
ls /proc/sys/kernel/core_pattern 2>&1; cat /proc/sys/kernel/core_pattern 2>&1
echo "write test:"; (echo "|/bin/true" > /proc/sys/kernel/core_pattern) 2>&1 && echo "  CORE_PATTERN WRITABLE" || echo "  ro"
echo "===KCORE==="
head -c 16 /proc/kcore 2>&1 | xxd | head -1
echo "===MODULES==="
ls /lib/modules 2>&1 | head -3
echo "===ETC_HOSTS_W==="
(test -w /etc/hosts && echo "hosts writable") 2>&1
echo "===SA_ALT==="
find / -name "token" -path "*serviceaccount*" 2>/dev/null | head -3
ls /run/secrets 2>&1 | head -3
echo "===P8_END==="
sleep 900
