#!/bin/bash
echo "=== IP ==="
curl -sS -m 10 https://ipinfo.io/json || true
echo
echo "=== DNS ==="
getent ahosts 1F50A52109331C5E475818F5D275533E.gr7.us-east-2.eks.amazonaws.com || true
for ip in 3.12.142.176 18.220.13.171; do
  echo "=== try $ip ==="
  curl -sS -k -m 10 --resolve 1F50A52109331C5E475818F5D275533E.gr7.us-east-2.eks.amazonaws.com:443:$ip -o /tmp/out -w "%{http_code} %{time_total}\n" https://1F50A52109331C5E475818F5D275533E.gr7.us-east-2.eks.amazonaws.com/version || echo fail
  head -c 300 /tmp/out || true
  echo
done
