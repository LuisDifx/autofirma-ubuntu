# AutoFirma en Ubuntu 22.04

Instalador automático de AutoFirma y Firefox compatible para usar
**certificado digital (FNMT u otros .p12/.pfx)** en Ubuntu 22.04.

Pensado para trámites como el **Bono Cultural Joven 2026**.

---

## ✅ Qué instala

- AutoFirma (versión oficial)
- Java (requisito de AutoFirma)
- Firefox APT (compatible, no snap)
- Certificado raíz de AutoFirma

❌ No instala DNIe ni lector de tarjetas

---

## 🚀 Instalación rápida

### Opción 1: clonar el repositorio

```bash
git clone https://github.com/LuisDifx/autofirma-ubuntu.git
cd autofirma-ubuntu
chmod +x install.sh
./install.sh