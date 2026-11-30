<#
.SYNOPSIS
    Configura o Google como padrao total no Edge e desativa o Bing no Windows.
.DESCRIPTION
    Aplica politicas de registro e o desbloqueio MDM local para forcar NewTabPageLocation.
#>

# Requer Administrador
if (-not ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Warning "Este script requer privilegios de Administrador. Solicitando elevacao..."
    if ($PSCommandPath) {
        Start-Process powershell.exe -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`"" -Verb RunAs
    } else {
        Start-Process powershell.exe -ArgumentList "-NoProfile -ExecutionPolicy Bypass -Command `"irm https://raw.githubusercontent.com/ogerrva/FYXxGoogle/main/run.ps1 | iex`"" -Verb RunAs
    }
    exit
}

Write-Host ">>> Finalizando instancias ativas do Microsoft Edge..." -ForegroundColor Cyan
Stop-Process -Name msedge -Force -ErrorAction SilentlyContinue

Write-Host ">>> Aplicando desbloqueio de politica empresarial (Fake MDM)..." -ForegroundColor Yellow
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

Write-Host ">>> Configurando Google como busca padrao e Nova Guia..." -ForegroundColor Green
$edgePolicies = @(
    "HKLM:\SOFTWARE\Policies\Microsoft\Edge",
    "HKLM:\SOFTWARE\Policies\Microsoft\Edge\Recommended",
    "HKCU:\Software\Policies\Microsoft\Edge",
    "HKCU:\Software\Policies\Microsoft\Edge\Recommended"
)

foreach ($path in $edgePolicies) {
    if (-not (Test-Path $path)) { New-Item -Path $path -Force | Out-Null }
    Set-ItemProperty -Path $path -Name NewTabPageLocation -Type String -Value "https://www.google.com"
}

$mainPolicies = @("HKLM:\SOFTWARE\Policies\Microsoft\Edge", "HKCU:\Software\Policies\Microsoft\Edge")
foreach ($path in $mainPolicies) {
    Set-ItemProperty -Path $path -Name RestoreOnStartup -Type DWord -Value 5
    Set-ItemProperty -Path $path -Name DefaultSearchProviderEnabled -Type DWord -Value 1
    Set-ItemProperty -Path $path -Name DefaultSearchProviderName -Type String -Value "Google"
    Set-ItemProperty -Path $path -Name DefaultSearchProviderSearchURL -Type String -Value "https://www.google.com/search?q={searchTerms}"
    Set-ItemProperty -Path $path -Name DefaultSearchProviderSuggestURL -Type String -Value "https://www.google.com/complete/search?output=chrome&q={searchTerms}"
    Set-ItemProperty -Path $path -Name DefaultSearchProviderIconURL -Type String -Value "https://www.google.com/favicon.ico"
    Set-ItemProperty -Path $path -Name NewTabPageSearchBox -Type String -Value "redirect"
    Set-ItemProperty -Path $path -Name StartupBoostEnabled -Type DWord -Value 0
    Set-ItemProperty -Path $path -Name BackgroundModeEnabled -Type DWord -Value 0
    Set-ItemProperty -Path $path -Name HubsSidebarEnabled -Type DWord -Value 0
    Set-ItemProperty -Path $path -Name CopilotPageContext -Type DWord -Value 0
    Set-ItemProperty -Path $path -Name NewTabPageBingChatEnabled -Type DWord -Value 0
    Set-ItemProperty -Path $path -Name AddressBarTrendingSuggest -Type DWord -Value 0
    Set-ItemProperty -Path $path -Name VisualSearchEnabled -Type DWord -Value 0
    Set-ItemProperty -Path $path -Name SearchbarAllowed -Type DWord -Value 0
    Set-ItemProperty -Path $path -Name SearchbarIsEnabled -Type DWord -Value 0
    Set-ItemProperty -Path $path -Name WebWidgetIsEnabled -Type DWord -Value 0
    Set-ItemProperty -Path $path -Name ShowRecommendationsEnabled -Type DWord -Value 0
    Set-ItemProperty -Path $path -Name DefaultBrowserSettingsCampaignEnabled -Type DWord -Value 0
    Set-ItemProperty -Path $path -Name PersonalizationReportingEnabled -Type DWord -Value 0
}

Write-Host ">>> Desativando Bing na busca do Windows..." -ForegroundColor Yellow
$winExplorer = "HKCU:\Software\Policies\Microsoft\Windows\Explorer"
if (-not (Test-Path $winExplorer)) { New-Item -Path $winExplorer -Force | Out-Null }
Set-ItemProperty -Path $winExplorer -Name DisableSearchBoxSuggestions -Type DWord -Value 1

$winSearch = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Search"
if (-not (Test-Path $winSearch)) { New-Item -Path $winSearch -Force | Out-Null }
Set-ItemProperty -Path $winSearch -Name BingSearchEnabled -Type DWord -Value 0
Set-ItemProperty -Path $winSearch -Name CortanaConsent -Type DWord -Value 0

Write-Host "`n[SUCESSO] Microsoft Edge configurado com sucesso com Google em 100% do navegador!" -ForegroundColor Green
