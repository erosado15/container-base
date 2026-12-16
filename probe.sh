#!/bin/bash
echo "===PG_START==="
echo "===GW_SCAN==="
for gw in 169.254.1.1 10.20.0.1 10.20.3.1 10.24.0.1 10.20.2.1; do
  for p in 30880 30881 30080 30000 8080 8443 443 6443 80; do
    timeout 1 bash -c "echo > /dev/tcp/$gw/$p" 2>/dev/null && echo "  ★ $gw:$p"
  done
done
echo "===KS_TRY==="
for gw in 10.20.0.1 10.20.3.1 169.254.1.1; do
  for p in 30880 8080 80; do
    c=$(curl -s -m 3 -o /dev/null -w "%{http_code}" "http://$gw:$p/" 2>/dev/null)
    [ "$c" != "000" ] && echo "  $gw:$p → $c"
  done
done
echo "===ROUTE_FULL==="
cat /proc/net/route
echo "===ARP==="
cat /proc/net/arp 2>/dev/null | head -5
echo "===PG_END==="
sleep 900
