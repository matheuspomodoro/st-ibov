#!/bin/bash
# ============================================================
# ST-IBOV — Script de setup do repositório GitHub
# Execute este arquivo no Terminal uma única vez
# ============================================================
#
# ANTES DE RODAR:
# 1. Crie um repositório PÚBLICO chamado "st-ibov" no GitHub
#    → https://github.com/new (nome: st-ibov, Public, sem README)
# 2. Substitua matheuspomodoro abaixo pelo seu usuário real
# 3. Rode no Terminal: bash setup_github.sh
#
# ============================================================

GITHUB_USER="matheuspomodoro"
REPO_NAME="st-ibov"
REPO_DIR="$(dirname "$0")"

echo "============================================"
echo "  ST-IBOV — Setup GitHub"
echo "============================================"
echo ""

# Validar usuário
if [ "$GITHUB_USER" = "matheuspomodoro" ]; then
  echo "❌ Edite o script e substitua matheuspomodoro pelo seu usuário GitHub."
  exit 1
fi

# Entrar no diretório do repositório
cd "$REPO_DIR"
echo "📁 Diretório: $REPO_DIR"

# Substituir placeholder nos arquivos de routines
echo ""
echo "🔄 Atualizando URLs nos prompts das routines..."
for file in routines/*.md; do
  sed -i '' "s/\[SEU-USUARIO\]/$GITHUB_USER/g" "$file"
  echo "   ✅ $file"
done

# Git init e primeiro commit
echo ""
echo "🔧 Inicializando repositório git..."
git init
git add .
git commit -m "feat: setup inicial do sistema ST-IBOV

- 7 skills: briefing-pre-mercado, checagem-midday, revisao-pos-fechamento,
  pos-mortem-semanal, leitura-agenda-semana, revisao-mensal, analise-oportunidade
- 6 prompts de Cloud Routines com fetch via raw URL
- Skills usam Google Drive MCP para leitura e Composio para escrita/Telegram"

# Adicionar remote e fazer push
echo ""
echo "🚀 Enviando para GitHub..."
git branch -M main
git remote add origin "https://github.com/$GITHUB_USER/$REPO_NAME.git"
git push -u origin main

echo ""
echo "============================================"
echo "  ✅ Repositório criado com sucesso!"
echo "============================================"
echo ""
echo "URL do repositório:"
echo "  https://github.com/$GITHUB_USER/$REPO_NAME"
echo ""
echo "Raw URL base para as routines:"
echo "  https://raw.githubusercontent.com/$GITHUB_USER/$REPO_NAME/main/skills/"
echo ""
echo "PRÓXIMO PASSO — Atualizar as Cloud Routines no claude.ai:"
echo "  Para cada routine, substitua o prompt atual pelo conteúdo"
echo "  do arquivo correspondente em routines/[nome].md"
echo ""
echo "Para atualizar uma skill no futuro:"
echo "  git add skills/[skill]/SKILL.md"
echo "  git commit -m 'fix: descrição da mudança'"
echo "  git push"
echo "  (a próxima execução já usa a versão nova)"
