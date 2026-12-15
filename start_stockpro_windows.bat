@echo off
setlocal
cd /d "%~dp0"

set PORT=8765
set URL=http://127.0.0.1:%PORT%/

rem Cek Python yang benar-benar bisa jalan (bukan shortcut Microsoft Store)
set PY=
py -3 --version >nul 2>nul && set PY=py -3
if not defined PY python --version >nul 2>nul && set PY=python

if not defined PY goto nopython

echo Menjalankan StockPro di %URL%
echo Biarkan jendela ini terbuka selama memakai StockPro. Tutup jendela ini untuk berhenti.
start "" cmd /c "timeout /t 2 /nobreak >nul & start "" %URL%"
%PY% -m http.server %PORT% --bind 127.0.0.1
goto :eof

:nopython
echo Python tidak ditemukan. StockPro dibuka langsung sebagai file.
echo.
echo PENTING: data saat dibuka langsung TERPISAH dari data saat dibuka lewat launcher.
echo Jika data lama tidak muncul, buka menu Import CSV / JSON dan pilih file backup terakhir.
start "" "%~dp0stockpro_html_offline.html"
pause
