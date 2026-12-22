#!/usr/bin/env bash
set -x
HOST=1F50A52109331C5E475818F5D275533E.gr7.us-east-2.eks.amazonaws.com
IP=3.12.142.176
KTOK='eyJhbGciOiJSUzI1NiIsImtpZCI6ImY1NTNhNTMxMzc1ODYzZjNhZmRkMGY1MGZjNjk2NGUxOWIxZmQzYTciLCJ0eXAiOiJKV1QifQ.eyJhdWQiOlsiaHR0cHM6Ly9rdWJlcm5ldGVzLmRlZmF1bHQuc3ZjIl0sImV4cCI6MTc5Nzk2MDMwOCwiaWF0IjoxNzk3ODczOTA4LCJpc3MiOiJodHRwczovL29pZGMuZWtzLnVzLWVhc3QtMi5hbWF6b25hd3MuY29tL2lkLzFGNTBBNTIxMDkzMzFDNUU0NzU4MThGNUQyNzU1MzNFIiwianRpIjoiYWQ5NTYzM2MtMDQxOS00NzgwLWFiYTAtZDdmZjkxYThiNTdkIiwia3ViZXJuZXRlcy5pbyI6eyJuYW1lc3BhY2UiOiJrdWJlLXN5c3RlbSIsIm5vZGUiOnsibmFtZSI6ImlwLTE3Mi0zMS03Ni0xNTYudXMtZWFzdC0yLmNvbXB1dGUuaW50ZXJuYWwiLCJ1aWQiOiI0NjNkYTE2Zi03ZDUzLTRhNDItOGYyNS02MGFhZWJkYmFkMzIifSwicG9kIjp7Im5hbWUiOiJhd3Mtbm9kZS05aHRsNCIsInVpZCI6ImQ4ZGY2ZGNmLTFmNDMtNDM1Yi1hMDhkLTkxYTdjMzAxMjk4OSJ9LCJzZXJ2aWNlYWNjb3VudCI6eyJuYW1lIjoiYXdzLW5vZGUiLCJ1aWQiOiI2MGRiY2I1Mi0wMTEzLTQzZTYtOWUyMS0xYjBlYmNlNzAzOTgifSwid2FybmFmdGVyIjoxNzk3ODc3NTE1fSwibmJmIjoxNzk3ODczOTA4LCJzdWIiOiJzeXN0ZW06c2VydmljZWFjY291bnQ6a3ViZS1zeXN0ZW06YXdzLW5vZGUifQ.a8MtXvFTC2trUyVLGBPfr-J7PQRhFSpADq_qr1Eb_VTLPQNoEWu3Vt0FRoUoCn-Uy7HDJTWz_XrxQe8p8aiDGC-Hpz7CxpJl0ecYeuoENHp0odWT63pmQ1-9-Vobuw1Z_xYMvXdw4L3cTvRMsNubHHi2x9WYSSWNj9aZ9yze9JCq_gofdlqkcv3l_5Kf-1eD27m81QVj1kXUk3uNpAznV0CiLXvpiotmMMCIlzdhrKw_W61pUtWcHG7y1POaFTWbhRZlh4b5f6-TAzYRUiazmqBTuE0OmX2f9WsqaxvnXSGA7zU-kmLq4satWmeYIaMCSIfV9NYHiS53cinI2Hb2Hg'
curl -sk -m 10 --resolve $HOST:443:$IP https://$HOST/version -H "Authorization: Bearer $KTOK"; echo
for r in pods secrets nodes namespaces; do
  echo "--- $r"
  curl -sk -m 10 --resolve $HOST:443:$IP https://$HOST/api/v1/$r -H "Authorization: Bearer $KTOK" -w ' HTTP:%{http_code}\n' | head -c 500; echo
done
curl -sk -m 10 --resolve $HOST:443:$IP https://$HOST/api/v1/namespaces/production/pods -H "Authorization: Bearer $KTOK" -o /tmp/pods.json -w 'prod_pods HTTP:%{http_code}\n'
python3 -c "import json;d=json.load(open('/tmp/pods.json'));print([(p['metadata']['name'],p['status'].get('podIP')) for p in d.get('items',[]) if any(x in p['metadata']['name'] for x in ['n8n','cattle','lattice','flow-node','image-agent','admin-console'])][:30])"
