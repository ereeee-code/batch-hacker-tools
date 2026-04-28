@echo off
chcp 65001 >nul
title DARK 666
color 0c

:menu
cls
echo ==============================================
echo                 DARK 666 TOOL
echo ==============================================
echo.
echo                  [1] START
echo                  [2] EXIT
echo.
set /p choice=Select Option: 

if "%choice%"=="1" goto start
if "%choice%"=="2" exit
goto menu

:start
cls
echo Initializing DARK 666...
timeout /t 1 >nul
echo Loading network modules...
timeout /t 1 >nul
echo Plssse open discord...
timeout /t 1 >nul
echo System ready.
echo.

set /p user="Enter Discord Username: "

echo.
echo Target Locked: %user%
timeout /t 1 >nul

echo.
echo Scanning packets...
timeout /t 1 >nul
echo Bypassing firewall...
timeout /t 1 >nul
echo Extracting data...
timeout /t 1 >nul

set /a ip1=%random% %% 255
set /a ip2=%random% %% 255
set /a ip3=%random% %% 255
set /a ip4=%random% %% 255

set ip=%ip1%.%ip2%.%ip3%.%ip4%

echo.
echo IP Found: %ip%
timeout /t 2 >nul

echo.
echo Locating IP Position...
timeout /t 2 >nul

set /a latRand=%random% %% 180 - 90
set /a lonRand=%random% %% 360 - 180

set lat=%latRand%.%random:~0,3%
set lon=%lonRand%.%random:~0,3%

echo Latitude: %lat%
echo Longitude: %lon%

timeout /t 2 >nul

:: Fake country system
set /a country=%random% %% 5

if %country%==0 set place=Germany
if %country%==1 set place=USA
if %country%==2 set place=Russia
if %country%==3 set place=Brazil
if %country%==4 set place=Japan

echo Country Detected: %place%

echo.
echo Opening Google Maps location...
timeout /t 2 >nul

start https://www.google.com/maps?q=%lat%,%lon%

echo.
echo Trace Complete.
pause
goto menu