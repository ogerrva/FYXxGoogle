@echo off
:: ==============================================================================
:: Script: Restaurar Configuracoes Padrao do Microsoft Edge
:: Repository: https://github.com/ogerrva/FYXxGoogle
:: ==============================================================================
title Restaurar Padroes do Microsoft Edge

net session >nul 2>&1
if %errorlevel% neq 0 (
    powershell -Command "Start-Process cmd -ArgumentList '/c \"\"%~f0\"\"' -Verb RunAs"
    exit /b
)

echo Fechando Edge...
taskkill /F /IM msedge.exe >nul 2>&1

echo Removendo politicas personalizadas do Edge (incluindo extensao InPrivate)...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Edge" /f >nul 2>&1
reg delete "HKCU\Software\Policies\Microsoft\Edge" /f >nul 2>&1

echo Removendo modulo local FYXxGoogle InPrivate...
if exist "C:\ProgramData\FYXxGoogle" rmdir /S /Q "C:\ProgramData\FYXxGoogle" >nul 2>&1

echo Removendo simulador MDM...
reg delete "HKLM\SOFTWARE\Microsoft\Enrollments\FFFFFFFF-FFFF-FFFF-FFFF-FFFFFFFFFFFF" /f >nul 2>&1
reg delete "HKLM\SOFTWARE\Microsoft\Provisioning\OMADM\Accounts\FFFFFFFF-FFFF-FFFF-FFFF-FFFFFFFFFFFF" /f >nul 2>&1

echo Restaurando pesquisa do Windows...
reg delete "HKCU\Software\Policies\Microsoft\Windows\Explorer" /v DisableSearchBoxSuggestions /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\Search" /v BingSearchEnabled /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\Search" /v CortanaConsent /f >nul 2>&1

echo.
echo ===============================================================
echo  Edge restaurado para os padroes originais de fabrica!
echo ===============================================================
pause
