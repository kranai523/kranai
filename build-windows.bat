@echo off
chcp 65001 >nul
title KranAI Nova - Windows EXE Oluşturucu
where node >nul 2>nul
if errorlevel 1 (
  echo Node.js LTS kurulu degil. https://nodejs.org adresinden kurun.
  pause
  exit /b 1
)
call npm install
if errorlevel 1 goto error
call npm run dist:win
if errorlevel 1 goto error
echo.
echo BASARILI: dist\KranAI-Nova-Setup-1.0.0.exe olusturuldu.
explorer dist
pause
exit /b 0
:error
echo.
echo EXE olusturulamadi. Hata mesajlarini kontrol edin.
pause
exit /b 1
