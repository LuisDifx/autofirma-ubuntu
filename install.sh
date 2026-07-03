#!/usr/bin/env bash
set -e

echo "=============================================="
echo " AutoFirma en Ubuntu 22.04"
echo " Certificado Digital (FNMT / .p12 / .pfx)"
echo " Bono Cultural Joven 2026"
echo "=============================================="

if [ "$EUID" -eq 0 ]; then
  echo "❌ No ejecutes este script como root"
  echo "👉 Ejecuta: ./install.sh"
  exit 1
fi

echo "🔐 Solicitando permisos de administrador..."
sudo -v

echo "📦 Actualizando sistema..."
sudo apt update

echo "☕ Instalando dependencias necesarias..."
sudo apt install -y \
  default-jre \
  libnss3-tools \
  unzip \
  wget \
  curl

echo "🦊 Eliminando Firefox snap (si existe)..."
if snap list firefox &>/dev/null; then
  sudo snap remove firefox
fi

echo "🦊 Instalando Firefox desde APT..."
sudo add-apt-repository -y ppa:mozillateam/ppa
sudo apt update
sudo apt install -y firefox

echo "✍️ Descargando AutoFirma..."
TMPDIR=$(mktemp -d)
cd "$TMPDIR"

wget -q --show-progress \
https://estaticos.redsara.es/comunes/autofirma/currentversion/AutoFirma_Linux_Debian.zip

echo "📂 Descomprimiendo AutoFirma..."
unzip AutoFirma_Linux_Debian.zip

echo "⚙️ Instalando AutoFirma..."
sudo apt install -y ./autofirma_*.deb

echo "📜 Importando certificado raíz de AutoFirma en Firefox..."

CERT="/usr/share/AutoFirma/AutoFirma_ROOT.cer"
PROFILE_DIR="$HOME/.mozilla/firefox"

if [ -d "$PROFILE_DIR" ]; then
  for profile in "$PROFILE_DIR"/*.default*; do
    certutil -A \
      -n "AutoFirma ROOT" \
      -t "C,," \
      -i "$CERT" \
      -d sql:"$profile" || true
  done
fi

echo ""
echo "✅ Instalación completada correctamente"
echo ""
echo "📌 Último paso manual (una sola vez):"
echo "Firefox → Ajustes → Privacidad y seguridad → Certificados"
echo "Importa tu certificado digital (.p12 / .pfx)"
echo ""
echo "🟢 Sistema listo para el Bono Cultural Joven 2026"