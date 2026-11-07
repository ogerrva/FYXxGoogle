<div align="center">

```
  ______   __     __  __    __                ______                         __          
 /      \ /  |   /  |/  \  /  |              /      \                       /  |         
/$$$$$$  |$$ |   $$ |$$  \/   /  __    __   /$$$$$$  |  ______    ______   _$$ |_        
$$ |_ $$/ $$ |   $$ | $$  /$$/  /  \  /  |  $$ | _$$/  /      \  /      \ / $$   |       
$$   |    $$  \ /$$/   $$/$$<   $$  \/$$/   $$ |/    |/$$$$$$  |/$$$$$$  |$$$$$$/        
$$$$/      $$  /$$/    /$$$$  \   $$  $$<    $$ |$$$$ |$$ |  $$ |$$ |  $$ |  $$ | __     
$$ |        $$ $$/    /$$ /$$  |  /$$$$  \   $$ \__$$ |$$ \__$$ |$$ \__$$ |  $$ |/  |    
$$ |         $$$/     $$ |  $$ | /$$/ $$  |  $$    $$/ $$    $$/ $$    $$/   $$  $$/     
$$/           $/      $$/   $$/  $$/   $$/    $$$$$$/   $$$$$$/   $$$$$$/     $$$$/      
```

# ⚡ FYX x Google
### *The Ultimate Edge & Windows De-Bing Suite*
**Elimine o Bing por completo e transforme o Microsoft Edge em uma experiência 100% Google nativa.**

---

[![Repo: FYXxGoogle](https://img.shields.io/badge/Project-FYXxGoogle-blueviolet?style=for-the-badge&logo=github)](https://github.com/ogerrva/FYXxGoogle)
[![Status: 100% Functional](https://img.shields.io/badge/Status-100%25%20Functional-00c853?style=for-the-badge)](https://github.com/ogerrva/FYXxGoogle)
[![Platform: Windows](https://img.shields.io/badge/Platform-Windows%2010%20%7C%2011-0078D6?style=for-the-badge&logo=windows)](https://microsoft.com)
[![Engine: Pure Google](https://img.shields.io/badge/Engine-Google%20Search-4285F4?style=for-the-badge&logo=google)](https://google.com)
[![License: MIT](https://img.shields.io/badge/License-MIT-orange.svg?style=for-the-badge)](LICENSE)

<br>

<p align="center">
  <b>Chega de MSN, anúncios de busca, feed de notícias e Bing na sua Nova Guia!</b><br>
  O <b>FYXxGoogle</b> aplica diretivas locais avançadas no Windows para fixar a logo e a página oficial do Google na Nova Guia e na barra de endereços — sem instalar extensões pesadas em segundo plano.
</p>

[⚡ Execução em 1 Linha (CMD)](#-execucao-rapida-em-1-linha-cmd) • [🎯 O que muda](#-o-que-o-fyxxgoogle-faz) • [🔬 Como funciona o Fake MDM](#-por-que-funciona-o-segredo-do-fake-mdm) • [🔄 Como Restaurar](#-como-desfazer-e-restaurar)

---

</div>

## 💥 O Problema que o FYXxGoogle Resolve

Se você já tentou colocar o Google no Microsoft Edge, percebeu que a Microsoft força o Bing a todo custo:
* ❌ Ao abrir uma **Nova Guia (`Ctrl + T`)**, a logo da Microsoft e a barra do Bing continuam lá.
* ❌ O Edge simplesmente **ignora** a política corporativa de trocar a página da nova aba em computadores pessoais/domésticos.
* ❌ A barra lateral empurra o Copilot/Bing Chat e a busca visual do Bing em imagens.
* ❌ O Windows polui a pesquisa do Menu Iniciar com resultados do Bing na web.

> **O FYXxGoogle resolve tudo em menos de 5 segundos diretamente pelo Registro do Windows.**

---

## ⚡ Execução Rápida em 1 Linha (CMD)

Basta abrir o **Prompt de Comando (CMD) como Administrador** e colar o comando único abaixo:

```cmd
reg add "HKLM\SOFTWARE\Microsoft\Enrollments\FFFFFFFF-FFFF-FFFF-FFFF-FFFFFFFFFFFF" /v EnrollmentState /t REG_DWORD /d 1 /f && reg add "HKLM\SOFTWARE\Microsoft\Enrollments\FFFFFFFF-FFFF-FFFF-FFFF-FFFFFFFFFFFF" /v EnrollmentType /t REG_DWORD /d 0 /f && reg add "HKLM\SOFTWARE\Microsoft\Enrollments\FFFFFFFF-FFFF-FFFF-FFFF-FFFFFFFFFFFF" /v IsFederated /t REG_DWORD /d 0 /f && reg add "HKLM\SOFTWARE\Microsoft\Enrollments\FFFFFFFF-FFFF-FFFF-FFFF-FFFFFFFFFFFF" /v UPN /t REG_SZ /d "user@Fake-MDM-Provider.local" /f && reg add "HKLM\SOFTWARE\Microsoft\Provisioning\OMADM\Accounts\FFFFFFFF-FFFF-FFFF-FFFF-FFFFFFFFFFFF" /v Flags /t REG_DWORD /d 14089087 /f && reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v NewTabPageLocation /t REG_SZ /d "https://www.google.com" /f && reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v NewTabPageLocation /t REG_SZ /d "https://www.google.com" /f && reg add "HKCU\Software\Policies\Microsoft\Edge" /v NewTabPageLocation /t REG_SZ /d "https://www.google.com" /f && reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v RestoreOnStartup /t REG_DWORD /d 5 /f && reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v DefaultSearchProviderEnabled /t REG_DWORD /d 1 /f && reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v DefaultSearchProviderName /t REG_SZ /d "Google" /f && reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v DefaultSearchProviderSearchURL /t REG_SZ /d "https://www.google.com/search?q={searchTerms}" /f && reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v DefaultSearchProviderSuggestURL /t REG_SZ /d "https://www.google.com/complete/search?output=chrome&q={searchTerms}" /f && reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v DefaultSearchProviderIconURL /t REG_SZ /d "https://www.google.com/favicon.ico" /f && reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v NewTabPageSearchBox /t REG_SZ /d "redirect" /f && reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v StartupBoostEnabled /t REG_DWORD /d 0 /f && reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v BackgroundModeEnabled /t REG_DWORD /d 0 /f && reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v HubsSidebarEnabled /t REG_DWORD /d 0 /f && reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v VisualSearchEnabled /t REG_DWORD /d 0 /f && reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v SearchbarAllowed /t REG_DWORD /d 0 /f && reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v ShowRecommendationsEnabled /t REG_DWORD /d 0 /f && reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v DefaultBrowserSettingsCampaignEnabled /t REG_DWORD /d 0 /f && reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Search" /v BingSearchEnabled /t REG_DWORD /d 0 /f && taskkill /F /IM msedge.exe
```

---

## 🎯 O que o FYXxGoogle Faz

| Área do Navegador | Padrão da Microsoft | Com o FYXxGoogle |
| :--- | :--- | :--- |
| **Nova Guia (`Ctrl + T`)** | Feed MSN / Notícias / Logo Microsoft | **Página Oficial do Google limpa com logo oficial** |
| **Barra de Endereços** | Bing Search ou sugestões MSN | **Google Search nativo com autocompletar** |
| **Barra Lateral / Copilot** | Botão gigante e invasivo do Copilot | **Completamente removido da interface** |
| **Hover em Imagens** | Ícone de Busca Visual do Bing | **Desativado** |
| **Avisos do Navegador** | Banners pedindo para voltar ao Bing | **100% bloqueados** |
| **Processos em Segundo Plano** | Processos zumbis consumindo RAM | **Limpos e otimizados** |
| **Pesquisa do Windows** | Bing poluindo a busca do Menu Iniciar | **Desativado (somente busca local rápida)** |

---

## 🔬 Por que Funciona? (O Segredo do Fake MDM)

A Microsoft desenvolveu o Edge para **bloquear a diretiva `NewTabPageLocation`** em computadores pessoais (`Windows Home` ou `Pro` fora de um domínio corporativo Active Directory / Intune). 

O **FYXxGoogle** contorna essa barreira de forma inteligente:
1. Simula um nó local de gerenciamento de dispositivos (**Fake MDM Provider**) em `HKLM\SOFTWARE\Microsoft\Enrollments`.
2. O motor Chromium do Edge passa a reconhecer o computador como elegível para gerenciamento corporativo.
3. A diretiva `NewTabPageLocation` é destravada, apontando a Nova Guia para `https://www.google.com`.
4. Tudo roda nativamente, **sem extensões de terceiros** consumindo memória ou bateria!

---

## 📁 Estrutura do Projeto

```text
FYXxGoogle/
├── scripts/
│   ├── Remover_Bing_Definir_Google.bat   # Script interativo em lote (.bat)
│   ├── Restaurar_Padrao_Edge.bat         # Desfaz as alterações e volta ao original
│   ├── configure.ps1                     # Script para PowerShell moderno
│   └── restore.ps1                       # Restauração em PowerShell
├── LICENSE                               # Licença MIT
└── README.md                             # Documentação Oficial
```

---

## 🔄 Como Desfazer e Restaurar

Se por qualquer motivo você desejar voltar às configurações originais de fábrica do Edge com o Bing, basta rodar no CMD como Administrador:

```cmd
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Edge" /f && reg delete "HKCU\Software\Policies\Microsoft\Edge" /f && reg delete "HKLM\SOFTWARE\Microsoft\Enrollments\FFFFFFFF-FFFF-FFFF-FFFF-FFFFFFFFFFFF" /f && reg delete "HKLM\SOFTWARE\Microsoft\Provisioning\OMADM\Accounts\FFFFFFFF-FFFF-FFFF-FFFF-FFFFFFFFFFFF" /f && taskkill /F /IM msedge.exe
```

---

## ⭐ Apoie o Projeto

Se o **FYXxGoogle** resolveu o seu problema, deixe uma **Star ⭐** no repositório para ajudar outros usuários a encontrarem essa solução!
