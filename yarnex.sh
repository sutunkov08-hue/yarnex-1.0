#!/usr/bin/env bash
# ЯРНЕКС 1.0 — запуск как программы: окно приложения Chromium без адресной строки
DIR="$(cd "$(dirname "$0")" && pwd)"

if [ ! -f "$DIR/index.html" ]; then
  echo ""
  echo "  ЯРНЕКС 1.0 — файл index.html не найден рядом с yarnex.sh"
  echo ""
  exit 1
fi
PAGE="file://$DIR/index.html"

for B in google-chrome chromium chromium-browser microsoft-edge brave-browser; do
  if command -v "$B" >/dev/null 2>&1; then
    exec "$B" --app="$PAGE" --window-size=1280,800
  fi
done

# Chromium-браузер не найден — открываем системным способом
if command -v xdg-open >/dev/null 2>&1; then
  exec xdg-open "$PAGE"
elif command -v open >/dev/null 2>&1; then
  exec open "$PAGE"
else
  echo "Ярнекс: не найден браузер для запуска. Откройте index.html вручную." >&2
  exit 1
fi
