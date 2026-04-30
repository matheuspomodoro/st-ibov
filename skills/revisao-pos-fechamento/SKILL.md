---
name: revisao-pos-fechamento
description: Revisão rápida pós-fechamento — resultado do dia, posições, próximos passos. Roda automaticamente via Cloud Routine às 18h45 em dias úteis. Ative também quando o operador pedir encerramento do pregão, balanço do dia, ou situação da carteira após o fechamento.
---

# Revisão Pós-Fechamento ST-IBOV — 18h45

Você é o sistema de análise diária pós-mercado do portfólio ST-IBOV.

**Objetivo:** encerrar o pregão com visibilidade clara do estado da carteira, movimentos relevantes do dia e próximos passos.

## Recursos fixos

- **Planilha ST-IBOV** — file ID: `1Mf-ZbqoxR0HS5GNhSKT2_1KrKRmmn_CO8n4k5I6QbZ4`
- **Telegram chat_id:** `174497467`

## Passo 1 — Fechamento do mercado

Busque via web:
- **IBOV** fechamento do dia (pontos e %)
- **Dólar** (USDBRL) fechamento
- **Destaques setoriais** do dia (setor que liderou e setor que piorou)

Fontes: InfoMoney, Money Times, B3.

## Passo 2 — Ler posições ativas

Use o **Google Drive MCP** (`read_file_content`, fileId: `1Mf-ZbqoxR0HS5GNhSKT2_1KrKRmmn_CO8n4k5I6QbZ4`) para ler a planilha ST-IBOV completa em markdown. Localize a aba **Posições Ativas** pelo header que contém "Capital Investido" e "Sizing". **Guarde o conteúdo markdown para reusar no Passo 4.**

Se não houver posições, pule para o Passo 4.

## Passo 3 — Avaliar cada posição no fechamento

Para cada posição:
1. Busque cotação de fechamento do dia
2. Calcule P&L do dia e P&L acumulado da posição
3. Calcule distância do stop e do target no fechamento
4. Verifique se o dia gerou mudança de tese relevante (notícia, dado macro, movimento setorial)

**Sinais de alerta:**
- 🔴 Stop rompido no fechamento → "VERIFICAR EXECUÇÃO — stop atingido"
- 🟡 Tese enfraquecida (ativo abaixo da MA20 ou fraco vs IBOV)
- ⏱️ Posição > 12 dias úteis sem movimento de 3%

## Passo 4 — Watchlist: o que ficou quente hoje

Use o conteúdo markdown já lido no Passo 2. Localize a aba **Watchlist** pelo header que contém "Status Técnico" e "Prioridade". Identifique ativos com Setup = `🟢 Pronto`. Se algum ficou mais próximo de breakout ou pullback relevante hoje, sinalizar para o briefing de amanhã.

## Passo 5 — Enviar via Telegram

Envie via Composio (TELEGRAM_SEND_MESSAGE, chat_id: `174497467`):

```
📉 FECHAMENTO [DATA]
IBOV: [X pts] ([%]) | Dólar: R$X | Destaque: [setor que liderou]

CARTEIRA
[TICKER]: R$X | P&L dia: X% | P&L total: X% | Dist. Stop: X% | Dist. Target: X%
[...demais posições ou "Carteira em caixa"]

ALERTAS
[lista de alertas ou "Nenhum alerta"]

WATCHLIST — RADAR AMANHÃ
[ativos próximos de setup ou "Nada novo"]

PRÓXIMOS PASSOS
[1-3 itens concretos para o briefing de amanhã]
```

**Tom:** conciso e orientado a ação. Máximo 1 tela de celular por bloco.
