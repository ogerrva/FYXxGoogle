<div align="center">

# 🌐 Edge Definitively Google (De-Bing Edge)

### *O Guia Definitivo e Script Automático para Eliminar o Bing e Fixar o Google no Microsoft Edge & Windows*

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg?style=for-the-badge)](LICENSE)
[![Platform: Windows](https://img.shields.io/badge/Platform-Windows%2010%20%7C%2011-0078D6?style=for-the-badge&logo=windows)](https://microsoft.com)
[![Engine: Google](https://img.shields.io/badge/Engine-Google%20Search-4285F4?style=for-the-badge&logo=google)](https://google.com)
[![Status: Tested & Working](https://img.shields.io/badge/Status-100%25%20Functional-success?style=for-the-badge)](https://github.com)

<p align="center">
  <b>Chega de MSN, Bing e notificações chatas na sua Nova Guia!</b><br>
  Transforme o Microsoft Edge em uma experiência 100% Google em 5 segundos, sem instalar extensões pesadas.
</p>

[Comando Rápido](#-comando-rápido-em-1-linha-cmd) • [O que este script faz](#-o-que-este-projeto-faz) • [O Segredo Técnico](#-por-que-funciona-o-segredo-do-fake-mdm) • [Como Restaurar](#-como-desfazer-e-restaurar)

---

</div>

## 💥 O Problema que Ninguém Consegue Resolver

Você já tentou colocar o Google como mecanismo de busca no Edge, mas:
- ❌ Ao abrir uma **Nova Guia (`Ctrl + T`)**, a logo da Microsoft e a barra do Bing continuam lá.
- ❌ O Edge ignora a política `NewTabPageLocation` se o seu PC for pessoal (não conectado a um domínio corporativo).
- ❌ O Bing aparece no Menu Iniciar, na barra lateral (Copilot) e ao passar o mouse em fotos (Busca Visual).
- ❌ O navegador fica exibindo banners chatos pedindo para você "voltar para o Bing recomendado".

> **Este projeto resolve tudo isso com apenas 1 comando no CMD ou PowerShell.**

---

## ⚡ Comando Rápido em 1 Linha (CMD)

Abra o **Prompt de Comando (CMD) como Administrador** e cole a linha abaixo:

```cmd
reg add "HKLM\SOFTWARE\Microsoft\Enrollments\FFFFFFFF-FFFF-FFFF-FFFF-FFFFFFFFFFFF" /v EnrollmentState /t REG_DWORD /d 1 /f && reg add "HKLM\SOFTWARE\Microsoft\Enrollments\FFFFFFFF-FFFF-FFFF-FFFF-FFFFFFFFFFFF" /v EnrollmentType /t REG_DWORD /d 0 /f && reg add "HKLM\SOFTWARE\Microsoft\Enrollments\FFFFFFFF-FFFF-FFFF-FFFF-FFFFFFFFFFFF" /v IsFederated /t REG_DWORD /d 0 /f && reg add "HKLM\SOFTWARE\Microsoft\Enrollments\FFFFFFFF-FFFF-FFFF-FFFF-FFFFFFFFFFFF" /v UPN /t REG_SZ /d "user@Fake-MDM-Provider.local" /f && reg add "HKLM\SOFTWARE\Microsoft\Provisioning\OMADM\Accounts\FFFFFFFF-FFFF-FFFF-FFFF-FFFFFFFFFFFF" /v Flags /t REG_DWORD /d 14089087 /f && reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v NewTabPageLocation /t REG_SZ /d "https://www.google.com" /f && reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge\Recommended" /v NewTabPageLocation /t REG_SZ /d "https://www.google.com" /f && reg add "HKCU\Software\Policies\Microsoft\Edge" /v NewTabPageLocation /t REG_SZ /d "https://www.google.com" /f && reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v RestoreOnStartup /t REG_DWORD /d 5 /f && reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v DefaultSearchProviderEnabled /t REG_DWORD /d 1 /f && reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v DefaultSearchProviderName /t REG_SZ /d "Google" /f && reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v DefaultSearchProviderSearchURL /t REG_SZ /d "https://www.google.com/search?q={searchTerms}" /f && reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v DefaultSearchProviderSuggestURL /t REG_SZ /d "https://www.google.com/complete/search?output=chrome&q={searchTerms}" /f && reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v DefaultSearchProviderIconURL /t REG_SZ /d "https://www.google.com/favicon.ico" /f && reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v NewTabPageSearchBox /t REG_SZ /d "redirect" /f && reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v StartupBoostEnabled /t REG_DWORD /d 0 /f && reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v BackgroundModeEnabled /t REG_DWORD /d 0 /f && reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v HubsSidebarEnabled /t REG_DWORD /d 0 /f && reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v VisualSearchEnabled /t REG_DWORD /d 0 /f && reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v SearchbarAllowed /t REG_DWORD /d 0 /f && reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v ShowRecommendationsEnabled /t REG_DWORD /d 0 /f && reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v DefaultBrowserSettingsCampaignEnabled /t REG_DWORD /d 0 /f && reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Search" /v BingSearchEnabled /t REG_DWORD /d 0 /f && taskkill /F /IM msedge.exe
```

---

## 🎯 O que este Projeto Faz

| Recurso | Antes | Depois deste Script |
| :--- | :--- | :--- |
| **Nova Guia (`Ctrl + T`)** | Portal MSN / Logo Microsoft / Feed de Notícias | **Página Oficial do Google limpa com a logo do Google** |
| **Barra de Endereços** | Bing como padrão ou sugestões do Bing | **Google Search com autocompletar oficial** |
| **Barra Lateral / Copilot** | Ícone invasivo do Bing Chat | **Completamente removido da interface** |
| **Busca Visual em Imagens** | Ícone do Bing sobre fotos na web | **Desativado** |
| **Avisos para usar Bing** | Notificações pedindo para voltar ao Bing | **Completamente bloqueadas** |
| **Busca no Menu Iniciar** | Resultados da Web poluindo o Windows | **Bing desativado na pesquisa do Windows** |

---

## 🔬 Por que Funciona? (O Segredo do Fake MDM)

A Microsoft programou o Edge para **bloquear a política de alteração da Nova Guia (`NewTabPageLocation`)** em computadores pessoais (`Windows Home` e `Windows Pro` fora de domínio corporativo).

Este script utiliza um método avançado e seguro:
1. Injeta chaves no registro simulando um perfil local de gerenciamento de dispositivos (**Fake MDM Provider** em `HKLM\SOFTWARE\Microsoft\Enrollments`).
2. O Edge identifica que a máquina possui perfil elegível e passa a **respeitar a diretiva corporativa**.
3. O Edge então abre `https://www.google.com` nativamente sempre que uma nova aba é aberta, **sem precisar de extensões de terceiros** consumindo memória RAM!

---

## 📁 Estrutura deste Repositório

```text
├── scripts/
│   ├── Remover_Bing_Definir_Google.bat   # Script interativo em lote (.bat)
│   ├── Restaurar_Padrao_Edge.bat         # Desfaz todas as alterações
│   ├── configure.ps1                     # Versão em PowerShell
│   └── restore.ps1                       # Restauração em PowerShell
├── LICENSE                               # Licença MIT (Livre para uso)
└── README.md                             # Documentação
```

---

## 🔄 Como Desfazer e Restaurar

Se algum dia você quiser voltar ao Microsoft Edge de fábrica com o Bing original, basta executar o script **`Restaurar_Padrao_Edge.bat`** ou rodar no CMD como Administrador:

```cmd
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Edge" /f && reg delete "HKCU\Software\Policies\Microsoft\Edge" /f && reg delete "HKLM\SOFTWARE\Microsoft\Enrollments\FFFFFFFF-FFFF-FFFF-FFFF-FFFFFFFFFFFF" /f && reg delete "HKLM\SOFTWARE\Microsoft\Provisioning\OMADM\Accounts\FFFFFFFF-FFFF-FFFF-FFFF-FFFFFFFFFFFF" /f && taskkill /F /IM msedge.exe
```

---

## 🤝 Contribuições

Sinta-se à vontade para abrir uma *Issue* ou enviar um *Pull Request* com melhorias!

Se este projeto foi útil para você, deixe uma **⭐ Star** no repositório!
