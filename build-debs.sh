#!/usr/bin/env bash
# =============================================================
#  build-debs.sh — gera os pacotes .deb da edição Trinity do Veredas
#  Uso:  bash build-debs.sh [pasta-de-saída]      (padrão: ./out)
#  Rodar em Linux/WSL2. Chamado também pelo build.sh do rkdxOSUbuntu
#  quando DESKTOP="trinity".
# =============================================================
set -Eeuo pipefail

ROOT="$(cd "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")" && pwd)"
OUT="$(mkdir -p "${1:-$ROOT/out}" && cd "${1:-$ROOT/out}" && pwd)"
# Compila fora do NTFS (/mnt/d não guarda permissões/dono, e o dpkg-deb reclama)
STAGE="${STAGE:-/var/tmp/veredas-interface-build}"
PACKAGES=(veredas-tde-artwork veredas-tde-settings veredas-desktop-trinity)

log() { printf '\n\033[1;32m==> %s\033[0m\n' "$*"; }
die() { printf '\033[1;31m[erro] %s\033[0m\n' "$*" >&2; exit 1; }

# --- dependências de build ---
need=(dpkg-dev debhelper librsvg2-bin fakeroot)
missing=()
for p in "${need[@]}"; do dpkg -s "$p" &>/dev/null || missing+=("$p"); done
if [ ${#missing[@]} -gt 0 ]; then
  if [ "$(id -u)" -eq 0 ]; then
    log "Instalando dependências de build: ${missing[*]}"
    apt-get update
    DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends "${missing[@]}"
  else
    die "faltam pacotes: ${missing[*]}  →  sudo apt install ${missing[*]}"
  fi
fi

# --- cópia limpa para $STAGE, sem CRLF (arquivos editados no Windows) ---
log "Preparando $STAGE"
rm -rf "$STAGE"
install -d "$STAGE"
cp -r "$ROOT/packages/." "$STAGE/"
find "$STAGE" -type f ! -name '*.png' -print0 | xargs -0 sed -i 's/\r$//'
# no NTFS tudo aparece como executável; o debhelper trataria debian/install como script
find "$STAGE" -type d -exec chmod 0755 {} +
find "$STAGE" -type f -exec chmod 0644 {} +
find "$STAGE" -type f \( -path '*/debian/rules' -o -path '*/debian/post*' -o -path '*/debian/pre*' \
     -o -name '*.sh' -o -path '*/bin/*' \) -exec chmod 0755 {} +

# --- build ---
for p in "${PACKAGES[@]}"; do
  log "Compilando $p"
  ( cd "$STAGE/$p" && dpkg-buildpackage -us -uc -b )
done

rm -f "$OUT"/veredas-*.deb
cp "$STAGE"/*.deb "$OUT/"
if command -v lintian >/dev/null; then
  log "lintian"
  lintian --suppress-tags initial-upload-closes-no-bugs \
    "$STAGE"/*.changes || true
fi
log "Pacotes em $OUT:"
ls -1 "$OUT"/*.deb
