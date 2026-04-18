#!/bin/bash
# ============================================================
# Atualiza o site Certidões Negativas a partir do GitHub
# Execute na VM: sudo atualizar-certidoes
# ============================================================

set -e

DIR_CLONE="/tmp/certidoes-negativas"
DIR_SITE="/var/www/certidoes"

echo "============================================"
echo "  Atualizando Site Certidões Negativas"
echo "============================================"
echo ""

if [ ! -d "$DIR_CLONE/.git" ]; then
  echo "[!] Repositório não encontrado. Clonando..."
  git clone https://github.com/Robsonhub/certidoes-negativas.git "$DIR_CLONE"
else
  echo "[1/3] Baixando atualizações do GitHub..."
  git -C "$DIR_CLONE" pull origin master
fi

echo "[2/3] Copiando arquivos para o site..."
cp "$DIR_CLONE/index.html" "$DIR_CLONE/style.css" "$DIR_CLONE/script.js" "$DIR_SITE/"
chown -R www-data:www-data "$DIR_SITE"

echo "[3/3] Recarregando Nginx..."
systemctl reload nginx

echo ""
echo "============================================"
echo "  Site atualizado com sucesso!"
echo "  Acesse: http://$(hostname -I | awk '{print $1}'):2026"
echo "============================================"
