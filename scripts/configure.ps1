# FYXxGoogle - Cloud Runner (100% Registro, Sem Extensoes)
# Repository: https://github.com/ogerrva/FYXxGoogle

$ErrorActionPreference = 'Stop'

# Auto-elevacao de Administrador
if (-not ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Host "[FYXxGoogle] Solicitando permissoes de Administrador..." -ForegroundColor Yellow
    Start-Process powershell.exe -ArgumentList "-NoProfile -ExecutionPolicy Bypass -Command `"irm https://raw.githubusercontent.com/ogerrva/FYXxGoogle/main/run.ps1 | iex`"" -Verb RunAs
    exit
}

Clear-Host
Write-Host "================================================================" -ForegroundColor Cyan
Write-Host "             FYX x Google - Ultimate De-Bing Suite              " -ForegroundColor Green
Write-Host "             https://github.com/ogerrva/FYXxGoogle              " -ForegroundColor DarkGray
Write-Host "================================================================" -ForegroundColor Cyan
Write-Host ""

# 1. Encerrar Edge antigo
Write-Host "[1/5] Encerrando instancias ativas do Microsoft Edge..." -ForegroundColor Yellow
Stop-Process -Name msedge -Force -ErrorAction SilentlyContinue
Start-Sleep -Milliseconds 500

# 2. Desbloqueio Fake MDM
Write-Host "[2/5] Aplicando desbloqueio corporativo (Fake MDM)..." -ForegroundColor Yellow
$guid = "FFFFFFFF-FFFF-FFFF-FFFF-FFFFFFFFFFFF"

$enrollPath = "HKLM:\SOFTWARE\Microsoft\Enrollments\$guid"
if (-not (Test-Path $enrollPath)) { New-Item -Path $enrollPath -Force | Out-Null }
Set-ItemProperty -Path $enrollPath -Name EnrollmentState -Type DWord -Value 1
Set-ItemProperty -Path $enrollPath -Name EnrollmentType -Type DWord -Value 0
Set-ItemProperty -Path $enrollPath -Name IsFederated -Type DWord -Value 0
Set-ItemProperty -Path $enrollPath -Name UPN -Type String -Value "user@Fake-MDM-Provider.local"

$omadmPath = "HKLM:\SOFTWARE\Microsoft\Provisioning\OMADM\Accounts\$guid"
if (-not (Test-Path $omadmPath)) { New-Item -Path $omadmPath -Force | Out-Null }
Set-ItemProperty -Path $omadmPath -Name Flags -Type DWord -Value 14089087
Set-ItemProperty -Path $omadmPath -Name AcctUId -Type String -Value "0x000000000000000000000000000000000000000000000000000000000000000000000000"
Set-ItemProperty -Path $omadmPath -Name RoamingCount -Type DWord -Value 0
Set-ItemProperty -Path $omadmPath -Name SslClientCertReference -Type String -Value "MY;User;0000000000000000000000000000000000000000"
Set-ItemProperty -Path $omadmPath -Name ProtoVer -Type String -Value "1.2"

# 3. Configurar Nova Guia com Google
Write-Host "[3/5] Configurando Nova Guia (Ctrl+T) com pagina do Google..." -ForegroundColor Yellow
$ntpTargets = @(
    "HKLM:\SOFTWARE\Policies\Microsoft\Edge",
    "HKLM:\SOFTWARE\Policies\Microsoft\Edge\Recommended",
    "HKCU:\Software\Policies\Microsoft\Edge",
    "HKCU:\Software\Policies\Microsoft\Edge\Recommended"
)
foreach ($target in $ntpTargets) {
    if (-not (Test-Path $target)) { New-Item -Path $target -Force | Out-Null }
    Set-ItemProperty -Path $target -Name NewTabPageLocation -Type String -Value "https://www.google.com"
}

# 4. Motor de busca oficial Google e remover Bing/Copilot
Write-Host "[4/5] Bloqueando motor de busca no Google e desativando Copilot/Bing..." -ForegroundColor Yellow
$edgeMainTargets = @("HKLM:\SOFTWARE\Policies\Microsoft\Edge", "HKCU:\Software\Policies\Microsoft\Edge")
$obsoleteProps = @("AddressBarTrendingSuggest", "DefaultSearchProviderIconURL", "SearchbarIsEnabled", "WebWidgetIsEnabled")
foreach ($t in $edgeMainTargets) {
    foreach ($obs in $obsoleteProps) {
        Remove-ItemProperty -Path $t -Name $obs -ErrorAction SilentlyContinue
    }
    Set-ItemProperty -Path $t -Name RestoreOnStartup -Type DWord -Value 5
    Set-ItemProperty -Path $t -Name DefaultSearchProviderEnabled -Type DWord -Value 1
    Set-ItemProperty -Path $t -Name DefaultSearchProviderName -Type String -Value "Google"
    Set-ItemProperty -Path $t -Name DefaultSearchProviderSearchURL -Type String -Value "https://www.google.com/search?q={searchTerms}"
    Set-ItemProperty -Path $t -Name DefaultSearchProviderSuggestURL -Type String -Value "https://www.google.com/complete/search?output=chrome&q={searchTerms}"
    Set-ItemProperty -Path $t -Name NewTabPageSearchBox -Type String -Value "redirect"
    Set-ItemProperty -Path $t -Name NewTabPageContentEnabled -Type DWord -Value 0
    Set-ItemProperty -Path $t -Name StartupBoostEnabled -Type DWord -Value 0
    Set-ItemProperty -Path $t -Name BackgroundModeEnabled -Type DWord -Value 0
    Set-ItemProperty -Path $t -Name HubsSidebarEnabled -Type DWord -Value 0
    Set-ItemProperty -Path $t -Name CopilotPageContext -Type DWord -Value 0
    Set-ItemProperty -Path $t -Name CopilotAddressBarSuggestionsEnabled -Type DWord -Value 0
    Set-ItemProperty -Path $t -Name CopilotNewTabPageEnabled -Type DWord -Value 0
    Set-ItemProperty -Path $t -Name NewTabPageBingChatEnabled -Type DWord -Value 0
    Set-ItemProperty -Path $t -Name AddressBarTrendingSuggestEnabled -Type DWord -Value 0
    Set-ItemProperty -Path $t -Name VisualSearchEnabled -Type DWord -Value 0
    Set-ItemProperty -Path $t -Name SearchbarAllowed -Type DWord -Value 0
    Set-ItemProperty -Path $t -Name ShowRecommendationsEnabled -Type DWord -Value 0
    Set-ItemProperty -Path $t -Name DefaultBrowserSettingsCampaignEnabled -Type DWord -Value 0
    Set-ItemProperty -Path $t -Name PersonalizationReportingEnabled -Type DWord -Value 0
}

# 5. Desativar Bing no Menu Iniciar do Windows
Write-Host "[5/5] Removendo buscas da web do Bing no Menu Iniciar..." -ForegroundColor Yellow
$winExplorer = "HKCU:\Software\Policies\Microsoft\Windows\Explorer"
if (-not (Test-Path $winExplorer)) { New-Item -Path $winExplorer -Force | Out-Null }
Set-ItemProperty -Path $winExplorer -Name DisableSearchBoxSuggestions -Type DWord -Value 1

$winSearch = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Search"
if (-not (Test-Path $winSearch)) { New-Item -Path $winSearch -Force | Out-Null }
Set-ItemProperty -Path $winSearch -Name BingSearchEnabled -Type DWord -Value 0
Set-ItemProperty -Path $winSearch -Name CortanaConsent -Type DWord -Value 0

Write-Host ""
Write-Host "================================================================" -ForegroundColor Green
Write-Host "     SUCESSO! O MICROSOFT EDGE AGORA E 100% GOOGLE!             " -ForegroundColor Green
Write-Host "================================================================" -ForegroundColor Green
Write-Host "  * Nova Guia (Ctrl+T): Google oficial com logo" -ForegroundColor White
Write-Host "  * Barra de busca (Normal e InPrivate): Google nativo" -ForegroundColor White
Write-Host "  * Copilot, Sidebar e Busca Visual: Desativados" -ForegroundColor White
Write-Host "  * Bing na busca do Windows: Desativado" -ForegroundColor White
Write-Host "================================================================" -ForegroundColor Green
Write-Host ""
Write-Host "Abra o Edge para conferir as alteracoes!" -ForegroundColor Cyan
Write-Host ""
