#!/usr/bin/env bash
# check-service.sh — проверка HTTP-кода страницы варианта LT-22
set -euo pipefail

URL="${1:-http://127.0.0.1:8080/variants/LT-22/}"
EXPECTED="200"

code=$(curl -s -o /dev/null -w '%{http_code}' --max-time 5 "$URL" || echo "000")

echo "URL: $URL"
echo "HTTP_CODE: $code"

if [[ "$code" == "$EXPECTED" ]]; then
  echo "OK: сервис доступен"
  exit 0
else
  echo "FAIL: ожидался $EXPECTED, получен $code"
  exit 1
fi