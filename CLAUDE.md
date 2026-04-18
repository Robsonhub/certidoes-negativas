# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Projeto

Site estático de acesso rápido aos portais de emissão de **Certidões Negativas** (Federal, Estadual MT e Municipal Nova Lacerda/MT). Sem build system, sem dependências — abre direto no navegador.

## Como executar

```bash
# Windows — abre no navegador padrão
start "" "index.html"

# Ou duplo clique no atalho:
"Abrir Site.bat"
```

## Arquitetura

Três arquivos apenas:

| Arquivo | Responsabilidade |
|---------|-----------------|
| `index.html` | Estrutura dos cards e botões por esfera (Federal, Estadual, Municipal) |
| `style.css` | Visual: cards com `--card-color` CSS var por classe (`.federal`, `.estadual`, `.municipal`) |
| `script.js` | `abrirUrl(url)` — abre em nova aba; `avisoMunicipal()` — alerta com contato da prefeitura |

## URLs dos portais oficiais

- **Federal:** `https://servicos.receitafederal.gov.br/servico/certidoes/`
- **Federal Gov.br:** `https://www.gov.br/receitafederal/pt-br/servicos/certidoes/emitir-certidao`
- **Estadual SEFAZ-MT:** `https://www.sefaz.mt.gov.br/cnd/certidao/servlet/ServletRotdAberto?origem=60`
- **Estadual PGE-MT:** `https://www.pge.mt.gov.br/emitir-certidão-negativa-de-débitos`
- **Municipal:** Nova Lacerda/MT não possui portal online — botão exibe alerta com telefone `(65) 3359-1122`

## Adicionar nova esfera ou município

1. Copiar um bloco `<div class="card ...">` no `index.html`
2. Criar nova classe CSS em `style.css` com `--card-color` desejado
3. Apontar `onclick` para `abrirUrl('URL_OFICIAL')` ou `avisoMunicipal()` se não houver portal online

## Repositório GitHub

Repositório: `https://github.com/Robsonhub/certidoes-negativas`

### Sincronização automática

Após cada alteração no projeto, execute o atalho **`sincronizar-github.bat`** para enviar as mudanças ao GitHub automaticamente.

O script:
1. Detecta arquivos alterados (`git add -A`)
2. Solicita uma mensagem de commit (ou usa data/hora)
3. Faz `git push` para o repositório remoto

### Primeiro uso (configuração inicial)

```bash
# Instalar GitHub CLI: https://cli.github.com
# Autenticar:
gh auth login

# Criar repositório (já executado — apenas referência):
"C:\Program Files\GitHub CLI\gh.exe" repo create certidoes-negativas --public --source=. --push
```

### Quando o Claude Code fizer alterações

Após qualquer alteração feita pelo Claude Code nos arquivos do projeto, executar:
```bash
sincronizar-github.bat
```
Ou via terminal:
```bash
git add -A && git commit -m "descrição" && git push origin main
```
