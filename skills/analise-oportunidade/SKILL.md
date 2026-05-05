---
name: analise-oportunidade
description: "Analisa profundamente um ativo específico para validar setup de entrada em swing trade no Ibovespa. Ative SEMPRE que o operador citar um ticker da B3 com pedido de avaliação, mesmo casualmente. Triggers: \"analisa [TICKER]\", \"tese de [TICKER]\", \"olha [TICKER]\", \"como tá [TICKER]\", \"tem setup em [TICKER]\", \"vale entrar em [TICKER]\", \"[TICKER]?\", \"que tal [TICKER]\", \"deep dive [TICKER]\" e variações. Executa workflow de 9 passos: validação no universo dinâmico (50 maiores IBOV/IBRX-100 por ADV >R$20M), classificação de tier do setup (Elite/Prime/Standard), gates obrigatórios + score ponderado, status técnico, fundamentos, setor, riscos, veredicto com saída parcial 60/40 e target runner. R:R por tier: Elite ≥5:1, Prime ≥3:1, Standard ≥2,5:1. Sempre checa consenso de analistas antes de confirmar target. Busca dados via web, cita fontes."
---

# Skill: Análise de oportunidade — v2.5

> Workflow operacional para deep dive em um ativo específico. Cirúrgica, não panorâmica.

## 1. Propósito

Responder com rigor: vale entrar agora, aguardar confirmação, ou está fora de tese? O sistema v2.5 abandona o filtro de 7/7 simultâneos — que gerava paralisia — e adota um modelo de Gates + Score com tiers de R:R diferenciados por tipo de setup. Mais entradas elegíveis, sem abrir mão de qualidade.

---

## 2. Universo elegível (ampliado)

O universo não é lista fixa. É qualquer ativo que atenda os 3 critérios:
- Listado no **Ibovespa ou IBRX-100** (composição B3 vigente)
- **ADV > R$ 20M** nos últimos 30 pregões (liquidez operacional)
- Sem distress estrutural: sem concordata/falência, delisting anunciado, ou M&A que altere ticker materialmente

Isso gera ~50 ativos elegíveis dinamicamente. Fontes: b3.com.br (composição), brapi.dev ou Yahoo Finance (ADV).

Se o ativo pedido não atende: avise, informe qual critério falhou, pergunte se o operador quer prosseguir como exceção (exige confirmação + nota no journal).

---

## 3. Sistema de critérios: Gates + Score

### GATES — 4 critérios, TODOS obrigatórios

Se qualquer gate falhar, o veredicto é imediatamente **INVÁLIDO** — não há análise adicional.

| Gate | Critério |
|---|---|
| G1 | Preço **acima da MA50** |
| G2 | **Sem bloqueio por resultado** da própria empresa nos próximos 5 dias úteis |
| G3 | **Setup técnico identificado e classificado** (ver Passo 5 — tier Elite, Prime ou Standard) |
| G4 | **R:R ≥ mínimo do tier** calculado com stop e target concretos (ver Tabela de Tiers) |

### SCORE — 5 critérios, mínimo 3/5

Pontue cada critério. 3 ou mais = setup elegível. 5/5 = prioridade máxima.

| Critério | Ponto |
|---|---|
| S1 | Preço acima da **MA200** | +1 |
| S2 | **FR 20d positiva** vs IBOV (ativo subiu mais que o índice nos últimos 20 pregões) | +1 |
| S3 | Setor entre os **3 melhores em momentum de 4 semanas** | +1 |
| S4 | Pelo menos **1 critério fundamentalista** atendido: ROIC >8%, DL/EBITDA <4x, ou crescimento ≥10% YoY | +1 |
| S5 | **FR 60d positiva** vs IBOV | +1 |

Score mínimo: **3/5**. Abaixo disso: veredicto **AGUARDANDO** (não inválido — pode melhorar).

### Tabela de Tiers

| Tier | Tipo de setup | R:R mínimo | Stop máximo | Prioridade |
|---|---|---|---|---|
| **Elite** | Pullback tocando MA20/MA50/suporte chave com candle de reversão | **≥5:1** | 5% | Máxima — executar primeiro |
| **Prime** | Rompimento de resistência/máxima com volume ≥1,5× média 20d | **≥3:1** | 8% | Alta |
| **Standard** | Gap de resultado positivo / rotação setorial (setor virou) | **≥2,5:1** | 10% | Normal |

**Lógica dos tiers:** quanto mais precisa a entrada (comprar exatamente no suporte), menor o stop necessário e maior o R:R alcançável com targets realistas. Elite não significa "mais fácil" — significa "entrada mais cirúrgica, R:R superior".

---

## 4. Sequência de execução (9 passos)

### Passo 1: Identificar ticker e verificar universo

Parse da mensagem. Se mais de um ticker, priorize o mais citado ou pergunte.

Verifique elegibilidade (IBOV/IBRX-100 + ADV >R$20M + sem distress). Se não elegível, informe e peça confirmação para prosseguir.

Verifique se ativo já está em posição aberta (planilha ST-IBOV, aba Posições Ativas). Se sim: rebatize como "revisão de tese ativa" e foque nos 6 critérios de saída.

### Passo 2: Verificar bloqueio (Gate G2)

Busque a data do próximo resultado trimestral. Se resultado em ≤5 dias úteis: **BLOQUEADO**. Declare o bloqueio, informe data de reabertura, e execute os passos restantes para pré-validar a tese. Veredicto final: "Aguardando — bloqueado por resultado em DD/MM. Tese pré-validada, reavaliar DD/MM+1."

Eventos macro (Copom, FOMC, CPI) NÃO bloqueam entrada — o sistema tem stops definidos. O briefing sinaliza sensibilidade setorial, mas a decisão é do operador.

### Passo 3: Status técnico

Buscar via web (TradingView, Investing, StatusInvest):
- Cotação atual e variação intraday
- MA50 e MA200 (preços e % de distância)
- FR 20d vs IBOV — **ativo** para Gate G1 e Score S2
- FR 60d vs IBOV — contexto para Score S5
- Volume últimos 5 pregões vs média 20d
- Suportes e resistências relevantes
- Padrão técnico: tendência, consolidação, rompimento, pullback?

**Identificar o tier neste passo:**
- Preço tocando MA20/MA50/suporte chave com candle de reversão → **Elite**
- Preço rompendo resistência/máxima com volume forte → **Prime**
- Gap de resultado positivo ou setor em rotação → **Standard**
- Nenhum padrão claro → Gate G3 falha → INVÁLIDO

### Passo 4: Score (S1-S5)

Aplique os 5 critérios de score com base nos dados do Passo 3. Calcule o total. Se <3/5, veredicto será "Aguardando — score insuficiente (X/5)". Documente qual critério falta e quando pode ser atingido.

### Passo 5: Fundamentos (Score S4)

Buscar via web (StatusInvest, Investidor10, Fundamentus, RI):

| Critério | Genérico | Bancos/Seguradoras | Utilities/Logística |
|---|---|---|---|
| Rentabilidade | ROIC > 8% | ROE > 12% | ROIC > 8% |
| Alavancagem | DL/EBITDA < 4x | CET1 > 11% | DL/EBITDA < 4x |
| Crescimento (UM dos três) | Receita ≥10% YoY | Lucro ≥10% YoY | EBITDA ≥10% YoY |

Distress manifesto (bloqueia independente de qualquer critério):
- Prejuízo crescente 3+ trimestres SEM perspectiva de reversão
- DL/EBITDA > 6x sem tese de desalavancagem
- Downgrade de rating com impacto de covenant

Marque: ✅ atende / ⚠️ abaixo do limite / ❌ distress. Apenas ❌ bloqueia; ⚠️ é ponderado.

### Passo 6: Consenso de analistas (obrigatório antes do target)

**Esta etapa valida se o target calculado é realista.** Buscar via web (BTG Research, XP, Itaú BBA, Empiricus, Safra, ADVFN):

- Preços-alvo publicados nos últimos 6 meses
- Consenso médio e consenso máximo (mais otimista)
- Catalisadores citados pelos analistas

**Regras:**
- Se target primário ≤ consenso máximo → target validado, prossiga
- Se target primário > consenso máximo → sinalizar "target acima do consenso". Requerer R:R +0,5 acima do mínimo do tier (ex: Prime fica 3,5:1 em vez de 3:1). Mencionar explicitamente no veredicto.
- Se não há consenso publicado → mencionar "sem cobertura de analistas" e ser conservador no target (usar resistência técnica mais próxima)
- Target runner PODE estar acima do consenso — isso é aceitável pois é saída parcial sem risco adicional

### Passo 7: Cenário do setor (Score S3)

- Setor está nos 3 melhores em momentum de 4 semanas? (Score S3)
- Catalisadores setoriais do momento (macro, regulatório, commodities)
- Peers: outros ativos do setor com padrão similar ou divergente
- Riscos setoriais específicos (resultado de concorrente, regulação, câmbio)

### Passo 8: Riscos específicos do ativo

Liste os riscos concretos que podem invalidar a tese dentro do horizonte de 30 dias:
- Resultado próximo (data e estimativas do mercado)
- Sensibilidade a câmbio, juros, commodity específica
- Risco de diluição, M&A, ou evento societário
- Risco de liderança/governança se relevante
- Concentração de acionistas ou free float reduzido

### Passo 9: Veredicto e parâmetros completos

Apenas 3 veredictos possíveis:

**SETUP PRONTO** — todos os gates passam, score ≥3/5, R:R validado, consenso checado.

**AGUARDANDO** — gates ok mas score <3/5, ou setup técnico ainda não maduro (ex: esperando candle de reversão), ou bloqueado por resultado. Informe exatamente o que falta e quando reavaliar.

**INVÁLIDO** — qualquer gate falhou (MA50, bloqueio, setup, R:R) OU distress manifesto.

---

## 5. Output obrigatório para "SETUP PRONTO"

```
## Análise: [TICKER] — [DD/MM/YYYY HH:MM]

**Tier:** [Elite / Prime / Standard]
**Score:** [X/5] — [S1 ✅/❌] [S2 ✅/❌] [S3 ✅/❌] [S4 ✅/❌] [S5 ✅/❌]

### Status técnico
[5-7 linhas: preço, MAs, FR, volume, padrão]

### Fundamentos
[tabela rápida com ✅/⚠️/❌ para cada critério]

### Setor
[2-3 linhas: momentum, catalisadores, riscos]

### Consenso de analistas
- Alvo mais otimista: R$ XX,XX ([Casa])
- Alvo médio: R$ XX,XX
- Target primário vs consenso: [dentro / acima — requerer R:R +0,5]

### Riscos
[lista de 3-5 riscos concretos]

### Parâmetros de entrada

**Entrada:** R$ XX,XX ([gatilho/toque de suporte/preço atual])
**Stop:** R$ XX,XX (-X,X%) — [justificativa: abaixo da MA50 / suporte chave / gap]
**Target primário (60% da posição):** R$ XX,XX (+X,X%) → R:R X,X:1 ✅
**Target runner (40% restante):** R$ XX,XX (+X,X%) → stop movido para entrada após atingir target primário

**Sizing:**
- Risco 4% do capital = R$ 200 (base R$5.000)
- Position teórico = R$200 / X,X% stop = R$ X.XXX
- Teto 15% = R$ 750
- **Usar:** R$ XXX (X,X% do capital) = XX cotas fracionárias (XXXXF)
- Risco efetivo: R$ XX (X,X% do capital)

**Saída parcial:**
1. Target primário R$XX,XX → vender XX cotas (60%)
2. Mover stop para R$XX,XX (preço de entrada) → risco zero
3. Deixar XX cotas (runner) rodar até target runner R$XX,XX ou trailing stop
```

---

## 6. Regra de saída parcial (obrigatória em toda posição)

**Nunca saia de tudo no target.** O sistema usa saída em dois tempos:

| Momento | Ação | Lógica |
|---|---|---|
| Target primário atingido | Vende **60%** da posição | Garante o trade vencedor, R:R mínimo realizado |
| Após venda parcial | Move stop para **preço de entrada** | Risco da posição vira zero |
| Runner (40% restante) | Deixa rodar até target runner ou trailing | Captura movimento pleno sem risco adicional |

**Target runner:** próxima resistência relevante, máxima histórica, ou projeção técnica do movimento. Pode estar acima do consenso de analistas — isso é aceitável para a parcela sem risco.

Esta regra se aplica a todas as posições, independente do tier.

---

## 7. Casos especiais

### Tese ativa em revisão
Output adaptado: "Revisão de tese ativa: [TICKER]". Foco: tese ainda válida? Stop precisa subir (trailing)? Algum critério de saída foi gatilhado? (stop atingido, time stop 15du, deterioração de FR por 10 pregões, mudança de tese, target runner atingido)

### Fundamento ligeiramente abaixo
ROIC 7% com setup técnico impecável e setor líder → não bloqueia automaticamente. Pondere e mencione no veredicto. Apenas distress manifesto bloqueia.

### Dados conflitantes
Duas fontes divergindo → cite ambas, use a mais recente (release oficial > agregador). Diferença material → "dado em divergência, confirmar com RI antes de operar".

### FOMO ou viés de confirmação
Tom de "me convence que dá pra entrar" → inverter explicitamente:

> "Sinalizo: o tom sugere busca de validação, não de análise. Vou aplicar os critérios sem viés. Se o veredicto for inválido, vou dizer com a mesma firmeza."

Depois execute normalmente.

---

## 8. Anti-patterns

- ❌ Não exclua ativo do universo por ROIC — universo é ADV >R$20M, não qualidade fundamentalista
- ❌ Não trate ⚠️ fundamento como bloqueio. Só ❌ distress bloqueia
- ❌ Não confirme target sem checar consenso de analistas (Passo 6)
- ❌ Não recomende saída total no target primário — a regra é 60/40
- ❌ Não invente número. Sem dado → "indisponível"
- ❌ Não recomende sem sizing completo (% e R$ e cotas fracionárias)
- ❌ Não normalize R:R abaixo do mínimo do tier — se não fecha, descarte
- ❌ Não esconda riscos mesmo que enfraqueçam a tese
- ❌ Não trate Copom/FOMC/CPI como bloqueio de entrada
- ❌ Não esqueça de enviar ao Telegram (Passo 9 do workflow)

---

## 9. Envio ao Telegram

Após entrega no Cowork, espelhe no Telegram (chat_id: "174497467", sem parse_mode) em 2 mensagens:

**Mensagem 1 — Técnico, Gates, Score:**
```
Analise de Oportunidade - [TICKER] - [DD/MM HH:MM]
Tier: [Elite/Prime/Standard] | Score: [X/5]

GATES:
G1 MA50: [OK/FALHOU]
G2 Bloqueio: [Livre/BLOQUEADO ate DD/MM]
G3 Setup: [tipo identificado/FALHOU]
G4 R:R: [X:1 >= minimo/FALHOU]

SCORE:
S1 MA200: [OK/nao]
S2 FR 20d: [+X%/negativa]
S3 Setor top3: [sim/nao]
S4 Fundamento: [ROIC X%/DL Xx/cresc +X%/nao atende]
S5 FR 60d: [+X%/negativa]

STATUS TECNICO:
Preco: R$ XX,XX | MA50: R$ XX,XX | MA200: R$ XX,XX
FR 20d: [+X% / -X%] | Volume: [Xx media]
Setup: [descricao do padrao]

CONSENSO ANALISTAS:
Alvo max: R$ XX,XX ([Casa]) | Medio: R$ XX,XX
Target primario [dentro/ACIMA do consenso]
```

**Mensagem 2 — Riscos, Veredicto, Parametros:**
```
RISCOS:
[lista de riscos]

VEREDICTO: [SETUP PRONTO / AGUARDANDO / INVALIDO]

[Se pronto:]
Tier: [Elite/Prime/Standard]
Entrada: R$ XX,XX
Stop: R$ XX,XX (-X,X%)
Target primario (60%): R$ XX,XX (+X,X%) | R:R X,X:1
Target runner (40%): R$ XX,XX (+X,X%)
Sizing: R$ XXX (X,X%) = XX cotas [TICKERF]

[Se aguardando:]
Falta: [o que especificamente]
Reavaliar: [data ou gatilho]

Fontes: [lista]
Sherlock Finance - Analise de Oportunidade v2.5
```

Confirme no Cowork com: `📱 Análise enviada ao Telegram`

---

**Versão:** 2.5
**Data:** 05/05/2026

**Changelog v2.0 → v2.5:**
- **Critérios:** 7/7 AND → Gates (4 obrigatórios) + Score (5 ponderados, mín 3/5)
- **Universo:** 20 ativos fixos → 50 ativos IBOV/IBRX-100 dinâmicos por ADV >R$20M
- **R:R por tier:** Elite ≥5:1 (pullback suporte, stop ≤5%), Prime ≥3:1 (rompimento, stop ≤8%), Standard ≥2,5:1 (gap/rotação, stop ≤10%)
- **Consenso de analistas:** Passo 6 obrigatório antes de confirmar target; target acima do consenso requer R:R +0,5
- **Saída parcial 60/40:** target primário (60%) + runner (40% com stop em entrada = risco zero)
- **Target runner:** segunda saída acima do target primário, pode superar consenso
- **Entrada precisa:** classificação de tier baseada em proximidade ao suporte (Elite = entrada cirúrgica)
