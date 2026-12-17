#!/usr/bin/env bash
# MikiDraw no Linux: instala as dependências, compila e instala só para o seu usuário.
#
# Uso:   ./compilar-linux.sh            # compila e instala em ~/.local
#        ./compilar-linux.sh --so-compilar   # só compila (binário em tracedraw-main/target/release)
#
# Funciona em X11 e Wayland. Precisa de Rust (https://rustup.rs) e das
# bibliotecas de sistema abaixo; o script instala as que faltam se você
# tiver apt, dnf ou pacman.
set -euo pipefail

AQUI="$(cd "$(dirname "$0")" && pwd)"
FONTE="$AQUI/tracedraw-main"
SO_COMPILAR=0
[ "${1:-}" = "--so-compilar" ] && SO_COMPILAR=1

instalar_dependencias() {
  if command -v apt-get >/dev/null; then
    sudo apt-get update
    sudo apt-get install -y build-essential pkg-config curl \
      libxkbcommon-dev libwayland-dev libgl1-mesa-dev libx11-dev libxcursor-dev \
      libxrandr-dev libxi-dev libxcb1-dev libgtk-3-dev libssl-dev
  elif command -v dnf >/dev/null; then
    sudo dnf install -y gcc gcc-c++ make pkgconf-pkg-config curl \
      libxkbcommon-devel wayland-devel mesa-libGL-devel libX11-devel libXcursor-devel \
      libXrandr-devel libXi-devel libxcb-devel gtk3-devel openssl-devel
  elif command -v pacman >/dev/null; then
    sudo pacman -S --needed --noconfirm base-devel pkgconf curl \
      libxkbcommon wayland mesa libx11 libxcursor libxrandr libxi libxcb gtk3 openssl
  else
    echo "Gerenciador de pacotes não reconhecido: instale à mão libxkbcommon, wayland, mesa (GL), X11, GTK3 e pkg-config." >&2
  fi
}

if ! command -v cc >/dev/null || ! pkg-config --exists xkbcommon 2>/dev/null; then
  echo ">> Instalando dependências do sistema..."
  instalar_dependencias
fi

if ! command -v cargo >/dev/null; then
  echo "Rust não encontrado. Instale com:  curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh" >&2
  exit 1
fi

echo ">> Compilando (a primeira vez demora bastante)..."
cd "$FONTE"
cargo build --release -p tracedraw -p tracedraw-cli

[ "$SO_COMPILAR" = 1 ] && { echo "Pronto: $FONTE/target/release/tracedraw"; exit 0; }

echo ">> Instalando em ~/.local ..."
BIN="$HOME/.local/bin"
APPS="$HOME/.local/share/applications"
ICONES="$HOME/.local/share/icons/hicolor"
MIME="$HOME/.local/share/mime/packages"
mkdir -p "$BIN" "$APPS" "$MIME" "$ICONES/256x256/apps" "$ICONES/64x64/apps" "$ICONES/512x512/apps"

install -m755 target/release/tracedraw "$BIN/tracedraw"
install -m755 target/release/tracedraw-cli "$BIN/tracedraw-cli"
install -m644 packaging/linux/tracedraw.desktop "$APPS/tracedraw.desktop"
install -m644 packaging/linux/tracedraw-mime.xml "$MIME/tracedraw.xml"
install -m644 assets/icon/tracedraw-256.png "$ICONES/256x256/apps/tracedraw.png"
install -m644 assets/icon/tracedraw-64.png "$ICONES/64x64/apps/tracedraw.png"
install -m644 assets/icon/tracedraw-512.png "$ICONES/512x512/apps/tracedraw.png"

command -v update-mime-database >/dev/null && update-mime-database "$HOME/.local/share/mime" || true
command -v update-desktop-database >/dev/null && update-desktop-database "$APPS" || true
command -v gtk-update-icon-cache >/dev/null && gtk-update-icon-cache -q "$ICONES" || true

case ":$PATH:" in
  *":$BIN:"*) ;;
  *) echo "Aviso: $BIN não está no PATH. Adicione ao seu ~/.bashrc:  export PATH=\"\$HOME/.local/bin:\$PATH\"" ;;
esac
echo "MikiDraw instalado. Abra pelo menu de aplicativos ou rode:  tracedraw"
