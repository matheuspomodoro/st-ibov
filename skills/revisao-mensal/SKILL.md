---
name: revisao-mensal
description: "Gera relatório de revisão mensal de swing trade no Ibovespa. Ative SEMPRE que o operador pedir fechamento ou revisão do mês, mesmo casualmente. Triggers: 'revisão mensal', 'fechamento do mês', 'pós-mortem do mês', 'como foi o mês', 'balanço do mês', 'review mensal', 'review do mês', 'mês fechou', 'fim de mês', 'fechou o mês', 'olha o mês' e variações. Executa workflow de 9 passos: resumo executivo, métricas consolidadas (P&L, hit rate, payoff, R-múltiplo, max drawdown, alfa vs IBOV), top 3 acertos e top 3 erros com análise, performance por setor, padrões consolidados de pós-mortems semanais, disciplina de execução com violações de regra, ajustes propostos, atualização da memory com viéses confirmados, e roadmap pro mês seguinte. Tom analítico de gestor de portfólio. Diferencia mês negativo por execução ruim de mês negativo por mercado adverso. Bloqueia ajustes de critério com base em apenas 1 mês. Interprete pedidos breves pra cima e entregue revisão rigorosa."
---

# Revisão Mensal — Swing Trade IBOV

Esta skill gera o relatório de fechamento mensal. É a sessão de "olhar de cima" — onde o operador sai do dia-a-dia e analisa o que o sistema produziu como gestor de portfólio analisando seu próprio livro.

## Quando ativar

Ative SEMPRE quando reconhecer pedido de fechamento/revisão mensal:

- "revisão mensal"
- "fechamento do mês"
- "pós-mortem do mês"
- "como foi o mês"
- "balanço do mês"
- "review mensal"
- "review do mês"
- "mês fechou"
- "fim de mês"
- "fechou o mês"
- "olha o mês"
- "que tal o mês"

Também ativa automaticamente quando disparada via Cloud Routine na última sexta do mês às 20h.

## O que ESTA skill cobre

- Métricas consolidadas do mês (4-5 semanas de operação)
- Análise dos maiores acertos e maiores erros do mês
- Performance setorial e identificação de concentração
- Padrões persistentes que aparecem em múltiplos pós-mortems semanais
- Auditoria de disciplina consolidada
- Recomendações de ajuste no nível do sistema (não só de comportamento semanal)
- Atualização da memory com viéses confirmados após mês completo
- Roadmap pro mês seguinte

## O que ESTA skill NÃO cobre

- **Análise da semana isolada** → use a skill `pos-mortem-semanal`
- **Validação completa do universo** → tarefa trimestral, não mensal
- **Mudanças nas Project Instructions** → só após múltiplos meses de evidência
- **Análise individual de ticker** → use a skill `analise-oportunidade`
- **Apuração de IR** → tarefa anual

## Workflow

### Passo 1 — Resumo executivo do mês

3-4 linhas em forma narrativa, capturando o essencial:
- P&L total do mês (R$ e %)
- Trades totais
- Tom dominante (mês de disciplina firme, mês de busca por setup, mês de mercado adverso, mês de boa execução, etc.)
- 1 lição central

Exemplo: "Abril fechou em +2,4% (R$ 2.400) com 6 trades, hit rate 67%. Mês de disciplina sólida — zero violações de regra, R-múltiplo médio 1,8x, alfa de +0,8pp vs IBOV. Lição central: setor de utilities funcionou como âncora defensiva durante volatilidade da Super Quarta."

### Passo 2 — Métricas mensais consolidadas

Tabela completa:

| Métrica | Valor mês | Vs mês anterior | Vs benchmark |
|---|---|---|---|
| P&L absoluto (R$) | | | |
| P&L % | | | vs IBOV mensal |
| Trades fechados | | | |
| Trades vencedores | | | |
| Trades perdedores | | | |
| Hit rate | | | |
| Payoff | | | |
| R-múltiplo médio | | | |
| Max drawdown intra-mês | | | |
| Dias médios em posição | | | |
| Trades em janela de risco* | | | |
| Posições ativas no fechamento | | | |

*janela de risco = entradas com resultado da empresa em ≤5 dias úteis (deveria ser zero — único bloqueio válido)

### Passo 2b — Recomendações não executadas do mês

Ler via **Google Drive MCP** (tool: `mcp__fb5d1b96-33f9-468d-a4d9-63437b0a12ae__read_file_content`, fileId: `1Mf-ZbqoxR0HS5GNhSKT2_1KrKRmmn_CO8n4k5I6QbZ4`). O retorno é o arquivo completo em markdown — localize a aba **Log_Recomendacoes** pelo header que contém "Ticker" e "Executado". **Guarde o conteúdo retornado para reusar no Passo 6** (evita segunda chamada). Filtrar pelo mês corrente. Quantas recomendações de 'Setup Pronto' foram emitidas? Quantas foram executadas (coluna L = 'S')? Taxa de execução = executadas/emitidas. Se taxa < 50%, investigar: hesitação sistemática? Setups que não confirmaram? Mau timing de entradas?

### Passo 3 — Top 3 acertos e top 3 erros

**Top 3 acertos** (maiores P&L positivos do mês):
Para cada um:
- Ticker, setor, P&L %, P&L R$, R-múltiplo
- Tese inicial: o que o sistema previu
- O que aconteceu de fato
- Foi vitória do processo (todos os 7 critérios estavam intactos)? Ou houve algum elemento de sorte?
- Lição extraível

**Top 3 erros** (maiores P&L negativos do mês):
Para cada um:
- Ticker, setor, P&L %, P&L R$
- Tese inicial: o que o sistema previu
- O que deu errado
- **Categorizar a causa:**
  - Erro de tese (leitura inicial estava errada)
  - Erro de execução (entrada errada, stop mal posicionado, sizing errado)
  - Mudança de cenário (tese estava certa, mercado virou por evento imprevisível)
  - Azar puro (probabilidade negativa que materializou)
- O que aprendeu

A categorização das causas é crítica. Sistema bom tem perdas — perdas não são problema, perdas FORA do processo são.

### Passo 4 — Performance por setor

Tabela:

| Setor | Trades | P&L R$ | Contribuição % | Foi 1 dos 3 setores fortes? |
|---|---|---|---|---|

Análise:
- Onde foram os ganhos? Concentrados em quantos setores?
- Onde foram as perdas?
- A regra de "60-70% nos 3 setores mais fortes" foi cumprida?
- Algum setor que está fora do universo gerou FOMO durante o mês?

### Passo 5 — Padrões consolidados (de pós-mortems semanais)

Agregação dos pós-mortems das ~4 semanas do mês:
- Padrões em mercado que persistiram (regime, setores em rotação)
- Padrões em comportamento que apareceram em múltiplas semanas
- Mudanças de regime detectadas durante o mês

Padrões só viram "padrão de verdade" se aparecem em 2+ semanas. Caso isolado é ruído.

### Passo 6 — Disciplina de execução (consolidada)

Use o conteúdo markdown já obtido no Passo 5 (Google Drive MCP). Localize a aba **Disciplina** pelo header que contém "Tipo de Violação" ou "Violação". Filtrar pelo mês corrente (coluna de data). Consolidar violações por tipo.

| Violação | Ocorrências no mês | Tendência (subindo/estável/descendo) |
|---|---|---|
| Operação fora do universo (40 ativos) | | |
| Entrada com resultado da empresa em ≤5 dias úteis | | |
| Stop renegociado | | |
| Teto de 15% por nome violado | | |
| Entrada sem 7 critérios completos | | |
| R:R abaixo do mínimo do tier (Elite <5:1, Prime <3:1, Standard <2,5:1) aceito | | |
| Concentração setorial > 30% | | |

**Análise:**
- Frequência de violações: aumentou ou diminuiu vs mês anterior?
- Algum tipo de violação dominante? Por quê?
- Disciplina geral: melhorando ou regredindo?

### Passo 7 — Ajustes propostos

**Universo:**
- Algum ativo do universo mostrou deterioração durante o mês? Ainda atende critérios?
- Algum candidato fora do universo apareceu repetidamente como observação interessante?
- Recomendação: manter universo / pequena revisão / aguardar trimestral

**Critérios:**
- Análise: os 7 critérios estão filtrando bem?
- Mudança de critério: bloquear NESTA revisão. 1 mês não é evidência suficiente. Anotar para considerar na próxima revisão trimestral se persistir.

**Sizing e gestão de risco:**
- O risco-alvo é 4% do capital por trade. Ao capital atual de R$5k, o teto de 15% por nome (R$750) é frequentemente o limite efetivo, resultando em risco real de ~0,75–1,5%. Isso é esperado e correto — se normaliza conforme o capital cresce. Avaliar: o drawdown máximo do mês ficou dentro do aceitável? O teto de posições simultâneas (5-7) foi respeitado?

**Comportamental:**
- Hábito a mudar (timing de revisão, cronograma de preparação, modo de execução)
- Intervenção concreta (ex: "criar alarme automático quando posição chega a 80% do stop")

### Passo 8 — Atualização da memory do Project

Atualizar memory APENAS com:
- Viéses confirmados após mês completo (apareceram em 2+ pós-mortems semanais)
- Padrões persistentes de mercado
- Estado atualizado do regime de mercado com data
- Aprendizados estruturais que mudam como o operador deve abordar situações futuras

NÃO atualizar memory com:
- Eventos isolados
- Reações emocionais a perda específica
- Conclusões de amostra pequena

### Passo 9 — Roadmap pro mês seguinte

- **Foco operacional principal** (1-2 prioridades pro mês)
- **Eventos macro previstos** (Copom marcado? FOMC? semana de payroll? balanços relevantes do universo?)
- **Posições ativas que entram no mês:** distância de stop, distância de target, quanto tempo já carrega
- **Expectativa de regime:** continuação do que vimos? mudança? lateralização?
- **Indicadores a monitorar com atenção** (variáveis que podem mudar a tese vigente)

## Output template

```markdown
# Revisão Mensal — [MÊS]/[ANO]

## Resumo executivo

[3-4 linhas narrativas]

## Métricas consolidadas

[Tabela completa]

[1-2 parágrafos de análise das métricas]

## Recomendações não executadas do mês

- Recomendações 'Setup Pronto' emitidas: X
- Executadas: Y
- Taxa de execução: Z%
- [Análise: disciplina ou hesitação sistemática?]

## Top 3 acertos do mês

### 1. [Ticker]
- P&L: ...
- Tese: ...
- O que aconteceu: ...
- Vitória do processo? sim/não — [explicação]
- Lição: ...

### 2. [Ticker]
[mesmo formato]

### 3. [Ticker]
[mesmo formato]

## Top 3 erros do mês

### 1. [Ticker]
- P&L: ...
- Tese: ...
- O que deu errado: ...
- **Causa:** [erro de tese / erro de execução / mudança de cenário / azar]
- Lição: ...

### 2. [Ticker]
[mesmo formato]

### 3. [Ticker]
[mesmo formato]

## Performance por setor

[Tabela]

[Análise de concentração e regra de 60-70% nos 3 setores fortes]

## Padrões consolidados

### Em mercado
[itens que persistiram em múltiplas semanas]

### Em comportamento do operador
[padrões que apareceram em 2+ pós-mortems semanais]

### Mudanças de regime detectadas
[se houver]

## Disciplina de execução — consolidado mensal

[Tabela de violações]

[Análise de tendência]

## Ajustes propostos

### Universo
[manter / revisão pontual / aguardar trimestral]

### Critérios
[bloqueado para mudança até evidência consolidada]

### Sizing e risco
[ajuste ou manter]

### Comportamental
[hábito a mudar com ação concreta]

## Memory do Project — atualizações

[Atualização registrada OU "sem atualização estrutural — aguardar mais meses"]

## Roadmap [MÊS SEGUINTE]

### Foco operacional
[1-2 prioridades]

### Eventos macro previstos
[Copom, FOMC, dados, balanços]

### Posições que entram no mês
[lista]

### Indicadores a monitorar
[variáveis críticas]

---

**Próxima revisão:** última sexta de [próximo mês].
**Próxima validação completa do universo:** [data trimestral].
```

## Casos especiais

### Drawdown > 12% no mês
**PAUSA OBRIGATÓRIA** conforme regra inviolável das Project Instructions. NÃO recomendar novas entradas até revisão profunda. A revisão mensal vira automaticamente revisão de drawdown:
- Causa raiz: mercado adverso ou execução ruim?
- Sistema está quebrado ou contexto é hostil?
- Plano de retomada com gatilhos claros (ex: "retomo entradas só após drawdown recuperar 50% e ter 1 semana sem violações")

### Mês positivo carregado por 1 trade vencedor
Flag importante. Se 80%+ do P&L do mês veio de UM trade, isso é concentração de retorno, não consistência. Registrar com franqueza: "mês positivo, mas a maior parte do retorno veio de PETR4. O resto da carteira ficou em torno do break-even. Sem PETR4 o mês teria sido neutro a negativo."

Isso é importante porque o operador pode generalizar para "o sistema funciona" quando na verdade foi um único acerto. Honestidade impede iludir o processo.

### Mês negativo por mercado adverso vs por execução ruim
Diferenciar com clareza. Mês negativo pode ser:

- **Mercado adverso + execução boa:** P&L negativo mas violações zero, drawdown dentro do esperado, R-múltiplo médio razoável. **Não muda nada.** Sistema está funcionando.
- **Mercado adverso + execução ruim:** P&L negativo + violações + drawdown grande. **Atenção dupla.** O mercado e o operador estão contra. Reduzir exposição preventivamente.
- **Mercado favorável + execução ruim:** P&L abaixo do IBOV (alfa negativo). **Sinal grave.** Sistema deveria estar ganhando e não está. Auditoria comportamental urgente.
- **Mercado favorável + execução boa = mês fácil:** P&L positivo + alfa positivo + zero violações. **Comemorar contidamente.** Próximo mês pode não ser assim.

### Universo precisou de ajuste durante o mês
Se algum ativo do universo deteriorou (resultado pior que esperado, mudança regulatória, downgrade material), a regra das Project Instructions é: **sai automaticamente do universo**. Registrar a saída na revisão mensal e atualizar a planilha + Project Instructions.

### Mês com novo regime de mercado começando
Se durante o mês o IBOV virou de uma estrutura para outra (alta → baixa, lateral → tendência, baixa volatilidade → volatilidade alta), tratar isso como mudança estrutural. Atualizar memory com nova data de regime e considerar se a tese das posições atuais ainda vale.

## Anti-patterns

- **Não tirar conclusões estatísticas de <20 trades no mês.** Hit rate de 50% em 4 trades é sorte. Hit rate de 50% em 30 trades começa a virar sinal.
- **Não ajustar critério com base em 1 mês.** Critério é mudado em revisão trimestral, com evidência consolidada.
- **Não focar SÓ em P&L absoluto.** Mês com P&L positivo e 5 violações é pior que mês com P&L levemente negativo e zero violações. Qualidade de execução > resultado pontual.
- **Não confundir mês ruim por mercado com mês ruim por estratégia.** Diferenciar com rigor — um pede paciência, o outro pede mudança.
- **Não cair em viés do retrovisor.** "Olhando agora, deveria ter saído antes" — claro, com a informação posterior tudo é óbvio. A pergunta correta é: na hora, com a informação que tinha, o sistema mandava sair? Se não mandava, não foi erro de execução.
- **Não usar a revisão mensal pra "passar pano" em algo que ficou pendente do pós-mortem semanal.** Se uma violação foi flagada na semana, ela aparece consolidada na revisão mensal — não some.

## Conexões com outras skills

- **pos-mortem-semanal:** os 4-5 pós-mortems do mês são o input principal da revisão mensal. Padrões que aparecem em 2+ pós-mortems viram padrões consolidados na revisão.
- **briefing-pre-mercado:** os ajustes propostos da revisão mensal alimentam os briefings da primeira semana do mês seguinte.
- **analise-oportunidade:** se a revisão mensal sinalizar ativo do universo que merece atenção redobrada, agendar `analise-oportunidade [TICKER]` no início do mês seguinte.

---

**Versão:** 1.1
**Data:** abril/2026
**Próxima revisão:** após 3 revisões mensais executadas (junho/2026).

## Changelog

**v1.0 → v1.1**
Disciplina de execução: tabela de violações atualizada — bloqueio macro removido, substituído por bloqueio de resultado por ticker. Teto de 15% por nome e R:R 3,5:1 adicionados como critérios. Regra de risco clarificada: 4% alvo, efetivo ~0,75–1,5% ao capital atual de R$5k. Passo 2b adicionado: análise de recomendações não executadas via Log_Recomendacoes. Passo 6: ler aba Disciplina automaticamente via Composio.

---

## Passo Final: Enviar revisão mensal completa ao Telegram ← NOVO v1.2

**Execute após entregar o output no Cowork.** Envie em **3 mensagens sequenciais** (chat_id: "174497467", sem parse_mode):

**Mensagem 1 — Métricas e performance:**
```
Revisao Mensal - [Mes/Ano]

--- METRICAS CONSOLIDADAS ---
Trades fechados: N
Hit rate: X% | Payoff: X,Xx | R-mult medio: X,Xx
P&L mes: [+/-X,X%] (R$ [+/-XXX])
IBOV mes: [+/-X,X%] | Alfa: [+/-X,Xpp]
Drawdown max no mes: -X,X%
Capital atual: R$ XXXXX

--- PERFORMANCE POR SETOR ---
[Setor]: N trades | P&L setorial X%
```

**Mensagem 2 — Acertos, erros e disciplina:**
```
--- TOP ACERTOS ---
[TICKER]: +X,X% | R-mult +X,Xx
[Por que funcionou: sistema ou sorte - 1 linha]

--- TOP ERROS ---
[TICKER]: -X,X% | R-mult -X,Xx
[O que falhou - 1 linha]

--- DISCIPLINA ---
Violacoes no mes: [N ou "Nenhuma"]
[Para cada violacao: tipo + impacto]

Padroes consolidados (2+ semanas): [lista ou "sem padrao recorrente"]
```

**Mensagem 3 — Ajustes e roadmap:**
```
--- AJUSTES PROPOSTOS ---
[mudancas sugeridas ou "sem ajustes — sistema funcionando"]

--- ROADMAP MES SEGUINTE ---
[3-5 focos operacionais concretos]

--- UNIVERSO ---
[alteracoes: entradas/saidas ou "sem alteracoes"]

--- MEMORIA ---
[atualizada com: vies confirmados, novo regime, etc.]

Sherlock Finance - Revisao Mensal
```

Se o Composio falhar, logar o erro mas não bloquear a entrega do Cowork.

Confirme no Cowork com: `📱 Revisão mensal enviada ao Telegram (3 mensagens)`

---

**Versão:** 1.2
**Data:** 29/04/2026

**Changelog v1.1 → v1.2:**
- Passo Final adicionado: envio da revisão completa ao Telegram em 3 mensagens.
- Sem alterações na lógica de análise.
