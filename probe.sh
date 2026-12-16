#!/bin/bash
echo "===PROBE_START==="
echo "UID: $(id 2>&1)"
echo "HOSTNAME: $(hostname 2>&1)"
echo "KVER: $(uname -r 2>&1)"
echo "===CGROUP==="
cat /proc/1/cgroup 2>&1
echo "===PROCCOUNT==="
ls /proc 2>/dev/null | grep -c '^[0-9]'
echo "===PID1==="
tr '\0' ' ' < /proc/1/cmdline 2>&1; echo
echo "===HOSTROOT==="
ls /proc/1/root/ 2>&1 | head -25
echo "===HOSTROOT_ETC==="
ls /proc/1/root/etc/ 2>&1 | head -10
echo "===MOUNT==="
head -12 /proc/1/mountinfo 2>&1
echo "===ENVKEYS==="
env | grep -iE 'kube|host|node|pod' | head -10
echo "===PROBE_END==="
sleep 600
