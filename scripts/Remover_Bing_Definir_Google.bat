@echo off
:: ==============================================================================
:: Script: FYXxGoogle - Ultimate De-Bing Suite (100% Registro, Sem Extensoes)
:: Repository: https://github.com/ogerrva/FYXxGoogle
:: ==============================================================================
title FYXxGoogle - Remover Bing e Fixar Google no Edge

:: 1. Auto-elevacao de Administrador
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo [FYXxGoogle] Solicitando privilegios de Administrador...
    powershell -Command "Start-Process cmd -ArgumentList '/c \"\"%~f0\"\"' -Verb RunAs"
    exit /b
)

echo ===============================================================
echo        FYXxGoogle - OTIMIZACAO DO MICROSOFT EDGE E WINDOWS
echo ===============================================================
echo.

:: 2. Encerrar Edge antigo
echo [1/5] Encerrando processos zumbis do Microsoft Edge...
taskkill /F /IM msedge.exe >nul 2>&1

:: 3. Fake MDM Unlock
echo [2/5] Aplicando desbloqueio de politicas corporativas (Fake MDM)...
set GUID=FFFFFFFF-FFFF-FFFF-FFFF-FFFFFFFFFFFF
reg add "HKLM\SOFTWARE\Microsoft\Enrollments\%GUID%" /v EnrollmentState /t REG_DWORD /d 1 /f >nul
reg add "HKLM\SOFTWARE\Microsoft\Enrollments\%GUID%" /v EnrollmentType /t REG_DWORD /d 0 /f >nul
reg add "HKLM\SOFTWARE\Microsoft\Enrollments\%GUID%" /v IsFederated /t REG_DWORD /d 0 /f >nul
reg add "HKLM\SOFTWARE\Microsoft\Enrollments\%GUID%" /v UPN /t REG_SZ /d "user@Fake-MDM-Provider.local" /f >nul

reg add "HKLM\SOFTWARE\Microsoft\Provisioning\OMADM\Accounts\%GUID%" /v Flags /t REG_DWORD /d 14089087 /f >nul
reg add "HKLM\SOFTWARE\Microsoft\Provisioning\OMADM\Accounts\%GUID%" /v AcctUId /t REG_SZ /d "0x000000000000000000000000000000000000000000000000000000000000000000000000" /f >nul
reg add "HKLM\SOFTWARE\Microsoft\Provisioning\OMADM\Accounts\%GUID%" /v RoamingCount /t REG_DWORD /d 0 /f >nul
reg add "HKLM\SOFTWARE\Microsoft\Provisioning\OMADM\Accounts\%GUID%" /v SslClientCertReference /t REG_SZ /d "MY;User;0000000000000000000000000000000000000000" /f >nul
reg add "HKLM\SOFTWARE\Microsoft\Provisioning\OMADM\Accounts\%GUID%" /v ProtoVer /t REG_SZ /d "1.2" /f >nul

:: 4. Configurar Nova Guia (New Tab) com Google
echo [3/5] Configurando Nova Guia (Ctrl+T) com Google oficial...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v NewTabPageLocation /t REG_SZ /d "https://www.google.com" /f >nul
reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v NewTabPageLocation /t REG_SZ /d "https://www.google.com" /f >nul
reg add "HKCU\Software\Policies\Microsoft\Edge" /v NewTabPageLocation /t REG_SZ /d "https://www.google.com" /f >nul
reg add "HKCU\Software\Policies\Microsoft\Edge\Recommended" /v NewTabPageLocation /t REG_SZ /d "https://www.google.com" /f >nul
reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v RestoreOnStartup /t REG_DWORD /d 5 /f >nul
reg add "HKCU\Software\Policies\Microsoft\Edge" /v RestoreOnStartup /t REG_DWORD /d 5 /f >nul

:: 5. Limpar politicas obsoletas e aplicar motor de busca Google + remover Bing/Copilot
echo [4/5] Bloqueando motor de busca no Google e desativando Copilot/Bing...
for %%K in ("HKLM\SOFTWARE\Policies\Microsoft\Edge" "HKCU\Software\Policies\Microsoft\Edge") do (
    reg delete %%K /v AddressBarTrendingSuggest /f >nul 2>&1
    reg delete %%K /v DefaultSearchProviderIconURL /f >nul 2>&1
    reg delete %%K /v SearchbarIsEnabled /f >nul 2>&1
    reg delete %%K /v WebWidgetIsEnabled /f >nul 2>&1

    reg add %%K /v DefaultSearchProviderEnabled /t REG_DWORD /d 1 /f >nul
    reg add %%K /v DefaultSearchProviderName /t REG_SZ /d "Google" /f >nul
    reg add %%K /v DefaultSearchProviderSearchURL /t REG_SZ /d "https://www.google.com/search?q={searchTerms}" /f >nul
    reg add %%K /v DefaultSearchProviderSuggestURL /t REG_SZ /d "https://www.google.com/complete/search?output=chrome&q={searchTerms}" /f >nul
    reg add %%K /v NewTabPageSearchBox /t REG_SZ /d "redirect" /f >nul
    reg add %%K /v NewTabPageContentEnabled /t REG_DWORD /d 0 /f >nul
    reg add %%K /v StartupBoostEnabled /t REG_DWORD /d 0 /f >nul
    reg add %%K /v BackgroundModeEnabled /t REG_DWORD /d 0 /f >nul
    reg add %%K /v HubsSidebarEnabled /t REG_DWORD /d 0 /f >nul
    reg add %%K /v CopilotPageContext /t REG_DWORD /d 0 /f >nul
    reg add %%K /v CopilotAddressBarSuggestionsEnabled /t REG_DWORD /d 0 /f >nul
    reg add %%K /v CopilotNewTabPageEnabled /t REG_DWORD /d 0 /f >nul
    reg add %%K /v NewTabPageBingChatEnabled /t REG_DWORD /d 0 /f >nul
    reg add %%K /v AddressBarTrendingSuggestEnabled /t REG_DWORD /d 0 /f >nul
    reg add %%K /v VisualSearchEnabled /t REG_DWORD /d 0 /f >nul
    reg add %%K /v SearchbarAllowed /t REG_DWORD /d 0 /f >nul
    reg add %%K /v ShowRecommendationsEnabled /t REG_DWORD /d 0 /f >nul
    reg add %%K /v DefaultBrowserSettingsCampaignEnabled /t REG_DWORD /d 0 /f >nul
    reg add %%K /v PersonalizationReportingEnabled /t REG_DWORD /d 0 /f >nul
)

:: 6. Desativar Bing no Menu Iniciar do Windows
echo [5/5] Desativando Bing na busca do Menu Iniciar do Windows...
reg add "HKCU\Software\Policies\Microsoft\Windows\Explorer" /v DisableSearchBoxSuggestions /t REG_DWORD /d 1 /f >nul
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Search" /v BingSearchEnabled /t REG_DWORD /d 0 /f >nul
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Search" /v CortanaConsent /t REG_DWORD /d 0 /f >nul

echo.
echo ===============================================================
echo     [OK] OTIMIZACAO CONCLUIDA COM SUCESSO!
echo     O Microsoft Edge agora e 100%% Google.
echo ===============================================================
echo.
pause
