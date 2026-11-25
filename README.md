# Veredas — interface Trinity (visual do KDE 3)

[![Código: GPL-2.0+](https://img.shields.io/badge/c%C3%B3digo-GPL--2.0%2B-blue.svg)](LICENSE)
[![Arte: CC BY-SA 4.0](https://img.shields.io/badge/arte-CC%20BY--SA%204.0-lightgrey.svg)](LICENSE-ARTWORK)

> **English:** Debian packages that give the [Trinity Desktop Environment](https://www.trinitydesktop.org/)
> (the maintained fork of KDE 3.5) the look and defaults of **Veredas Linux**: color scheme,
> K menu artwork, login splash, TDM login theme, Plymouth boot theme, wallpaper and system-wide
> settings, plus a metapackage with a small, curated TDE desktop. Built for Ubuntu 24.04 (noble).

Pacotes `.deb` que dão ao **Trinity Desktop Environment (TDE)**, o fork mantido do KDE 3.5,
a cara do **Veredas**. São usados pelo gerador da ISO do Veredas quando `DESKTOP="trinity"`,
mas também podem ser instalados em qualquer Ubuntu 24.04 com o TDE.

## Pacotes

| Pacote | O que tem |
|---|---|
| `veredas-tde-artwork` | Esquema de cores **Veredas**, faixa lateral e logo do menu K, splash de login, tema da tela de login (TDM), papel de parede, tema de boot (Plymouth) |
| `veredas-tde-settings` | Padrões para todos os usuários: estilo e bordas **Plastik**, cores e fontes, painel único embaixo com o menu K clássico, papel de parede, splash, tela de login; pula o assistente de 1º login do TDE |
| `veredas-desktop-trinity` | Meta-pacote: TDE + TDM + rede/bluetooth/energia/som + Konqueror, Konsole, Kate, Ark, KCalc, KSnapshot, KPDF, Gwenview + **Synaptic** e **Flatpak** + os dois pacotes acima |

## Instalar

Num Ubuntu 24.04 com o [repositório do Trinity](https://wiki.trinitydesktop.org/DEB_Archive_Mirrors)
configurado:

```bash
bash build-debs.sh                 # gera out/*.deb
sudo apt install ./out/*.deb
```

Para só aplicar o visual num TDE já instalado, basta `veredas-tde-artwork` e `veredas-tde-settings`.

## Gerar os pacotes (Linux ou WSL2)

```bash
git clone https://github.com/robsonpedroso/veredas-tde.git
cd veredas-tde
bash build-debs.sh            # → out/*.deb   (ou: bash build-debs.sh /outra/pasta)
```

- Dependências de build: `dpkg-dev debhelper librsvg2-bin fakeroot` (o script instala sozinho
  se rodar como root).
- O build acontece em `/var/tmp/veredas-interface-build` (mude com `STAGE=...`), porque no WSL o
  NTFS de `/mnt/<drive>` não guarda permissões. Os finais de linha CRLF são removidos na cópia.
- Se o `lintian` estiver instalado, ele roda no final.

O gerador da ISO chama o `build-debs.sh` sozinho; não é preciso rodar à mão para gerar a ISO:

```bash
sudo DESKTOP=trinity bash build.sh     # no repositório do gerador da ISO
```

## Como funciona

- O TDE fica em `/opt/trinity`. Nada do Veredas é instalado lá.
- Tudo do Veredas fica em **`/usr/share/veredas/tde-profile`**, registrado como *prefixo* do
  TDE em `/etc/tderc` (`[Directories] prefixes=…`, o mecanismo *kiosk* do KDE 3).
  O TDE junta os arquivos desse prefixo com os dele:
  - `share/config/*rc` → configuração padrão de todos os usuários;
  - `share/apps/…` → temas (splash, cores, imagens do menu K);
  - `share/wallpapers/` → papel de parede no seletor do TDE.
- O usuário pode mudar tudo no Centro de Controle: o que ele muda vai para `~/.trinity`, que
  tem prioridade sobre o perfil.
- `apt remove veredas-tde-settings` tira o prefixo do `/etc/tderc` e devolve o tema padrão do
  TDM: o TDE volta ao visual original.
- O tema do TDM fica em `/usr/share/veredas/tdm/Veredas`. O postinst ajusta o
  `/etc/trinity/tdm/tdmrc` com `veredas-ini-set` (tema, NumLock, sem a tela de Ctrl+Alt+Del).
  Como esse arquivo é do pacote `tdm-trinity`, uma atualização dele pode perguntar qual versão
  manter: mantenha a instalada.
- `/usr/lib/veredas/veredas-ini-set ARQUIVO SEÇÃO CHAVE VALOR` é usado também pela ISO
  (login automático da sessão live).

## Estrutura

```
build-debs.sh                     gera os três .deb
packages/
  veredas-tde-artwork/
    src/                          SVGs, papel de parede, esquema de cores, splash
    src/tdm/                      tema da tela de login
    src/plymouth/                 tema de boot
    render.sh                     SVG → PNG no build
    debian/
  veredas-tde-settings/
    profile/share/config/         *rc padrão do TDE
    bin/veredas-ini-set           edita arquivos .ini (tdmrc, tderc)
    debian/
  veredas-desktop-trinity/
    debian/control                lista de programas do meta-pacote
```

## Personalizar

| Quero… | Edite |
|---|---|
| Cores | `packages/veredas-tde-artwork/src/Veredas.kcsrc` **e** `packages/veredas-tde-settings/profile/share/config/kdeglobals` (o TDE aplica as cores do `kdeglobals`; o `.kcsrc` é o que aparece no seletor) |
| Painel / menu K | `.../config/kickerrc` |
| Bordas das janelas, áreas de trabalho | `.../config/twinrc`, `twinplastikrc` |
| Fontes, estilo, ícones, idioma | `.../config/kdeglobals` |
| Papel de parede | `packages/veredas-tde-artwork/src/veredas.png` |
| Logo | `packages/veredas-tde-artwork/src/logo.svg` (o mesmo do gerador da ISO) |
| Splash de login | `src/splash_*.svg`, `src/ksplash-Theme.rc` |
| Tela de login | `src/tdm/veredas.xml` (formato de tema do KDM/GDM) |
| Boot | `src/plymouth/veredas.script` |
| Programas do meta-pacote | `packages/veredas-desktop-trinity/debian/control` |

As imagens PNG são geradas dos SVGs na hora do build (`packages/veredas-tde-artwork/render.sh`).

## Contribuir

1. Faça a mudança e teste com `bash build-debs.sh` (e, se possível, numa VM com TDE).
2. Suba a versão em `debian/changelog` do pacote alterado (`dch -i`), senão a atualização não
   chega a quem já instalou.
3. Abra um *pull request* explicando o que mudou (de preferência com um print).

Issues e sugestões são bem-vindas.

## Pendências

- Testar a ISO em VM (BIOS e UEFI): boot, login automático, painel, rede, instalação.
- Publicar os pacotes no repositório APT do Veredas.

## Licença

- **Scripts, configuração e empacotamento:** [GNU GPL versão 2 ou posterior](LICENSE) — a mesma
  família de licenças do TDE/KDE 3.
- **Arte** (SVGs, PNGs, esquema de cores, temas de splash, TDM e Plymouth):
  [Creative Commons Atribuição-CompartilhaIgual 4.0](LICENSE-ARTWORK).
- O papel de parede `veredas.png` foi gerado com um modelo de imagem por IA (OpenAI) e
  mantém os metadados de procedência C2PA.

Detalhes por arquivo em `packages/*/debian/copyright`.

Trinity Desktop Environment é um projeto independente; o Veredas apenas o empacota com outro visual.
