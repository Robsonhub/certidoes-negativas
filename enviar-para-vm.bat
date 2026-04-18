@echo off
:: ================================================
:: Script para enviar os arquivos do site para a VM
:: Edite as variaveis abaixo antes de executar
:: ================================================

set USUARIO=seu_usuario
set IP_VM=192.168.1.50
set DESTINO=/var/www/certidoes/

echo Enviando arquivos para a VM %IP_VM%...
echo.

scp "%~dp0index.html" "%~dp0style.css" "%~dp0script.js" %USUARIO%@%IP_VM%:%DESTINO%

if %errorlevel% == 0 (
    echo.
    echo Arquivos enviados com sucesso!
    echo Acesse o site em: http://%IP_VM%
) else (
    echo.
    echo Erro ao enviar. Verifique o IP e o usuario.
)

pause
