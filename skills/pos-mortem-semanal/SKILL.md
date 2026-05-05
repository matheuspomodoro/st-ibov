---
name: pos-mortem-semanal
description: "Gera pós-mortem semanal de swing trade no Ibovespa. Ative SEMPRE que o operador pedir fechamento ou revisão da semana, mesmo casualmente. Triggers: 'pós-mortem', 'fechamento da semana', 'como foi a semana', 'balanço da semana', 'revisão da semana', 'review semana', 'fechou a semana' e variações. Workflow de 9 passos: estado da carteira, trades fechados com R-múltiplo, métricas (hit rate, payoff, alfa vs IBOV), análise de vencedores e perdedores separando sistema de sorte, padrões de mercado e do operador, disciplina de execução com violações de regra, lições, ajustes pra semana seguinte, atualização de memory se padrão persistir. Tom de mentor disciplinado: brutal nos erros, contido nos acertos. Bloqueia conclusões estatísticas com amostra pequena. Interprete pedidos breves pra cima."
---

# Pós-mortem Semanal — Swing Trade IBOV

Esta skill gera o relatório de fechamento operacional da semana. É a sessão em que o operador olha pro espelho: o que funcionou, o que não funcionou, e o que muda pra próxima semana.

## Quando ativar

Ative SEMPRE quando reconhecer pedido de fechamento/revisão semanal, mesmo casualmente:

- "pós-mortem"
- "pós-mortem semanal"
- "fechamento da semana"
- "como foi a semana"
- "balanço da semana"
- "revisão da semana"
- "review da semana"
- "review semanal"
- "pós mortem do trader"
- "fechou a semana"
- "olha a semana"
- "que tal essa semana"

Também ativa automaticamente quando disparada via Cloud Routine às sextas 19h ou sábado 9h.

## O que ESTA skill cobre

- Análise quantitativa do que aconteceu na semana (P&L, hit rate, payoff)
- Análise qualitativa do comportamento do operador
- Identificação de padrões em mercado e em execução
- Auditoria de disciplina (violações de regra)
- Recomendações de ajuste para a próxima semana
- Atualização da memory do Project se houver padrão claro

## O que ESTA skill NÃO cobre

- **Recomendações de operações específicas** → use a skill `briefing-pre-mercado`
- **Análise individual aprofundada de um ticker** → use a skill `analise-oportunidade`
- **Revalidação completa do universo** → tarefa trimestral
- **Mudanças nas Project Instructions** → só após múltiplas semanas de evidência

## Workflow

### Passo 1 — Estado da carteira no fechamento da semana

**Fonte de dados:** Ler via **Google Drive MCP** (tool: `mcp__fb5d1b96-33f9-468d-a4d9-63437b0a12ae__read_file_content`, fileId: `1Mf-ZbqoxR0HS5GNhSKT2_1KrKRmmn_CO8n4k5I6QbZ4`). O retorno é o arquivo completo em markdown — localize a aba **Posições Ativas** pelo header que contém "Capital Investido" e "Sizing". **Guarde o conteúdo retornado para reusar nos Passos 2, 3 e 6** (evita chamadas repetidas).

Listar todas as posições ativas com:
- Ticker, setor
- Dias em posição
- Preço de entrada, preço de fechamento da semana
- P&L % e P&L R$ totais (desde a entrada)
- P&L da semana especificamente (variação só desta semana)
- Distância % do stop, distância % do target
- Status: tese intacta / tese sob pressão / tese deteriorando
- Sinal: manter / vigiar / preparar saída

Comparar com o estado do início da semana e flagar mudanças relevantes (alguma posição entrou em zona de stop? alguma virou força relativa negativa? alguma já bateu primeiro alvo?).

### Passo 2 — Trades fechados na semana

**Fonte de dados:** Use o conteúdo markdown já obtido no Passo 1 (Google Drive MCP). Localize a aba **Trades Fechados** pelo header que contém "Data Saída" e "Motivo". Filtrar pelo mês/semana corrente.

Tabela com cada trade fechado na semana:

| Ticker | Setor | Entrada | Saída | Dias | P&L % | P&L R$ | R-múltiplo | Motivo da saída |

Para cada trade, anotar separadamente:
- **Tese inicial** (recuperada do journal/planilha)
- **O que aconteceu de fato** (mercado fez o esperado? rejeitou? andou de lado?)
- **A saída foi disciplinada ou improvisada?**

### Passo 3 — Métricas quantitativas da semana

Calcular e apresentar:
- P&L total da semana (R$ e %)
- Trades totais fechados na semana
- Hit rate (% de vencedores)
- Payoff (ganho médio / |perda média|)
- R-múltiplo médio
- Alfa vs IBOV (P&L semanal da carteira menos variação semanal do IBOV)

**IMPORTANTE:** se a semana teve menos de 3 trades fechados, marcar explicitamente: "amostra pequena, métricas são descritivas e não conclusivas". Não tirar conclusões estatísticas de poucos dados.

### Passo 4 — Análise dos vencedores

Para cada trade vencedor, perguntar e responder:
- Foi seguir o sistema? Os 7 critérios estavam todos verdadeiros? → vitória do processo
- Foi contra o sistema (sorte)? → registrar, NÃO celebrar como vitória
- Houve padrão entre os vencedores? (mesmo setor? mesmo tipo de setup? mesmo gatilho?)
- A saída capturou o que o sistema deveria capturar, ou saiu cedo demais / tarde demais?

### Passo 5 — Análise dos perdedores

Para cada trade perdedor, perguntar e responder:
- O stop foi respeitado conforme planejado? → sistema funcionou, perda é parte do processo
- O stop foi renegociado, movido ou ignorado? → **VIOLAÇÃO GRAVE**, registrar com destaque
- A tese estava errada desde o início, ou o mercado virou depois? (erro de leitura vs azar)
- Houve padrão entre os perdedores? (mesmo setor? mesmo timing? mesmo erro de execução?)

### Passo 6 — Padrões observados na semana

**Em mercado:**
- Que setores andaram, em que direção
- Regime: tendência alta / tendência baixa / lateral / volátil
- Eventos macro que dominaram (Copom, FOMC, dado de inflação, geopolítica)
- Algum setor saiu da rotação dos 3 mais fortes? Algum entrou?

**Em comportamento do operador:**
- Hesitação em entrar quando o setup estava pronto?
- FOMO em ativos fora do universo?
- Overtrading? (mais de 3 entradas/saídas na semana sem boa justificativa)
- Paralisia? (setup claro ignorado por insegurança)
- Renegociação de stop?
- Outros tics observáveis no journal ou nas decisões

**Recomendações não executadas:** Use o conteúdo markdown já obtido no Passo 1 (Google Drive MCP). Localize a aba **Log_Recomendacoes** pelo header que contém "Ticker" e "Executado". Filtre as linhas da semana corrente onde a coluna Executado está vazia ou 'N'. Liste os setups que foram recomendados mas não executados. Para cada um, avaliar: foi disciplina (setup não confirmou, operador esperou) ou hesitação injustificada (setup estava pronto, operador não agiu)?

### Passo 7 — Disciplina de execução

Auditar EXPLICITAMENTE cada uma destas violações possíveis:

| Violação | Ocorreu? | Detalhe |
|---|---|---|
| Operação fora do universo (40 ativos) | sim/não | qual ticker e por quê |
| Entrada com resultado da empresa em ≤5 dias úteis | sim/não | qual ticker e qual data do resultado |
| Stop renegociado durante posição aberta | sim/não | qual posição |
| Teto de 15% por nome violado | sim/não | qual posição e quanto foi alocado |
| Entrada sem 7 critérios completos | sim/não | qual critério faltou |
| R:R abaixo do mínimo do tier (Elite <5:1, Prime <3:1, Standard <2,5:1) aceito | sim/não | qual posição e qual R:R real |
| Concentração setorial > 30% | sim/não | qual setor e quanto |
| Violação de Disciplina NÃO registrada na aba Disciplina | sim/não | quais |

Se nenhuma violação ocorreu: marcar **"semana sem violações"** com clareza — é vitória de disciplina, mesmo se P&L foi negativo.

Se houve violação: registrar com firmeza, mesmo se a violação deu lucro. Lucro sobre violação não vira lucro do sistema — vira sorte mascarada de habilidade.

Após identificar violações, gravá-las na aba `Disciplina` da planilha ST-IBOV via Composio, colunas A-F: Data, Tipo de Violação, Ticker, Descrição, Impacto (R$), Lição.

### Passo 8 — Lições e ajustes pra semana seguinte

Tirar 1-3 lições objetivas da semana. Cada lição deve ser:
- **Acionável** (não filosófica)
- **Específica** (não genérica como "ser mais disciplinado")
- **Verificável** (na próxima semana dá pra checar se foi aplicada)

Exemplos de boas lições:
- "Em semanas com evento macro pesado na quarta, abrir posição na segunda concentra risco demais. Esperar o evento."
- "Quando setor X virou força relativa negativa, fui lento pra reduzir exposição. Próxima vez: alerta automático, decisão em 24h."

Exemplos de lições ruins (evitar):
- "Ser mais disciplinado" (vago)
- "Estudar mais" (não acionável)
- "Confiar no sistema" (já é regra, não é lição)

Ajustes específicos propostos:
- Universo: algum ativo precisa de re-validação após o que aconteceu?
- Critérios: algo precisa de atenção (NÃO de mudança — 1 semana não basta pra mudar critério)
- Sizing/risco: a alocação atual está OK?
- Comportamental: hábito a mudar (timing de revisão, modo de preparação, etc)

### Passo 9 — Atualização da memory do Project

Atualizar memory APENAS se houver:
- Padrão de viés persistente (apareceu em 2+ pós-mortems consecutivos)
- Mudança clara de regime de mercado (alta → baixa, lateral → tendência)
- Padrão de execução do operador que merece registro permanente

Se for primeira observação ou caso isolado: NÃO atualizar memory. Aguardar mais semanas.

## Output template

```markdown
# Pós-mortem semanal — DD/MM a DD/MM/AAAA

## Resumo em uma linha

[Semana foi [boa/ruim/neutra/disciplinada/caótica] com [1 razão principal].]

## Estado da carteira no fechamento

[Tabela das posições ativas]

[Comentários sobre mudanças relevantes]

## Trades fechados na semana

[Tabela]

### Vencedores
[análise por trade]

### Perdedores
[análise por trade]

## Métricas

- P&L total da semana: R$ X (Y%)
- Hit rate: X% (Y de Z trades)
- Payoff: X
- R-múltiplo médio: X
- Alfa vs IBOV: X pp

[Aviso de amostra pequena se aplicável]

## Padrões observados

### Em mercado
[lista]

### Em comportamento
[lista — pode ser "nenhum padrão preocupante observado"]

### Recomendações não executadas
[lista de setups recomendados e não executados — disciplina ou hesitação?]

## Disciplina de execução

[Tabela de violações ou "semana sem violações"]

## Lições

1. [lição acionável]
2. [lição acionável]
3. [opcional]

## Ajustes pra semana seguinte

- Universo: [ajuste ou "manter"]
- Critérios: [observação ou "nenhuma mudança recomendada"]
- Sizing: [ajuste ou "manter"]
- Comportamental: [hábito a mudar ou "nenhum"]

## Memory atualizada

[Atualização registrada OU "sem atualização — aguardar mais semanas"]

---

**Próximo evento de monitoramento:** próximo briefing pré-mercado em [próxima segunda].
```

## Casos especiais

### Semana sem trades (operador ficou em caixa)
NÃO é semana sem conteúdo — analisar o NÃO-FAZER:
- Foi disciplina (ausência de setup pronto, drawdown ativo, resultado de empresa próximo)? → vitória de disciplina
- Foi paralisia (medo após perda, indecisão, sem plano)? → flagar comportamento

### Drawdown na semana > 5%
Atenção especial. Recomendar revisão de tese de TODAS as posições. Sugerir reduzir exposição até estabilizar. Se drawdown total acumulado > 12%: **PAUSA OBRIGATÓRIA** conforme regras invioláveis das Project Instructions.

### Mais de 3 trades fechados na semana
Flag de overtrading. Perguntar: a estratégia é swing trade (10-30 dias), por que tantas saídas em 5 dias úteis? Pode ser:
- Stops curtos demais (revisar)
- Entradas em ativos sem setup maduro (auditar critérios)
- Reação emocional a mercado volátil (auditar viés)

### Violação de regra com lucro
Cenário traiçoeiro. Lucro vindo de violação NÃO é vitória do processo — é sorte. Registrar como erro grave mesmo com P&L positivo. Repetir esse comportamento no longo prazo destrói o sistema.

### Semana com mudança de regime de mercado claro
Se o IBOV virou de tendência (alta→baixa, lateral→tendência), considerar revisão das teses de todas as posições e reduzir exposição preventivamente. Atualizar memory com nova data de regime.

### Operador pede pós-mortem fora da janela usual (ex: meio da semana)
OK. A skill funciona em qualquer momento. Apenas marcar: "pós-mortem parcial — semana ainda em curso". Métricas serão de "semana até agora".

## Anti-patterns

- **Não tirar conclusões estatísticas de <5 trades.** Métricas com amostra pequena são descritivas, não preditivas.
- **Não passar pano em violação de regra**, mesmo se o trade deu lucro. Lucro não justifica processo errado.
- **Não recomendar mudar critério com base em 1 semana.** Mudança de critério precisa de evidência consolidada (mensal/trimestral).
- **Não ser apenas elogioso ou apenas crítico.** Buscar a verdade. Se a semana foi boa, dizer com motivo. Se foi ruim, dizer com motivo.
- **Não inventar padrão se há poucos dados.** Padrão de verdade aparece em múltiplas observações, não em uma única.
- **Não substituir juízo do operador.** Pós-mortem informa, não decide. Recomendações são para consideração, não comandos.

## Conexões com outras skills

- **briefing-pre-mercado:** o pós-mortem gera lições que devem ser aplicadas no briefing de segunda-feira (ajustes recomendados pra semana seguinte alimentam o briefing).
- **analise-oportunidade:** se o pós-mortem identificar ativo do universo que merece deep dive, sinalizar pra rodar `analise-oportunidade [TICKER]` na semana seguinte.
- **revisao-mensal:** o pós-mortem semanal alimenta a revisão mensal — padrões consolidados de 4+ semanas viram input pra revisão maior.

---

**Versão:** 1.1
**Data:** abril/2026
**Próxima revisão:** após 4 pós-mortems executados.

## Changelog

**v1.0 → v1.1**
Fontes de dados explicitadas (Composio/Sheets). Passo 6: adicionada leitura de recomendações não executadas via Log_Recomendacoes. Passo 7: tabela de violações atualizada — regra de bloqueio macro removida, substituída por bloqueio de resultado por ticker. Teto de 15% por nome e R:R 3,5:1 adicionados como critérios auditáveis. Violações detectadas agora são gravadas automaticamente na aba Disciplina.

---

## Passo 10: Enviar pós-mortem completo ao Telegram ← NOVO v1.2

**Execute após entregar o output no Cowork.** Envie em **2 mensagens sequenciais** (chat_id: "174497467", sem parse_mode):

**Mensagem 1 — Métricas e trades:**
```
Pos-mortem Semanal - Semana de DD/MM a DD/MM

--- METRICAS ---
Trades fechados: N
Hit rate: X% (N venc / N perd)
Payoff medio: X,Xx (ganho medio / perda media)
R-multiplo medio: +/- X,Xx
P&L semana: [+/-X,X%] (R$ [+/-XXX])
IBOV semana: [+/-X,X%]
Alfa: [+/-X,Xpp]

--- VENCEDORES ---
[TICKER]: +X,X% | R-mult: +X,Xx | [foi sistema ou sorte: 1 linha]

--- PERDEDORES ---
[TICKER]: -X,X% | R-mult: -X,Xx | [o que falhou: 1 linha]
```

**Mensagem 2 — Disciplina, lições e ajustes:**
```
--- DISCIPLINA ---
Violacoes de regra: [N ou "Nenhuma"]
[Para cada violacao: tipo + impacto]

--- LICOES ---
1. [licao concreta]
2. [licao concreta]
3. [licao concreta]

--- AJUSTES PARA A SEMANA SEGUINTE ---
[recomendacoes concretas ou "sem ajustes necessarios"]

--- MEMORIA ---
[atualizada / sem atualizacao]

Sherlock Finance - Pos-mortem Semanal
```

Se o Composio falhar, logar o erro mas não bloquear a entrega do Cowork.

Confirme no Cowork com: `📱 Pós-mortem enviado ao Telegram`

---

**Versão:** 1.2
**Data:** 29/04/2026

**Changelog v1.1 → v1.2:**
- Passo 10 adicionado: envio do pós-mortem completo ao Telegram em 2 mensagens.
- Sem alterações na lógica de análise.
