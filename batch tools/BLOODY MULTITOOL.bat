@echo off
chcp 65001 >nul
title BLOODY MULTITOOL
color 0C
mode con: cols=110 lines=35

:menu
cls
echo.
echo  ██░ ██  ▄▄▄       ▄████▄   ██ ▄█▀▄▄▄█████▓ ▒█████   ▒█████   ██▓
echo ▓██░ ██▒▒████▄    ▒██▀ ▀█   ██▄█▒ ▓  ██▒ ▓▒▒██▒  ██▒▒██▒  ██▒▓██▒
echo ▒██▀▀██░▒██  ▀█▄  ▒▓█    ▄ ▓███▄░ ▒ ▓██░ ▒░▒██░  ██▒▒██░  ██▒▒██░
echo ░▓█ ░██ ░██▄▄▄▄██ ▒▓▓▄ ▄██▒▓██ █▄ ░ ▓██▓ ░ ▒██   ██░▒██   ██░▒██░
echo ░▓█▒░██▓ ▓█   ▓██▒▒ ▓███▀ ░▒██▒ █▄  ▒██▒ ░ ░ ████▓▒░░ ████▓▒░░██████▒
echo  ▒ ░░▒░▒ ▒▒   ▓▒█░░ ░▒ ▒  ░▒ ▒▒ ▓▒  ▒ ░░   ░ ▒░▒░▒░ ░ ▒░▒░▒░ ░ ▒░▓  ░
echo  ▒ ░▒░ ░  ▒   ▒▒ ░  ░  ▒   ░ ░▒ ▒░    ░      ░ ▒ ▒░   ░ ▒ ▒░ ░ ░ ▒  ░
echo  ░  ░░ ░  ░   ▒   ░        ░ ░░ ░   ░      ░ ░ ░ ▒  ░ ░ ░ ▒    ░ ░
echo  ░  ░  ░      ░  ░░ ░      ░  ░                ░ ░      ░ ░      ░  ░
echo.
echo ================= BLOODY NETWORK MULTITOOL =================
echo.
echo [1] IP Geo Info not working try 2
echo [2] IP Tracker (Google Maps)
echo [3] Ping Target
echo [4] Traceroute
echo [5] DNS Lookup
echo [6] Port Scanner
echo [7] WiFi Recon
echo [8] System Info
echo [9] Local Network Scan
echo [10] My IP Info
echo [11] Exit
echo.
set /p choice=Select Tool ^>

if "%choice%"=="1" goto geo
if "%choice%"=="2" goto tracker
if "%choice%"=="3" goto ping
if "%choice%"=="4" goto trace
if "%choice%"=="5" goto dns
if "%choice%"=="6" goto portscan
if "%choice%"=="7" goto wifi
if "%choice%"=="8" goto sysinfo
if "%choice%"=="9" goto netscan
if "%choice%"=="10" goto myip
if "%choice%"=="11" exit

goto menu

:geo
cls
echo ===== IP GEO INFO =====
set /p ip=Enter IP:
curl -s http://ip-api.com/json/%ip%
pause
goto menu

:tracker
cls
echo ===== IP TRACKER =====
set /p ip=Enter IP:

for /f "tokens=2 delims=:" %%a in ('curl -s http://ip-api.com/json/%ip% ^| findstr "lat"') do set lat=%%a
for /f "tokens=2 delims=:" %%a in ('curl -s http://ip-api.com/json/%ip% ^| findstr "lon"') do set lon=%%a

set lat=%lat:,=%
set lon=%lon:,=%

echo Latitude: %lat%
echo Longitude: %lon%

start https://www.google.com/maps?q=%lat%,%lon%
pause
goto menu

:ping
cls
echo ===== PING TOOL =====
set /p ip=Enter IP or Domain:
ping %ip%
pause
goto menu

:trace
cls
echo ===== TRACEROUTE =====
set /p ip=Enter IP or Domain:
tracert %ip%
pause
goto menu

:dns
cls
echo ===== DNS LOOKUP =====
set /p domain=Enter Domain:
nslookup %domain%
pause
goto menu

:portscan
cls
echo ===== PORT SCANNER =====
set /p ip=Enter Target IP:
echo.
echo Scanning common ports...
echo.

for %%p in (21 22 80 443 3389) do (
echo Checking port %%p ...
powershell -command "if((Test-NetConnection %ip% -Port %%p).TcpTestSucceeded){echo [OPEN] %%p}else{echo [CLOSED] %%p}"
)

pause
goto menu

:wifi
cls
echo ===== WIFI RECON =====
echo.
echo Saved WiFi Profiles:
netsh wlan show profiles
echo.
set /p name=Enter WiFi name to view password:
netsh wlan show profile name="%name%" key=clear
pause
goto menu

:sysinfo
cls
echo ===== SYSTEM INFO =====
systeminfo
pause
goto menu

:netscan
cls
echo ===== LOCAL NETWORK DEVICES =====
arp -a
pause
goto menu

:myip
cls
echo ===== MY IP INFO =====
curl -s http://ip-api.com/json/
pause
goto menu