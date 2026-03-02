@echo off
title OfflineMap-Track-Mono — Server
color 0A

echo.
echo ========================================
echo   Starting OfflineMap-Track-Mono Server
echo ========================================
echo.

REM ── Install server dependencies if needed ───────────────────────────────────
if not exist "server\node_modules\" (
    echo Installing server dependencies...
    cd server
    call npm install
    cd ..
    echo.
)

REM ── Download fonts if needed ────────────────────────────────────────────────
if not exist "server\fonts\Open Sans Bold" (
    echo Downloading offline fonts...
    powershell -Command "(New-Object Net.WebClient).DownloadFile('https://github.com/openmaptiles/fonts/releases/download/v2.0/v2.0.zip', 'fonts_v2.zip')"
    powershell -Command "Expand-Archive -Path 'fonts_v2.zip' -DestinationPath 'server\fonts' -Force"
    echo Fonts downloaded.
    echo.
)

REM ── Build React app if dist/ doesn't exist ──────────────────────────────────
if not exist "web\dist\" (
    echo Building React frontend...
    cd web
    if not exist "node_modules\" (
        call npm install
    )
    call npm run build
    cd ..
    echo Frontend built.
    echo.
)

REM ── Start server ────────────────────────────────────────────────────────────
echo Starting Express server...
node server\server.js

pause
