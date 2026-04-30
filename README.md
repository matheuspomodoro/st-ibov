# ST-IBOV — Sistema de Swing Trade Ibovespa

Repositório central de skills do sistema ST-IBOV. As Cloud Routines do claude.ai buscam as skills diretamente aqui via raw URL — atualizar uma skill é só fazer `git push`.

## Estrutura

```
st-ibov/
├── skills/                          # Skills do sistema — fonte da verdade
│   ├── briefing-pre-mercado/        # Briefing diário 06h45
│   ├── checagem-midday/             # Monitoramento 12h10
│   ├── revisao-pos-fechamento/      # Encerramento 18h45
│   ├── pos-mortem-semanal/          # Pós-mortem sexta 19h
│   ├── leitura-agenda-semana/       # Agenda domingo 18h
│   ├── revisao-mensal/              # Revisão última sexta 20h
│   └── analise-oportunidade/        # Análise on-demand de ticker
└── routines/                        # Prompts para Cloud Routines (claude.ai)
    ├── briefing-pre-mercado.md
    ├── checagem-midday.md
    ├── revisao-pos-fechamento.md
    ├── pos-mortem-semanal.md
    ├── leitura-agenda-semana.md
    └── revisao-mensal.md
```

## Como as Cloud Routines funcionam

Cada routine no claude.ai tem um prompt mínimo:

```
Você é o sistema de análise ST-IBOV.

Busque e leia a skill via web_fetch:
https://raw.githubusercontent.com/[SEU-USUARIO]/st-ibov/main/skills/[SKILL]/SKILL.md

Execute TODAS as instruções contidas no arquivo buscado, seguindo os passos na ordem exata definida.

Recursos fixos:
- Planilha ST-IBOV file ID: 1Mf-ZbqoxR0HS5GNhSKT2_1KrKRmmn_CO8n4k5I6QbZ4
- Telegram chat_id: 174497467
```

Isso significa que **o repositório é a fonte da verdade**. Para atualizar uma skill:
```bash
# Editar o arquivo SKILL.md desejado
git add skills/[skill-name]/SKILL.md
git commit -m "feat: [descrição da mudança]"
git push
```
A próxima execução da routine já usa a versão atualizada. Zero intervenção manual no claude.ai.

## Recursos do sistema

| Recurso | Valor |
|---|---|
| Planilha ST-IBOV (Google Sheets) | ID: `1Mf-ZbqoxR0HS5GNhSKT2_1KrKRmmn_CO8n4k5I6QbZ4` |
| Telegram operador | chat_id: `174497467` |
| Bot Telegram | @sherlock_finance_bot |

## Schedule das Cloud Routines

| Routine | Cron | Horário BRT |
|---|---|---|
| Briefing Pré-Mercado | `45 6 * * 1-5` | Seg-Sex 06h45 |
| Checagem Mid-Day | `10 12 * * 1-5` | Seg-Sex 12h10 |
| Revisão Pós-Fechamento | `45 18 * * 1-5` | Seg-Sex 18h45 |
| Pós-Mortem Semanal | `0 19 * * 5` | Sexta 19h00 |
| Leitura Agenda Semana | `0 18 * * 0` | Domingo 18h00 |
| Revisão Mensal | `0 20 25-31 * 5` | Última sexta 20h00 |

## Connectors necessários no claude.ai

- **Google Drive** — leitura da planilha ST-IBOV
- **Composio** — write na planilha (Watchlist, Disciplina) + envio Telegram
