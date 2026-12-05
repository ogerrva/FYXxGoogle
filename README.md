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
### *The Ultimate Edge & Windows De-Bing Suite (Normal + InPrivate)*
**Elimine o Bing por completo — inclusive nas guias privadas (InPrivate) — e transforme o Microsoft Edge em uma experiência 100% Google.**

---

[![GitHub Release](https://img.shields.io/github/v/release/ogerrva/FYXxGoogle?style=for-the-badge&color=7928CA&logo=github)](https://github.com/ogerrva/FYXxGoogle/releases/latest)
[![Status: 100% Functional](https://img.shields.io/badge/Status-100%25%20Functional-00c853?style=for-the-badge)](https://github.com/ogerrva/FYXxGoogle)
[![InPrivate: Supported](https://img.shields.io/badge/InPrivate-100%25%20Google-4285F4?style=for-the-badge&logo=google)](https://github.com/ogerrva/FYXxGoogle)
[![Platform: Windows](https://img.shields.io/badge/Platform-Windows%2010%20%7C%2011-0078D6?style=for-the-badge&logo=windows)](https://microsoft.com)
[![License: MIT](https://img.shields.io/badge/License-MIT-orange.svg?style=for-the-badge)](LICENSE)

<br>

<p align="center">
  <b>Chega de MSN, anúncios de busca, feed de notícias e Bing na sua Nova Guia ou no modo InPrivate!</b><br>
  O <b>FYXxGoogle</b> combina diretivas locais avançadas (Fake MDM) com o micromódulo open-source <b>FYXxGoogle InPrivate</b> para fixar o Google em <b>100% das janelas normais e privadas</b> do Microsoft Edge.
</p>

[⚡ Executar em 1 Linha](#-execucao-rapida-em-1-linha-sem-baixar-nada) • [📥 Download Direto (.BAT / .ZIP)](#-download-direto-executável) • [🕵️ Modo InPrivate](#-suporte-total-ao-modo-inprivate-v110) • [🎯 O que muda](#-o-que-o-fyxxgoogle-faz) • [🔄 Como Restaurar](#-como-desfazer-e-restaurar)

---

</div>

## ⚡ Execução Rápida em 1 Linha (Sem Baixar Nada)

Execute diretamente via terminal no seu computador:

### 🔹 No Prompt de Comando (CMD):
Abra o **Prompt de Comando (CMD) como Administrador** e cole:

```cmd
curl -sL https://raw.githubusercontent.com/ogerrva/FYXxGoogle/main/FYXxGoogle.bat -o %temp%\fyx.bat && %temp%\fyx.bat
```

### 🔹 No PowerShell / Terminal:
Abra o **PowerShell como Administrador** e cole:

```powershell
irm https://raw.githubusercontent.com/ogerrva/FYXxGoogle/main/run.ps1 | iex
```

---

## 📥 Download Direto (Executável / Release)

Prefere baixar o arquivo pronto para dar dois cliques ou levar em um pendrive?

| Arquivo | Descrição | Download |
| :--- | :--- | :---: |
| 🚀 **`FYXxGoogle.bat`** | **Executável direto (Recomendado)**. Basta baixar e dar 2 cliques. Auto-solicita privilégios de Administrador. | [**Baixar .BAT**](https://github.com/ogerrva/FYXxGoogle/releases/latest/download/FYXxGoogle.bat) |
| 📦 **`FYXxGoogle-v1.1.0.zip`** | Pacote completo offline com todos os scripts (`.bat` e `.ps1`), módulo InPrivate (`.crx`) e restaurador. | [**Baixar .ZIP**](https://github.com/ogerrva/FYXxGoogle/releases/latest/download/FYXxGoogle-v1.1.0.zip) |
| 🔄 **`Restaurar_Padrao_Edge.bat`** | Script de reversão para restaurar os padrões de fábrica do Edge a qualquer momento. | [**Baixar Restaurador**](https://github.com/ogerrva/FYXxGoogle/releases/latest/download/Restaurar_Padrao_Edge.bat) |

👉 Ou veja todos os arquivos na página oficial de **[Releases](https://github.com/ogerrva/FYXxGoogle/releases/latest)**.

---

## 🕵️ Suporte Total ao Modo InPrivate (v1.1.0)

Por padrão, a Microsoft **trava a caixa "Pesquisa InPrivate com o Microsoft Bing"** diretamente no código compilado do Edge e ignora a política `NewTabPageLocation` em janelas privadas.

Para eliminar o Bing **também nas guias privadas (`Ctrl + Shift + N`)**, o FYXxGoogle v1.1.0 instala automaticamente o micromódulo open-source **`FYXxGoogle InPrivate`** (apenas ~2.8 KB, código 100% auditável em `extension/src/`):
- ✅ Redireciona instantaneamente toda Nova Guia InPrivate (`edge://newtab`) direto para `https://www.google.com` com a logo oficial.
- ✅ Redireciona automaticamente qualquer busca acidental em `bing.com/search?q=...` para `google.com/search?q=...`.
- ✅ Instalado via política oficial (`ExtensionInstallForcelist`) — **sem Modo de Desenvolvedor e sem avisos chatos**.

> **⚠️ Passo único obrigatório do Edge (1 clique):**
> Por política de segurança do Chromium, nenhuma diretiva pode marcar "Permitir em InPrivate" sem um clique do usuário. Ao finalizar o script, o Edge abrirá automaticamente na página do **FYXxGoogle InPrivate** — basta marcar a caixinha **"Permitir em InPrivate"** uma única vez e pronto!

---

## 🎯 O que o FYXxGoogle Faz

| Área do Navegador | Padrão da Microsoft | Com o FYXxGoogle |
| :--- | :--- | :--- |
| **Nova Guia (`Ctrl + T`)** | Feed MSN / Notícias / Logo Microsoft | **Página Oficial do Google limpa com logo oficial** |
| **Nova Guia InPrivate (`Ctrl + Shift + N`)** | Caixa "Pesquisa InPrivate com o Microsoft Bing" | **Página Oficial do Google limpa com logo oficial** |
| **Barra de Endereços (Normal e InPrivate)** | Bing Search ou sugestões MSN | **Google Search nativo com autocompletar** |
| **Barra Lateral / Copilot** | Botão invasivo do Copilot e sugestões na barra | **Completamente removido da interface** |
| **Hover em Imagens** | Ícone de Busca Visual do Bing | **Desativado** |
| **Avisos do Navegador** | Banners pedindo para voltar ao Bing | **100% bloqueados** |
| **Processos em Segundo Plano** | Processos zumbis consumindo RAM | **Limpos e otimizados** |
| **Pesquisa do Windows** | Bing poluindo a busca do Menu Iniciar | **Desativado (somente busca local rápida)** |

---

## 🔬 Por que Funciona? (O Segredo do Fake MDM)

A Microsoft desenvolveu o Edge para **bloquear a diretiva `NewTabPageLocation`** e extensões self-hosted em computadores pessoais (`Windows Home` ou `Pro` fora de um domínio corporativo Active Directory / Intune).

O **FYXxGoogle** contorna essa barreira de forma limpa:
1. Simula um nó local de gerenciamento de dispositivos (**Fake MDM Provider**) em `HKLM\SOFTWARE\Microsoft\Enrollments`.
2. O motor Chromium do Edge passa a reconhecer o computador como elegível para diretivas corporativas.
3. A diretiva `NewTabPageLocation` é destravada para abrir `https://www.google.com` nas guias normais.
4. O micromódulo **`FYXxGoogle InPrivate`** cuida das janelas privadas (`Ctrl + Shift + N`) e redireciona qualquer pesquisa remanescente do Bing para o Google.

---

## 📁 Estrutura do Repositório

```text
FYXxGoogle/
├── FYXxGoogle.bat                    # Executável portátil principal em lote
├── run.ps1                           # Script em nuvem para o comando rápido de 1 linha
├── extension/
│   ├── fyxxgoogle_inprivate.crx      # Micromódulo empacotado (2.8 KB) para guias InPrivate
│   ├── update.xml                    # Manifesto local de atualização
│   └── src/                          # Código-fonte 100% aberto e auditável da extensão
│       ├── manifest.json
│       ├── background.js
│       ├── rules.json
│       └── icon128.png
├── scripts/
│   ├── configure.ps1                 # Script para PowerShell local
│   ├── Remover_Bing_Definir_Google.bat # Script interativo
│   └── Restaurar_Padrao_Edge.bat     # Restaura os padrões de fábrica do Edge
├── LICENSE                           # Licença MIT
└── README.md                         # Documentação Oficial
```

---

## 🔄 Como Desfazer e Restaurar

Se por qualquer motivo você desejar voltar às configurações originais de fábrica do Edge com o Bing:

1. Baixe ou execute o script **`Restaurar_Padrao_Edge.bat`**.
2. Ou cole no Prompt de Comando (CMD) como Administrador:

```cmd
taskkill /F /IM msedge.exe & reg delete "HKLM\SOFTWARE\Policies\Microsoft\Edge" /f & reg delete "HKCU\Software\Policies\Microsoft\Edge" /f & reg delete "HKLM\SOFTWARE\Microsoft\Enrollments\FFFFFFFF-FFFF-FFFF-FFFF-FFFFFFFFFFFF" /f & reg delete "HKLM\SOFTWARE\Microsoft\Provisioning\OMADM\Accounts\FFFFFFFF-FFFF-FFFF-FFFF-FFFFFFFFFFFF" /f & rmdir /S /Q "C:\ProgramData\FYXxGoogle"
```

---

## ⭐ Apoie o Projeto

Se o **FYXxGoogle** resolveu o seu problema, deixe uma **Star ⭐** no repositório para ajudar outros usuários a encontrarem essa solução!
