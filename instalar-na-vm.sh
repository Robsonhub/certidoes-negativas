#!/bin/bash
# ============================================================
# Script de instalação completa do site Certidões Negativas
# Execute na VM Ubuntu como root: sudo bash instalar-na-vm.sh
# ============================================================

set -e

REPO="https://github.com/Robsonhub/certidoes-negativas.git"
DIR_SITE="/var/www/certidoes"
DIR_CLONE="/tmp/certidoes-negativas"

echo "============================================"
echo "  Instalação: Site Certidões Negativas"
echo "============================================"
echo ""

echo "[1/5] Atualizando pacotes..."
apt update -q

echo "[2/5] Instalando Git e Nginx..."
apt install -y git nginx

echo "[3/5] Clonando repositório do GitHub..."
rm -rf "$DIR_CLONE"
git clone "$REPO" "$DIR_CLONE"

echo "[4/5] Copiando arquivos do site..."
mkdir -p "$DIR_SITE"
cp "$DIR_CLONE/index.html" "$DIR_CLONE/style.css" "$DIR_CLONE/script.js" "$DIR_SITE/"
chown -R www-data:www-data "$DIR_SITE"
chmod -R 755 "$DIR_SITE"

echo "[5/5] Configurando Nginx..."
cat > /etc/nginx/sites-available/certidoes <<'EOF'
server {
    listen 80;
    server_name _;

    root /var/www/certidoes;
    index index.html;

    location / {
        try_files $uri $uri/ =404;
    }
}
EOF

ln -sf /etc/nginx/sites-available/certidoes /etc/nginx/sites-enabled/certidoes
rm -f /etc/nginx/sites-enabled/default

nginx -t
systemctl enable nginx
systemctl restart nginx

# Detecta o IP da VM
IP=$(hostname -I | awk '{print $1}')

echo ""
echo "============================================"
echo "  Instalação concluída com sucesso!"
echo "============================================"
echo ""
echo "  Acesse o site em: http://$IP"
echo ""
