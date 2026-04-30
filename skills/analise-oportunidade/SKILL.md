---
name: analise-oportunidade
description: "Analisa profundamente um ativo específico para validar setup de entrada em swing trade no Ibovespa. Ative SEMPRE que o operador citar um ticker da B3 com pedido de avaliação, mesmo casualmente. Triggers: \\\"analisa [TICKER]\\\", \\\"tese de [TICKER]\\\", \\\"olha [TICKER]\\\", \\\"como tá [TICKER]\\\", \\\"tem setup em [TICKER]\\\", \\\"vale entrar em [TICKER]\\\", \\\"[TICKER]?\\\", \\\"que tal [TICKER]\\\", \\\"deep dive [TICKER]\\\" e variações. Executa workflow de 8 passos: validação no universo dinâmico (IBOV/IBRX-100 + ADV acima de R$5M), status técnico (MAs, força relativa, volume), status fundamentalista como filtro de entrada (ROIC, dívida, crescimento), setor, riscos específicos, veredicto (setup pronto/aguardando/inválido), e se pronto entrega tese + entrada + stop + target + sizing exato com 4% de risco e R:R mínimo de 2.5 para 1. Busca dados via web, cita fontes, respeita as 7 condições das Project Instructions. Interprete pedidos breves como PETR4 pra cima e entregue análise rigorosa."
---

# Skill: Análise de oportunidade

> Workflow operacional para deep dive em um ativo específico. Cirúrgica, não panorâmica — diferente do briefing pré-mercado, que cobre o cenário inteiro.

## 1. Propósito

Quando um ativo chama atenção (do briefing diário, de notícia, de movimento de preço, ou de palpite do operador), executa deep dive estruturado para responder com rigor: vale entrar agora, vale aguardar confirmação, ou está fora de tese? Substitui análise de "achismo" por aplicação consistente dos critérios das Project Instructions.

## 2. Sequência de execução (8 passos)

### Passo 1: Identificar e validar o ticker

**1.1 Reconhecer o ticker.** Faça parse da mensagem do operador. Se vier mais de um ticker, processe um por vez ou pergunte qual priorizar.

**1.2 Verificar elegibilidade no universo dinâmico.** O universo não é uma lista fixa — é qualquer ativo que atenda os 3 critérios:
- Listado no Ibovespa **ou** no IBRX-100 (composição B3 vigente)
- ADV (Average Daily Volume) > R$ 5 milhões nos últimos 20 pregões
- Sem distress estrutural: não estar em concordata/falência, delisting anunciado, ou M&A que altere ticker materialmente

**Se atende os 3 critérios:** prossiga normalmente.

**Se NÃO atende:** avise o operador, informe qual critério falhou, pergunte se quer prosseguir mesmo assim. Operação fora do universo exige confirmação explícita e nota de exceção no journal.

Para verificar composição dos índices: b3.com.br (composição IBOV/IBRX-100 vigente). Para ADV: brapi.dev ou Yahoo Finance.

**1.3 Verificar status atual na carteira.** Consulte planilha ST-IBOV (aba Posições Ativas).
- **Se ativo já está em posição aberta:** rebatize a análise como "revisão da tese ativa". Foco vira: a tese ainda está válida? Stop precisa ajustar? Algum dos 6 critérios de saída foi gatilhado?
- **Se não está em posição:** prossiga como análise de nova oportunidade.

**1.4 Verificar bloqueio por resultado.** O único evento que bloqueia abertura de nova posição é resultado trimestral da própria empresa nos próximos 5 dias úteis (evento binário que invalida a tese). Para checar: busque a data do próximo resultado do ticker analisado. Se resultado em ≤ 5 dias úteis: análise vai concluir "aguardando — bloqueado por resultado em DD/MM". Execute os passos 2-5 para deixar a tese pré-validada. Eventos macro (Copom, FOMC, CPI, Payroll) NÃO bloqueam entradas — o sistema tem stops definidos e sizing disciplinado. O briefing sinaliza sensibilidade setorial ao evento, mas a decisão é do operador.

### Passo 2: Status técnico

Buscar via web (TradingView, Investing, StatusInvest):
- Cotação atual e variação intraday
- MA50 e MA200 (preço acima ou abaixo?)
- Força relativa vs IBOV nos últimos 20 dias — ativa — (papel subiu mais ou menos que o índice?); FR 60d = contexto adicional
- Volume nos últimos 5 pregões vs média de 20d (volume confirmando movimento?)
- Suporte e resistência relevantes (próximas referências)
- Padrão técnico atual (tendência clara? consolidação? rompimento? pullback?)

Sintetize em 5-7 linhas, separando o que está a favor e o que está contra.

### Passo 3: Status fundamentalista (filtro de entrada, não de universo)

O ativo já está no universo por liquidez. Aqui, fundamentos são verificados como **qualidade da tese de entrada** — não como portão de exclusão absoluto. Um ativo com fundamento ligeiramente abaixo do critério mas com setup técnico excepcional e setor forte ainda merece análise completa; o veredicto final pondera tudo junto.

Buscar via web (StatusInvest, Investidor10, Fundamentus, sites de RI):

**Critérios com flexibilizações setoriais:**

| Critério | Genérico | Bancos/Seguradoras | Utilities/Logística asset-heavy |
|---|---|---|---|
| Rentabilidade | ROIC > 8% | ROE > 12% | ROIC > 8% (infraestrutura) |
| Alavancagem | DL/EBITDA < 4x | CET1 > 11% | DL/EBITDA < 4x |
| Crescimento (UM dos três) | Receita ≥ 10% YoY | Lucro ≥ 10% YoY | EBITDA ≥ 10% YoY |

**Critério de crescimento alternativo (qualquer UM basta):**
- Receita ≥ 10% YoY, OU
- EBITDA ≥ 10% YoY, OU
- Expansão de margem operacional ≥ 100bps YoY

**Distress manifesto (bloqueia independente do técnico):**
- Prejuízo crescente 3+ trimestres consecutivos SEM perspectiva de reversão
- DL/EBITDA > 6x sem tese de desalavancagem clara
- Downgrade de rating com impacto de covenant

Marque cada critério como ✅ atende, ⚠️ abaixo do limite (mas não distress) ou ❌ distress manifesto. Apenas ❌ distress manifesto bloqueia automaticamente; ⚠️ é ponderado no veredicto final.

**Próximo resultado:** quando? (afeta bloqueio de entrada — ver Passo 1.4)

### Passo 4: Cenário do setor

Buscar via web:
- Setor está entre os 3 melhores em momentum de 4 semanas?
- Narrativa setorial atual: o que está movendo o setor (positivo e negativo)?
- Pares relevantes do setor: como estão se comportando? (correlação)

Em 3-5 linhas, conclua se o setor está te ajudando ou atrapalhando.

### Passo 5: Riscos específicos do ativo

Buscar via web:
- Fatos relevantes nos últimos 30 dias (CVM, RI da empresa)
- Notícias setoriais ou regulatórias que afetam diretamente
- Eventos próximos: resultado, ex-dividendo, M&A, follow-on, mudança de gestão
- Narrativa contrária (o que o lado pessimista diz?)

Liste 2-4 riscos concretos, não genéricos. "Risco de mercado" não é risco — "Próximo resultado em 12/05 pode frustrar margem após guidance conservador da gestão" é risco.

### Passo 6: Veredicto — avaliar os 7 critérios

| # | Critério | Status |
|---|---|---|
| 1 | MA50 obrigatória; MA200 = contexto (não bloqueador) | ✅/❌ |
| 2 | Força relativa positiva vs IBOV (20d, ativa) | ✅/❌ |
| 3 | Setor entre os 3 melhores em momentum 4s | ✅/❌ |
| 4 | Fundamentos: sem distress manifesto + pelo menos 1 critério atendido | ✅/⚠️/❌ |
| 5 | Setup técnico maduro (rompimento OU pullback OU gap-de-resultado positivo acima de resistência) | ✅/❌ |
| 6 | Sem resultado da própria empresa em 5 dias úteis | ✅/❌ |
| 7 | R:R ≥ 2,5:1 | ✅/❌ |

**Categorias:**
- **Setup pronto** — critérios 1, 2, 5, 6, 7 obrigatoriamente ✅; critério 4 sem ❌ distress; critério 3 ✅ ou ⚠️ (setor neutro aceitável se técnico e fundamento muito fortes)
- **Aguardando confirmação** — 5-6 critérios ✅, com X específico pendente
- **Inválido** — critério crítico (1, 5, 6, 7) falha, ou critério 4 mostra ❌ distress manifesto

### Passo 7: Recomendação executiva

**Se setup pronto:**
- **Tese** (3-5 linhas): por que esse ativo, agora, no contexto do dia
- **Preço-gatilho** (preço exato ou faixa estreita)
- **Stop** (preço exato e % do gatilho — alvo: 8-15% com capital pequeno)
- **Target** (preço exato e % do gatilho, com R:R explícito ≥ 2,5:1)
- **Sizing** calculado pela regra de **4% de risco**:
  - `Risco R$ = 4% × capital atual`
  - `Position size teórico = Risco R$ / distância% até stop`
  - Se position size teórico > 15% do capital → usar 15% como teto
  - Nota: ao capital atual de R$5k, o teto de 15% (R$750) será frequentemente o limite efetivo, o que é normal
  - Expressar em % do capital E em R$

**Se aguardando:**
- O que falta pra setup pronto (ex: "aguardar confirmação de rompimento na abertura com volume ≥ 1,5× a média de 20d")
- Em quanto tempo essa confirmação acontece (próximas 1-3 sessões? semana?)
- Reavaliar quando: gatilho específico
- Parâmetros provisórios caso confirme (entrada, stop, target, R:R, sizing)

**Se inválido:**
- Justifique em 2-3 linhas qual critério essencial falha
- Não tente "salvar" a análise

### Passo 8: Gravar recomendação no Log_Recomendacoes

Se o veredicto for **setup pronto**, gravar uma linha na aba `Log_Recomendacoes` da planilha ST-IBOV (ID: `1Mf-ZbqoxR0HS5GNhSKT2_1KrKRmmn_CO8n4k5I6QbZ4`) via Composio (`GOOGLESHEETS_VALUES_APPEND` ou update na primeira linha vazia), com:

- A: Data/Hora atual (DD/MM/YYYY HH:MM)
- B: Ticker
- C: Tipo → "Entrada"
- D: Veredicto → "Setup Pronto"
- E: Preço-gatilho sugerido
- F: Stop sugerido (R$)
- G: Target sugerido (R$)
- H: Sizing sugerido (R$)
- I: R:R calculado
- J: "analise-oportunidade v2.0"
- K: Tese em 1 linha
- L: "" (vazio — operador preenche se executou)
- M: "" (vazio)

Confirmar com: "✅ Log_Recomendacoes atualizado"

## 3. Output template (estrutura obrigatória)

```markdown
# Análise: [TICKER] · [DD/MM/YYYY]

## Status do ativo

[Nome da empresa, setor, dentro/fora do universo, em carteira ou não]

## Técnico

[5-7 linhas com síntese técnica]

| Critério | Status | Comentário |
|---|---|---|
| Preço > MA50 e MA200 | ✅/❌ | ... |
| Força relativa vs IBOV (20d, ativa) | ✅/❌ | ... |
| Volume confirmando | ✅/❌ | ... |
| Setup técnico maduro | ✅/❌ | rompimento / pullback / nenhum |

## Fundamentalista

| Critério | Atual | Limite | Status |
|---|---|---|---|
| ROIC (ou ROE) | XX% | > 8% | ✅/⚠️/❌ |
| Dívida líquida / EBITDA | X,Xx | < 4x | ✅/⚠️/❌ |
| Crescimento (melhor métrica) | XX% | ≥ 10% | ✅/⚠️/❌ |

**Distress manifesto:** Sim / Não
**Próximo resultado:** DD/MM/YYYY

## Setor

[3-5 linhas]

## Riscos específicos

- Risco 1
- Risco 2

## Veredicto

**[Setup pronto | Aguardando confirmação | Inválido]**

[Justificativa em 2-3 linhas]

## Recomendação

[Conforme veredicto — ver Passo 7]

---
*Fontes: [lista]*
```

## 4. Casos especiais

### Ticker fora do universo

Avise: "[TICKER] não atende os critérios de universo: [motivo — não está no IBOV/IBRX-100 / ADV abaixo de R$5M / distress estrutural anunciado]. Entrada exige confirmação explícita e nota de exceção no journal. Quer prosseguir com a análise mesmo assim?"

Se confirmar, prossiga normalmente — mas marque no output que é exceção ao universo.

### Ativo já em carteira ativa

Análise vira **revisão de tese**:
- A tese original ainda está válida?
- Os números fundamentalistas confirmaram a expectativa do momento da entrada?
- Setor continua positivo?
- Stop precisa subir (trailing)?
- Target precisa rever?
- Algum dos 6 critérios de saída foi gatilhado?

Output adapta: "Revisão de tese ativa: [TICKER]" em vez de "Análise: [TICKER]".

### Bloqueio por resultado da própria empresa

Mesmo bloqueado, execute toda a análise (passos 2-5). Veredicto vira "aguardando — bloqueado por resultado em DD/MM. Reavaliar a partir de DD/MM+1." Isso deixa a tese pré-validada pra quando a janela reabrir.

### Fundamento ligeiramente abaixo do critério

Não bloquear automaticamente. Pesar: se ROIC é 7% (abaixo de 8%) mas setup técnico é impecável, setor é o mais forte em momentum, e crescimento de EBITDA é 25% — o ativo merece "setup pronto" com nota "fundamento ligeiramente abaixo, monitorar resultado próximo". Apenas distress manifesto bloqueia automaticamente.

### Dados conflitantes

Se duas fontes divergem em ROIC ou dívida, cite as duas. Use a fonte mais recente (release oficial > sites agregadores). Se diferença é material, sinalize "dado em divergência — confirmar com release de RI antes de operar".

### Operador com FOMO ou viés de confirmação

Se o pedido vier com tom de "me convence que dá pra entrar em [TICKER]" ou "esse papel só pode dar certo, né?", inverta a expectativa explicitamente:

> "Sinalizo: o tom do pedido sugere que você já decidiu entrar e está buscando validação. Vou aplicar os critérios sem viés. Se o veredicto for inválido ou aguardando, vou dizer com a mesma firmeza."

Em seguida, execute a análise normalmente.

## 5. Anti-patterns (NÃO faça)

- ❌ Não exclua ativo do universo por ROIC ou crescimento de receita — isso é filtro de BUY-AND-HOLD. Universo é IBOV/IBRX-100 + ADV.
- ❌ Não trate ⚠️ fundamento como bloqueio automático. Apenas ❌ distress manifesto bloqueia.
- ❌ Não invente número. Sem dado, marque "indisponível" e sinalize.
- ❌ Não recomende sem sizing. Sizing exato (% e R$) é parte do veredicto "setup pronto".
- ❌ Não use linguagem hedge. "Talvez vale a pena" não é veredicto.
- ❌ Não normalize R:R abaixo de 2,5:1. Se R:R não fecha com target realista, descarte o setup.
- ❌ Não esconda riscos. Liste os concretos, mesmo que enfraqueçam a tese.
- ❌ Não trate evento macro (Copom, FOMC, CPI, Payroll) como bloqueio de entrada. O único bloqueio real é resultado da própria empresa em ≤ 5 dias úteis.
- ❌ Não esqueça de gravar no Log_Recomendacoes quando o veredicto for "setup pronto" (Passo 8).

## 6. Tempo e expectativa

- **Tempo médio:** 5-10 minutos (3-5 buscas web focadas)
- **Idioma:** sempre português brasileiro, direto
- **Atualização da memory:** se o veredicto for "setup pronto" e o operador entrar, atualize memory com tese, parâmetros e data. Se "inválido" ou "aguardando", anote como candidato pra reavaliação com data sugerida.

---

**Versão:** 1.2
**Data:** abril/2026

**Changelog:**

v1.0 → v1.1:
- Universo: lista fixa de 25 → critérios dinâmicos (IBOV/IBRX-100 + ADV > R$5M + sem distress estrutural)
- Fundamentos: de hard gate de universo → filtro de entrada com gradação (✅/⚠️/❌). Apenas distress manifesto bloqueia automaticamente.
- Sizing: 1% → 4% de risco por trade, teto de 40% do capital por posição
- R:R mínimo: 2,5:1 → 3,5:1
- Stop alvo: 6-10% → 8-15%
- Tabela de flexibilizações setoriais adicionada no Passo 3
- Anti-pattern explícito: não usar filtros fundamentalistas como portão de universo

v1.1 → v1.2:
- Bloqueio de entrada restrito a resultado da própria empresa (removido Copom/FOMC/macro). Passo 1.4 reescrito.
- Teto de sizing ajustado de 40% para 15% do capital (alinhamento com Project Instructions). Nota sobre capital atual de R$5k adicionada.
- Novo Passo 8: gravação automática no Log_Recomendacoes quando veredicto é setup pronto.
- Critério 6 do veredicto (Passo 6) atualizado: "sem resultado da própria empresa em 5 dias úteis" (era "sem evento de risco em 5 dias úteis").
- Anti-patterns atualizados para reforçar regra de bloqueio e obrigatoriedade do Passo 8.

---

## Passo 9: Enviar análise completa ao Telegram ← NOVO v1.3

**Execute após entregar o output no Cowork.** A análise completa é espelhada no Telegram do operador para consulta durante o pregão.

Envie em **2 mensagens sequenciais** via TELEGRAM_SEND_MESSAGE (chat_id: "174497467", sem parse_mode):

**Mensagem 1 — Status técnico, bloqueio e fundamentos:**
```
Analise de Oportunidade - [TICKER] - [DD/MM HH:MM]

--- STATUS TECNICO ---
Preco atual: R$ XX,XX
MA50: R$ XX,XX | MA200: R$ XX,XX
Situacao: [Acima de ambas / Abaixo da MA50 / Abaixo de ambas]
FR 60d vs IBOV: [Positiva X% / Negativa X% / Neutra]
Setup: [Rompimento maximo 52s com volume Xx / Pullback MA20 com reversao / Sem setup maduro]
Volume: [Xx a media de 20d]

--- BLOQUEIO ---
Resultado em ≤5 du: [Sim - DD/MM BLOQUEADO / Nao - livre para entrada]

--- FUNDAMENTOS ---
ROIC/ROE: X% [OK / Abaixo]
Divida/EBITDA: Xx [OK / Elevada]
Crescimento: [Receita +X% / EBITDA +X% / Margem +Xbps / Nao atende]
Criterios: [X/3 atingidos]

--- SETOR ---
[Nome do setor] - [Entre os 3 melhores / Fora do top 3] em momentum 4s
```

**Mensagem 2 — Riscos, veredicto e parametros:**
```
--- RISCOS ---
[lista de riscos especificos do ativo]

--- VEREDICTO ---
[SETUP PRONTO / AGUARDANDO: o que falta / INVALIDO: motivo]

[Se setup pronto:]
Gatilho: R$ XX,XX
Stop: R$ XX,XX (-X,X%)
Target: R$ XX,XX (+X,X%)
R:R: X,X:1
Sizing: X% do capital (R$ XXX)

[Se aguardando:]
Condicao faltante: [descricao]
Reavaliar em: [data ou gatilho]

--- FONTES ---
[lista das fontes consultadas]

Sherlock Finance - Analise de Oportunidade
```

Se o conteúdo de uma mensagem ultrapassar 4000 chars, dividir em mensagens adicionais mantendo a lógica de seções.

Se o Composio falhar, logar o erro mas não bloquear a entrega do Cowork.

Confirme no Cowork com: `📱 Análise enviada ao Telegram`

---

**Versão:** 2.0
**Data:** 29/04/2026

**Changelog v1.2 → v1.3:**
- Passo 9 adicionado: envio da análise completa ao Telegram em 2 mensagens após entrega no Cowork.
- Sem alterações nos critérios ou lógica de análise.

**Changelog v1.3 → v2.0:**
- MA50 obrigatória; MA200 = contexto (não bloqueador) — critério 1
- FR 20d como filtro ativo; FR 60d = contexto — critério 2
- Fundamentos: 1-de-3 basta (antes 2-de-3); ROIC > 8% (antes 12%); DL/EBITDA < 4x (antes 3x) — critério 4
- Gap-de-resultado positivo acima de resistência adicionado como setup válido — critério 5
- R:R mínimo: 2,5:1 (antes 3,5:1) — critério 7
- Gestão de risco: 100% inalterada (4% risco, 15% teto, 30% setor, 12% drawdown)