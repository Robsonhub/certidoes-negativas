#!/bin/bash
# Execute este script na VM Ubuntu após a instalação
# Comando: bash setup-nginx.sh

set -e

echo "=== Instalando Nginx ==="
apt update && apt install -y nginx

echo "=== Criando diretório do site ==="
mkdir -p /var/www/certidoes

echo "=== Configurando virtual host ==="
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

echo "=== Testando configuração do Nginx ==="
nginx -t

echo "=== Iniciando e habilitando Nginx ==="
systemctl enable nginx
systemctl restart nginx

echo ""
echo "✓ Nginx configurado com sucesso!"
echo "✓ Agora envie os arquivos do site para: /var/www/certidoes/"
echo "  Use o script enviar-para-vm.bat no Windows."
