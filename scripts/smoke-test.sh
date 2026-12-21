#!/usr/bin/env sh
# Docker obrazini quradi, konteynerni ishga tushiradi va asosiy tekshiruvlarni bajaradi.
# Ishlatish:  sh scripts/smoke-test.sh          (standart port 2025)
#             PORT=8080 sh scripts/smoke-test.sh
set -eu

PORT="${PORT:-2025}"
IMAGE="protocol-explorer:smoke"
NAME="protocol-explorer-smoke"
BASE="http://127.0.0.1:${PORT}"
FAIL=0

cd "$(dirname "$0")/.."

docker build -q -t "$IMAGE" . >/dev/null
docker rm -f "$NAME" >/dev/null 2>&1 || true
docker run -d --name "$NAME" -p "${PORT}:2025" "$IMAGE" >/dev/null
trap 'docker rm -f "$NAME" >/dev/null 2>&1 || true' EXIT

# Nginx tayyor bo'lishini kutish
i=0
until curl -fs -o /dev/null "$BASE/"; do
  i=$((i + 1))
  if [ "$i" -ge 20 ]; then echo "Server javob bermadi"; docker logs "$NAME"; exit 1; fi
  sleep 0.5
done

# check <yo'l> <kutilgan HTTP kod> <tavsif>
check() {
  code=$(curl -s -o /dev/null -w '%{http_code}' "$BASE$1")
  if [ "$code" = "$2" ]; then
    echo "OK    $code  $1  ($3)"
  else
    echo "XATO  $code  $1  ($3, kutilgan: $2)"
    FAIL=1
  fi
}

# not_served <yo'l> <fayldagi matn> <tavsif>
# SPA qoidasi bo'yicha yo'q yo'l index.html ni qaytaradi (200), shuning uchun
# javob ichida shu faylning o'z matni yo'qligini tekshiramiz
not_served() {
  if curl -s "$BASE$1" | grep -q "$2"; then
    echo "XATO  $1  ($3: fayl ichidagisi ko'rinib turibdi)"
    FAIL=1
  else
    echo "OK    $1  ($3)"
  fi
}

check /                      200 "bosh sahifa"
check /index.html            200 "index.html"
check /site.webmanifest      200 "PWA manifest"
check /favicon.svg           200 "ikonka"
check /robots.txt            200 "robots.txt"
check /ixtiyoriy/yol         200 "SPA yo'li index.html ga qaytadi"
check /.git/config           404 ".git yopiq"
not_served /Dockerfile       "FROM nginx"        "Dockerfile serverda yo'q"
not_served /nginx.conf       "server_name"       "nginx.conf serverda yo'q"
not_served /docker/nginx.conf "server_name"      "docker/nginx.conf serverda yo'q"
not_served /README.md        "# Protocol"        "README serverda yo'q"
check /assets/yoq-fayl.js    404 "yo'q asset 404 beradi"

# index.html dagi har bir /assets/ fayl haqiqatan bormi
for a in $(curl -s "$BASE/" | grep -o '/assets/[A-Za-z0-9._-]*'); do
  check "$a" 200 "index.html ichidagi havola"
done

# Manifest ichidagi ikonkalar
for icon in $(curl -s "$BASE/site.webmanifest" | grep -o '"/[^"]*\.png"' | tr -d '"'); do
  check "$icon" 200 "manifest ikonkasi"
done

# Sarlavhalar
headers=$(curl -sI "$BASE/assets/$(ls app/assets | grep '^index-.*\.js$')")
echo "$headers" | grep -qi 'cache-control: public, max-age=31536000, immutable' \
  && echo "OK    /assets/ uchun uzoq kesh" || { echo "XATO  /assets/ kesh sarlavhasi"; FAIL=1; }
curl -sI "$BASE/" | grep -qi 'cache-control: no-cache' \
  && echo "OK    index.html uchun no-cache" || { echo "XATO  index.html kesh sarlavhasi"; FAIL=1; }
curl -sI "$BASE/site.webmanifest" | grep -qi 'content-type: application/manifest+json' \
  && echo "OK    manifest turi to'g'ri" || { echo "XATO  manifest Content-Type"; FAIL=1; }
curl -sI "$BASE/" | grep -qi 'x-content-type-options: nosniff' \
  && echo "OK    xavfsizlik sarlavhalari" || { echo "XATO  xavfsizlik sarlavhalari"; FAIL=1; }

if [ "$FAIL" -eq 0 ]; then echo "Hammasi joyida"; else echo "Xatolar bor"; exit 1; fi
