@echo off
chcp 65001 > nul

REM Установка путей
set PROJECT=C:\Users\User\Documents\GitHub\Cross-platform-development\DocFX\docs
set DOCFX="C:\Program Files\docfx\docfx.exe"

cd /d "%PROJECT%"

echo Генерация документации...
powershell -Command "(Get-Content 'docfx.json') -replace '\"pdf\": true', '\"pdf\": false' | Set-Content 'docfx.json'"

%DOCFX% docfx.json --logLevel warning >nul 2>nul

powershell -Command "(Get-Content 'docfx.json') -replace '\"pdf\": false', '\"pdf\": true' | Set-Content 'docfx.json'"

echo Запуск сервера...
start "DocFX Server" cmd /c "cd /d "%PROJECT%" && %DOCFX% serve _site --port 8080 && pause"

timeout /t 2 >nul
start http://localhost:8080

echo Готово! Открываю браузер...