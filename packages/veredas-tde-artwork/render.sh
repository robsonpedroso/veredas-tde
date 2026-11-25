#!/bin/sh
# Gera as imagens (PNG) do pacote a partir dos SVGs de src/. Chamado pelo debian/rules.
set -eu
S=src
B=build
P="$B/profile/share"                    # vira /usr/share/veredas/tde-profile/share

rm -rf "$B"
mkdir -p "$P/apps/ksplash/Themes/Veredas" "$P/apps/tdedisplay/color-schemes" \
         "$P/apps/kicker/pics" "$P/wallpapers" \
         "$B/tdm/Veredas" "$B/plymouth/veredas" "$B/pixmaps"

r() { rsvg-convert -w "$1" -h "$2" "$3" -o "$4"; }

# --- logo ---
r 48  48  "$S/logo.svg" "$B/pixmaps/veredas-kmenu.png"     # botão do menu K
r 256 256 "$S/logo.svg" "$B/pixmaps/veredas.png"

# --- menu K: faixa lateral ---
r 24 340 "$S/kside.svg"      "$P/apps/kicker/pics/kside.png"
r 24 4   "$S/kside_tile.svg" "$P/apps/kicker/pics/kside_tile.png"

# --- splash de login do TDE ---
T="$P/apps/ksplash/Themes/Veredas"
cp "$S/ksplash-Theme.rc" "$T/Theme.rc"
r 400 248 "$S/splash_top.svg"    "$T/splash_top.png"
r 400 16  "$S/splash_bottom.svg" "$T/splash_bottom.png"
sed -e 's/@BG@/#0b6b80/' -e 's/@FG@/#ffffff/' -e 's/@ACC@/#ffd25a/' "$S/splash_bar.svg" > "$B/bar-on.svg"
sed -e 's/@BG@/#0b6b80/' -e 's/@FG@/#3f8c99/' -e 's/@ACC@/#3f8c99/' "$S/splash_bar.svg" > "$B/bar-off.svg"
r 400 60 "$B/bar-on.svg"  "$T/splash_active_bar.png"
r 400 60 "$B/bar-off.svg" "$T/splash_inactive_bar.png"
r 277 172 "$S/splash_top.svg" "$T/Preview.png"

# --- esquema de cores ---
cp "$S/Veredas.kcsrc" "$P/apps/tdedisplay/color-schemes/Veredas.kcsrc"

# --- papel de parede (aparece no seletor do TDE) ---
cp "$S/veredas.png" "$P/wallpapers/veredas.png"
cat > "$P/wallpapers/veredas.png.desktop" <<EOF
[Wallpaper]
File=veredas.png
Name=Veredas
ImageType=pixmap
Author=Robson Pedroso
EOF

# --- tela de login (TDM) ---
D="$B/tdm/Veredas"
cp "$S/tdm/veredas.xml" "$S/tdm/GdmGreeterTheme.desktop" "$D/"
cp "$S/veredas.png" "$D/background.png"
r 96 96 "$S/logo.svg"        "$D/logo.png"
r 20 20 "$S/tdm/session.svg" "$D/session.png"
r 20 20 "$S/tdm/system.svg"  "$D/system.png"
rsvg-convert -w 400 "$S/splash_top.svg" -o "$D/screenshot.png"

# --- boot (Plymouth) ---
Y="$B/plymouth/veredas"
cp "$S/plymouth/veredas.plymouth" "$S/plymouth/veredas.script" "$Y/"
r 128 128 "$S/logo.svg"         "$Y/logo.png"
r 244 10  "$S/plymouth/box.svg" "$Y/box.png"
r 240 6   "$S/plymouth/bar.svg" "$Y/bar.png"

rm -f "$B/bar-on.svg" "$B/bar-off.svg"
echo "render.sh: imagens geradas em $B/"
