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
**Elimine o Bing por completo e transforme o Microsoft Edge em uma experiência 100% Google nativa — sem instalar nenhuma extensão.**

---

[![GitHub Release](https://img.shields.io/github/v/release/ogerrva/FYXxGoogle?style=for-the-badge&color=7928CA&logo=github)](https://github.com/ogerrva/FYXxGoogle/releases/latest)
[![Status: 100% Functional](https://img.shields.io/badge/Status-100%25%20Functional-00c853?style=for-the-badge)](https://github.com/ogerrva/FYXxGoogle)
[![Platform: Windows](https://img.shields.io/badge/Platform-Windows%2010%20%7C%2011-0078D6?style=for-the-badge&logo=windows)](https://microsoft.com)
[![Engine: Pure Google](https://img.shields.io/badge/Engine-Google%20Search-4285F4?style=for-the-badge&logo=google)](https://google.com)
[![License: MIT](https://img.shields.io/badge/License-MIT-orange.svg?style=for-the-badge)](LICENSE)

<br>

<p align="center">
  <b>Chega de MSN, anúncios de busca, feed de notícias e Bing na sua Nova Guia!</b><br>
  O <b>FYXxGoogle</b> aplica diretivas locais avançadas no Windows para fixar a logo e a página oficial do Google na Nova Guia e na barra de endereços — sem instalar extensões.
</p>

[⚡ Executar em 1 Linha](#-execucao-rapida-em-1-linha-sem-baixar-nada) • [📥 Download Direto (.BAT / .ZIP)](#-download-direto-executável) • [🎯 O que muda](#-o-que-o-fyxxgoogle-faz) • [🔬 Como funciona](#-por-que-funciona-o-segredo-do-fake-mdm) • [🔄 Como Restaurar](#-como-desfazer-e-restaurar)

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
| 📦 **`FYXxGoogle-v1.0.1.zip`** | Pacote completo com todos os scripts (`.bat` e `.ps1`), restaurador e documentação. | [**Baixar .ZIP**](https://github.com/ogerrva/FYXxGoogle/releases/latest/download/FYXxGoogle-v1.0.1.zip) |
| 🔄 **`Restaurar_Padrao_Edge.bat`** | Script de reversão para restaurar os padrões de fábrica do Edge a qualquer momento. | [**Baixar Restaurador**](https://github.com/ogerrva/FYXxGoogle/releases/latest/download/Restaurar_Padrao_Edge.bat) |

👉 Ou veja todos os arquivos na página oficial de **[Releases](https://github.com/ogerrva/FYXxGoogle/releases/latest)**.

---

## 🎯 O que o FYXxGoogle Faz

| Área do Navegador | Padrão da Microsoft | Com o FYXxGoogle |
| :--- | :--- | :--- |
| **Nova Guia (`Ctrl + T`)** | Feed MSN / Notícias / Logo Microsoft | **Página Oficial do Google limpa com logo oficial** |
| **Barra de Endereços (Normal e InPrivate)** | Bing Search ou sugestões MSN | **Google Search nativo com autocompletar** |
| **Barra Lateral / Copilot** | Botão invasivo do Copilot e sugestões na barra | **Completamente removido da interface** |
| **Hover em Imagens** | Ícone de Busca Visual do Bing | **Desativado** |
| **Avisos do Navegador** | Banners pedindo para voltar ao Bing | **100% bloqueados** |
| **Processos em Segundo Plano** | Processos zumbis consumindo RAM | **Limpos e otimizados** |
| **Pesquisa do Windows** | Bing poluindo a busca do Menu Iniciar | **Desativado (somente busca local rápida)** |

> **ℹ️ Nota sobre o modo InPrivate (`Ctrl + Shift + N`):**
> A busca pela **barra de endereços (topo)** no modo InPrivate já usa o **Google**. Porém, a caixa central da tela interna *"Navegação InPrivate"* é travada pela própria Microsoft no código do navegador e não pode ser trocada apenas por políticas de Registro do Windows.

---

## 🔬 Por que Funciona? (O Segredo do Fake MDM)

A Microsoft desenvolveu o Edge para **bloquear a diretiva `NewTabPageLocation`** em computadores pessoais (`Windows Home` ou `Pro` fora de um domínio corporativo Active Directory / Intune).

O **FYXxGoogle** contorna essa barreira de forma limpa:
1. Simula um nó local de gerenciamento de dispositivos (**Fake MDM Provider**) em `HKLM\SOFTWARE\Microsoft\Enrollments`.
2. O motor Chromium do Edge passa a reconhecer o computador como elegível para gerenciamento corporativo.
3. A diretiva `NewTabPageLocation` é destravada, apontando a Nova Guia para `https://www.google.com`.
4. Tudo roda nativamente via Registro do Windows, **sem instalar nenhuma extensão**!

---

## 📁 Estrutura do Repositório

```text
FYXxGoogle/
├── FYXxGoogle.bat                    # Executável portátil principal em lote
├── run.ps1                           # Script em nuvem para o comando rápido de 1 linha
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
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Edge" /f && reg delete "HKCU\Software\Policies\Microsoft\Edge" /f && reg delete "HKLM\SOFTWARE\Microsoft\Enrollments\FFFFFFFF-FFFF-FFFF-FFFF-FFFFFFFFFFFF" /f && reg delete "HKLM\SOFTWARE\Microsoft\Provisioning\OMADM\Accounts\FFFFFFFF-FFFF-FFFF-FFFF-FFFFFFFFFFFF" /f && taskkill /F /IM msedge.exe
```

---

## ⭐ Apoie o Projeto

Se o **FYXxGoogle** resolveu o seu problema, deixe uma **Star ⭐** no repositório para ajudar outros usuários a encontrarem essa solução!
