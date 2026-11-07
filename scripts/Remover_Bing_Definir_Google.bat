@echo off
:: ==============================================================================
:: Script: Definir Google como Padrao Total e Nova Guia no Edge (Remove Bing)
:: Repository: edge-google-default
:: ==============================================================================
title Configurar Google Padrao e Nova Guia no Edge

:: Verifica privilegios de Administrador
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo Solicitando privilegios de Administrador...
    powershell -Command "Start-Process cmd -ArgumentList '/c \"\"%~f0\"\"' -Verb RunAs"
    exit /b
)

echo ===============================================================
echo   FECHANDO INSTANCIAS ANTIGAS DO MICROSOFT EDGE...
echo ===============================================================
taskkill /F /IM msedge.exe >nul 2>&1

echo.
echo ===============================================================
echo   APLICANDO DESBLOQUEIO DE POLITICA EMPRESARIAL (FAKE MDM)
echo ===============================================================
:: O Windows bloqueia a troca de Nova Guia em PCs pessoais / fora de dominio.
:: As chaves abaixo simulam gerenciamento corporativo local para desbloquear a politica:
set GUID=FFFFFFFF-FFFF-FFFF-FFFF-FFFFFFFFFFFF
reg add "HKLM\SOFTWARE\Microsoft\Enrollments\%GUID%" /v EnrollmentState /t REG_DWORD /d 1 /f
reg add "HKLM\SOFTWARE\Microsoft\Enrollments\%GUID%" /v EnrollmentType /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Microsoft\Enrollments\%GUID%" /v IsFederated /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Microsoft\Enrollments\%GUID%" /v UPN /t REG_SZ /d "user@Fake-MDM-Provider.local" /f

reg add "HKLM\SOFTWARE\Microsoft\Provisioning\OMADM\Accounts\%GUID%" /v Flags /t REG_DWORD /d 14089087 /f
reg add "HKLM\SOFTWARE\Microsoft\Provisioning\OMADM\Accounts\%GUID%" /v AcctUId /t REG_SZ /d "0x000000000000000000000000000000000000000000000000000000000000000000000000" /f
reg add "HKLM\SOFTWARE\Microsoft\Provisioning\OMADM\Accounts\%GUID%" /v RoamingCount /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Microsoft\Provisioning\OMADM\Accounts\%GUID%" /v SslClientCertReference /t REG_SZ /d "MY;User;0000000000000000000000000000000000000000" /f
reg add "HKLM\SOFTWARE\Microsoft\Provisioning\OMADM\Accounts\%GUID%" /v ProtoVer /t REG_SZ /d "1.2" /f

echo.
echo ===============================================================
echo   CONFIGURANDO NOVA GUIA (NEW TAB) E MOTOR DO GOOGLE NO EDGE
echo ===============================================================

:: 1. Forcar a Nova Guia (Nova Aba) a abrir diretamente a pagina do Google com a logo
reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v NewTabPageLocation /t REG_SZ /d "https://www.google.com" /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v NewTabPageLocation /t REG_SZ /d "https://www.google.com" /f
reg add "HKCU\Software\Policies\Microsoft\Edge" /v NewTabPageLocation /t REG_SZ /d "https://www.google.com" /f
reg add "HKCU\Software\Policies\Microsoft\Edge\Recommended" /v NewTabPageLocation /t REG_SZ /d "https://www.google.com" /f

:: 2. Ao abrir o Edge, abrir a Nova Guia (Google)
reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v RestoreOnStartup /t REG_DWORD /d 5 /f
reg add "HKCU\Software\Policies\Microsoft\Edge" /v RestoreOnStartup /t REG_DWORD /d 5 /f

:: 3. Definir Google como mecanismo de busca padrao na barra de enderecos
reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v DefaultSearchProviderEnabled /t REG_DWORD /d 1 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v DefaultSearchProviderName /t REG_SZ /d "Google" /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v DefaultSearchProviderSearchURL /t REG_SZ /d "https://www.google.com/search?q={searchTerms}" /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v DefaultSearchProviderSuggestURL /t REG_SZ /d "https://www.google.com/complete/search?output=chrome&q={searchTerms}" /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v DefaultSearchProviderIconURL /t REG_SZ /d "https://www.google.com/favicon.ico" /f

:: 4. Redirecionar buscas na Nova Guia para o Google
reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v NewTabPageSearchBox /t REG_SZ /d "redirect" /f

:: 5. Desativar impulso e processos zumbis em segundo plano para o Edge sempre aplicar politicas limpas
reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v StartupBoostEnabled /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v BackgroundModeEnabled /t REG_DWORD /d 0 /f

:: 6. Desativar barra lateral (Sidebar), Copilot e busca do Bing
reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v HubsSidebarEnabled /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v CopilotPageContext /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v NewTabPageBingChatEnabled /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v AddressBarTrendingSuggest /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v VisualSearchEnabled /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v SearchbarAllowed /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v SearchbarIsEnabled /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v WebWidgetIsEnabled /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v ShowRecommendationsEnabled /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v DefaultBrowserSettingsCampaignEnabled /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v PersonalizationReportingEnabled /t REG_DWORD /d 0 /f

:: Aplicar tambem em HKCU
reg add "HKCU\Software\Policies\Microsoft\Edge" /v DefaultSearchProviderEnabled /t REG_DWORD /d 1 /f
reg add "HKCU\Software\Policies\Microsoft\Edge" /v DefaultSearchProviderName /t REG_SZ /d "Google" /f
reg add "HKCU\Software\Policies\Microsoft\Edge" /v DefaultSearchProviderSearchURL /t REG_SZ /d "https://www.google.com/search?q={searchTerms}" /f
reg add "HKCU\Software\Policies\Microsoft\Edge" /v DefaultSearchProviderSuggestURL /t REG_SZ /d "https://www.google.com/complete/search?output=chrome&q={searchTerms}" /f
reg add "HKCU\Software\Policies\Microsoft\Edge" /v DefaultSearchProviderIconURL /t REG_SZ /d "https://www.google.com/favicon.ico" /f
reg add "HKCU\Software\Policies\Microsoft\Edge" /v NewTabPageSearchBox /t REG_SZ /d "redirect" /f
reg add "HKCU\Software\Policies\Microsoft\Edge" /v StartupBoostEnabled /t REG_DWORD /d 0 /f
reg add "HKCU\Software\Policies\Microsoft\Edge" /v BackgroundModeEnabled /t REG_DWORD /d 0 /f
reg add "HKCU\Software\Policies\Microsoft\Edge" /v HubsSidebarEnabled /t REG_DWORD /d 0 /f
reg add "HKCU\Software\Policies\Microsoft\Edge" /v CopilotPageContext /t REG_DWORD /d 0 /f
reg add "HKCU\Software\Policies\Microsoft\Edge" /v NewTabPageBingChatEnabled /t REG_DWORD /d 0 /f
reg add "HKCU\Software\Policies\Microsoft\Edge" /v AddressBarTrendingSuggest /t REG_DWORD /d 0 /f
reg add "HKCU\Software\Policies\Microsoft\Edge" /v VisualSearchEnabled /t REG_DWORD /d 0 /f
reg add "HKCU\Software\Policies\Microsoft\Edge" /v SearchbarAllowed /t REG_DWORD /d 0 /f
reg add "HKCU\Software\Policies\Microsoft\Edge" /v SearchbarIsEnabled /t REG_DWORD /d 0 /f
reg add "HKCU\Software\Policies\Microsoft\Edge" /v WebWidgetIsEnabled /t REG_DWORD /d 0 /f
reg add "HKCU\Software\Policies\Microsoft\Edge" /v ShowRecommendationsEnabled /t REG_DWORD /d 0 /f
reg add "HKCU\Software\Policies\Microsoft\Edge" /v DefaultBrowserSettingsCampaignEnabled /t REG_DWORD /d 0 /f
reg add "HKCU\Software\Policies\Microsoft\Edge" /v PersonalizationReportingEnabled /t REG_DWORD /d 0 /f

:: 7. Desativar Bing na pesquisa do Menu Iniciar do Windows
reg add "HKCU\Software\Policies\Microsoft\Windows\Explorer" /v DisableSearchBoxSuggestions /t REG_DWORD /d 1 /f
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Search" /v BingSearchEnabled /t REG_DWORD /d 0 /f
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Search" /v CortanaConsent /t REG_DWORD /d 0 /f

echo.
echo ===============================================================
echo  CONFIGURACAO CONCLUIDA COM SUCESSO!
echo  Abra o Microsoft Edge para ver o Google em todas as abas.
echo ===============================================================
pause
