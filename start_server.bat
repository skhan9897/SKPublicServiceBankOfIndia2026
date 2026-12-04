@echo off
title SK Public Service Bank of India Backend Server
echo ========================================================
echo  SK PUBLIC SERVICE BANK OF INDIA - SERVER LAUNCHER
echo  Developed by Sajid Khan
echo  Server Port: 8081 | Context: /SKPublicServiceBankOfIndia
echo ========================================================
set "JAVA_HOME=C:\Program Files\Java\jdk-17"
set "M2_HOME=C:\Program Files\Apache\apache-maven-3.9.16"
set "PATH=%JAVA_HOME%\bin;%M2_HOME%\bin;%PATH%"

cd /d "%~dp0"
echo Starting Server on http://192.168.0.111:8081/SKPublicServiceBankOfIndia...
call mvn jetty:run
pause
