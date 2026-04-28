@echo off
title Kali GNU/Linux
color 0f
mode con: cols=90 lines=30

echo Booting Kali GNU/Linux...
timeout /t 1 >nul
echo Loading modules...
timeout /t 1 >nul
echo Starting services...
timeout /t 1 >nul

echo.
set /p user=login: 
cls

echo Welcome to Kali GNU/Linux
echo.

:terminal
<nul set /p="[92m%user%[94m@kali:~$ [0m"
set /p cmd=

if "%cmd%"=="help" (
echo Available commands: ls whoami pwd clear exit
goto terminal
)

if "%cmd%"=="whoami" (
echo %user%
goto terminal
)

if "%cmd%"=="pwd" (
echo /home/%user%
goto terminal
)

if "%cmd%"=="ls" (
echo Desktop  Documents  Downloads  Music  Pictures  Videos
goto terminal
)

if "%cmd%"=="clear" (
cls
goto terminal
)

if "%cmd%"=="exit" (
exit
)

echo Command not found: %cmd%
goto terminal