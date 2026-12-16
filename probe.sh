#!/bin/bash
echo "===P24_START==="
echo "===REGISTRY==="
curl -s -m 6 -o /tmp/r.bin -w "  dev/v2/ → %{http_code}\n" "https://registry-dev.gmi-ie.com/v2/"
curl -s -m 6 -o /tmp/r2.bin -w "  dev/_catalog anon → %{http_code}\n" -u "admin:admin" "https://registry-dev.gmi-ie.com/v2/_catalog"
head -c 150 /tmp/r2.bin; echo
echo "===API_PROD1_FROM_GCP==="
curl -s -m 5 -o /dev/null -w "  api-prod1/health → %{http_code}\n" "https://api-prod1.gmi-ie.com/health"
echo "===P24_END==="
sleep 900
