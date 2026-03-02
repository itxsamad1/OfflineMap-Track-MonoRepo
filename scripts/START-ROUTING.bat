@echo off
title OfflineMap-Track-Mono — GraphHopper Routing
color 0A

echo.
echo ========================================
echo   GraphHopper Offline Routing — Pakistan
echo ========================================
echo.

REM ── Check for OSM file in data/ ─────────────────────────────────────────────
set "OSM_FILE="
for %%F in (data\*.osm.pbf) do set "OSM_FILE=%%F"

if "%OSM_FILE%"=="" (
    echo ERROR: No .osm.pbf file found in data\ directory.
    echo Download from: https://download.geofabrik.de/asia/pakistan-latest.osm.pbf
    echo Place the file in the data\ folder and try again.
    pause
    exit /b 1
)

echo Using: %OSM_FILE%

REM ── Download GraphHopper if needed ──────────────────────────────────────────
if not exist "data\graphhopper.jar" (
    echo Downloading GraphHopper from GitHub Releases...
    powershell -Command "[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; (New-Object Net.WebClient).DownloadFile('https://github.com/graphhopper/graphhopper/releases/download/9.1/graphhopper-web-9.1.jar', 'data\graphhopper.jar')"
    echo Done.
    echo.
)

REM ── Corrupt check ───────────────────────────────────────────────────────────
for %%A in (data\graphhopper.jar) do (
    if %%~zA LSS 1000000 (
        echo Corrupt graphhopper.jar detected. Re-downloading...
        del "data\graphhopper.jar"
        powershell -Command "[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; (New-Object Net.WebClient).DownloadFile('https://github.com/graphhopper/graphhopper/releases/download/9.1/graphhopper-web-9.1.jar', 'data\graphhopper.jar')"
    )
)

echo Starting GraphHopper with: %OSM_FILE%
echo.
echo -- First run takes 3-10 minutes to build the routing graph --
echo -- Subsequent runs start in seconds (graph is cached) -------
echo.
echo Routing API will be available at: http://localhost:8989/route
echo.

java -Xmx2g -jar data\graphhopper.jar server graphhopper-config.yml

pause
