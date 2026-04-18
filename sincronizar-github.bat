@echo off
cd /d "%~dp0"
git add -A
git diff --cached --quiet && (echo Nenhuma alteracao para enviar. & pause & exit /b 0)
set /p MSG="Mensagem do commit (Enter para usar data/hora): "
if "%MSG%"=="" set MSG=Atualizacao %DATE% %TIME%
git commit -m "%MSG%"
git push origin main
echo.
echo Repositorio atualizado com sucesso!
pause
