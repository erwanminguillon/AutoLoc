#!/bin/bash
set -e
cd "$(dirname "$0")"
base=http://localhost:8080
curl -fsS "$base/api/public/ping" >/dev/null || { echo "Start AutoLoc in IntelliJ first."; exit 1; }
docker compose -p erwanlab2 up -d
for i in {1..15}; do
    curl -fsS "$base/api/public/ping" >/dev/null
    curl -fsS -u student:student123 "$base/api/hello" >/dev/null
done
clear
echo "AutoLoc - GET requests with curl"
printf "%-23s %10s %10s %10s\n" "Route" "Anonymous" "Student" "Admin"
for route in /api/public/ping /api/hello /api/admin/report; do
    printf "%-23s %10s %10s %10s\n" "$route" \
      "$(curl -sS -o /dev/null -w '%{http_code}' "$base$route")" \
      "$(curl -sS -o /dev/null -w '%{http_code}' -u student:student123 "$base$route")" \
      "$(curl -sS -o /dev/null -w '%{http_code}' -u admin:admin123 "$base$route")"
done
if [ "$(uname)" = Darwin ]; then
    open -a StarUML docs/AutoLoc-Erwan.mdj
    open 'http://localhost/phpmyadmin/index.php?route=/table/structure&db=autoloc_erwan&table=payment'
    sleep 12
    open 'http://localhost:9090/targets' 'http://localhost:3000/d/erwan-autoloc'
fi
