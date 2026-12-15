#!/bin/bash
DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$DIR"

PORT=8765
URL="http://127.0.0.1:${PORT}/"

# Cek Python yang benar-benar bisa jalan (di macOS, python3 bisa berupa pemicu instalasi Xcode)
PYTHON_BIN=""
for p in python3 python; do
  if command -v "$p" >/dev/null 2>&1 && "$p" --version >/dev/null 2>&1; then PYTHON_BIN="$p"; break; fi
done

if [ -z "$PYTHON_BIN" ]; then
  echo "Python tidak ditemukan. StockPro dibuka langsung sebagai file."
  echo "PENTING: data saat dibuka langsung TERPISAH dari data saat dibuka lewat launcher."
  echo "Jika data lama tidak muncul, gunakan Import CSV / JSON dengan file backup terakhir."
  open "$DIR/stockpro_html_offline.html"
  exit 0
fi

echo "Menjalankan StockPro di ${URL}"
echo "Biarkan jendela ini terbuka selama memakai StockPro. Tekan Control+C untuk berhenti."
"$PYTHON_BIN" -m http.server "$PORT" --bind 127.0.0.1 &
SERVER_PID=$!
trap 'kill $SERVER_PID 2>/dev/null' EXIT
sleep 1
open "$URL" >/dev/null 2>&1 || true
wait $SERVER_PID
