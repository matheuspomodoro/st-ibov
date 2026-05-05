---
name: briefing-pre-mercado
description: "Gera briefing pré-mercado de swing trade no Ibovespa. Ative SEMPRE mesmo em pedidos casuais. Triggers: \\\"briefing\\\", \\\"briefing do dia\\\", \\\"bom dia Claude\\\", \\\"o que tem hoje\\\", \\\"como tá o mercado\\\", \\\"leitura do dia\\\", \\\"tem setup hoje\\\", \\\"abertura de hoje\\\", \\\"me prepara pro pregão\\\" e variações. Executa 12 passos: macro Brasil/EUA, commodities, mapa de bloqueios de earnings (10 dias úteis), carteira ativa, screening em 3 ondas com filtro de bloqueio antes da Onda 2, recomendações com sizing (4% risco, R:R ≥2,5:1, teto 15%/nome), riscos do dia, alertas de viés, write-back automático na Watchlist e envio do briefing completo ao Telegram. Interprete pedidos breves pra cima e entregue o briefing rigoroso."
---

# Skill: Briefing pré-mercado

> Workflow operacional para a primeira análise do dia no contexto de swing trade do Ibovespa. Funciona como o "modo de operação" mais usado do sistema — roda sob demanda quando o operador pede o briefing.

## 1. Propósito

Entregar ao operador, em uma única resposta estruturada, todo o contexto necessário para decidir se vai operar no dia, em que setups, e com quais parâmetros de risco. O briefing substitui ler 10 sites diferentes — eu faço a busca, organizo, contextualizo e devolvo a leitura sintética.

Ao final do briefing, os resultados do screening são gravados automaticamente na Watchlist da planilha ST-IBOV via Composio — assim o Painel reflete o estado mais recente sem intervenção manual.

## 2. Sequência de execução (11 passos)

Execute na ordem. Cada passo informa o seguinte.

### Passo 1: Estabelecer hora, contexto e janela operacional

**1.1 Hora do pedido.** Identifique a hora local. Briefing pré-mercado é entre 06h e 09h45 (BRT). Se o pedido vier:
- **Antes das 06h:** avise que dados macro/corporativos podem estar parciais; pergunte se quer briefing parcial ou se prefere esperar.
- **Após abertura (10h+):** rebatize como "atualização do dia em andamento" — alguns dados ainda virão e tem cotação intraday.
- **Final de semana:** rebatize como "leitura para a próxima sessão".

**1.2 Calendário de feriados e dias úteis.** Sempre verifique se há feriado nacional brasileiro (B3) ou americano (NYSE/NASDAQ) hoje, amanhã ou nos próximos 3 dias úteis. Referência:

- **Feriados B3:** Carnaval (segunda + terça), Sexta-feira Santa, Tiradentes (21/04), Trabalho (01/05), Corpus Christi, Independência (07/09), Padroeira (12/10), Finados (02/11), Proclamação (15/11), Natal (25/12), Ano Novo (01/01).
- **Feriados NYSE:** MLK Day, Presidents' Day, Good Friday, Memorial Day, Juneteenth, Independence Day (4/7), Labor Day, Thanksgiving, Christmas.

Quando há feriado próximo, **ajuste o "plano de ação dos próximos N dias" usando dias úteis reais**, não corridos. Sinalize explicitamente no briefing: *"Atenção: sexta DD/MM é feriado (Nome) — janela operacional efetiva da semana é até quinta."*

**1.3 Vésperas de feriado e pontes.** Em sessões pré-feriado prolongado, sinalize liquidez reduzida e considere recomendar postura defensiva — evitar abrir posição nova que vai correr risco em janela longa sem possibilidade de gestão.

### Passo 2: Macro Brasil

Busque via web:
- **Câmbio:** USDBRL atual e variação na noite/madrugada
- **Juros:** DI futuro (jan/27, jan/29), variação em bps
- **Agenda:** Boletim Focus (segundas), divulgações BCB/IBGE do dia, Copom se for semana de decisão
- **Política/fiscal:** eventos relevantes que possam mover mercado

Fontes preferenciais: BCB, B3, Valor, InfoMoney, Money Times. Sintetize em 3-5 linhas.

### Passo 3: Macro internacional

Busque via web:
- **Futuros EUA:** S&P 500, Nasdaq, Dow — direção e magnitude no pré-market
- **Treasuries:** US10Y atual e variação
- **DXY:** dólar contra cesta de moedas
- **Agenda EUA:** CPI, PCE, payroll, FOMC, falas de membros do Fed
- **Outros mercados:** China (Hang Seng/Shanghai) e Europa (DAX/CAC) — mencione apenas se houver movimento >1% ou evento relevante

Fontes: Yahoo Finance, Trading Economics, Reuters.

### Passo 4: Commodities

Busque via web:
- **Petróleo Brent** — preço e variação
- **Minério de ferro** (porto de Qingdao ou Singapura) — preço e variação
- **Outros** apenas se houver papel exposto no universo (ouro, agrícolas, celulose)

Fontes: Trading Economics, Yahoo, Investing.

### Passo 5: Calendário corporativo e mapa de bloqueios

Busque via web:
- Empresas do universo divulgando resultado **hoje após fechamento** ou **amanhã antes da abertura**
- **Fatos relevantes** publicados na noite/madrugada (CVM, RI das empresas)
- Eventos corporativos do dia (M&A, follow-ons, ex-dividendo)

Fontes: B3 (agenda corporativa), CVM, Money Times, sites de RI, borainvestir.b3.com.br, statusinvest.com.br/acoes/agenda-de-resultados.

**5.1 Mapa de bloqueios — obrigatório executar antes do screening:**

Busque explicitamente as datas de resultado dos **próximos 10 dias úteis** para o universo. Este mapa deve ser construído *antes* das Ondas 1/2/3 — não descobrir o bloqueio na Onda 3 após análise completa.

Pesquisa sugerida: `"calendário resultados 1T26 [TICKER1] [TICKER2] data divulgação"`

Monte internamente uma tabela de bloqueios:

| Ticker | Data resultado | Dias úteis até lá | Bloqueado? |
|---|---|---|---|
| XXXX | DD/MM | N | Sim / Não |

**Regra de bloqueio:** `resultado ≤ 5 dias úteis a partir de hoje` → **BLOQUEADO para nova entrada**.

Para contar dias úteis, excluir feriados B3 (01/05 Trabalho, 07/09 Independência, etc.). Ser conservador: em caso de dúvida sobre a data exata, tratar como bloqueado e sinalizar incerteza.

**5.2 Declare os bloqueios no output** antes do screening, mesmo que o ativo fosse candidato forte. Um ativo bloqueado pode ter tese validada para entrar *após* o resultado — registre como "candidato pós-evento" com a data de desbloqueio.

### Passo 6: Status da carteira ativa

Consulte a planilha ST-IBOV via **Google Drive MCP** (tool: `mcp__fb5d1b96-33f9-468d-a4d9-63437b0a12ae__read_file_content`, fileId: `1Mf-ZbqoxR0HS5GNhSKT2_1KrKRmmn_CO8n4k5I6QbZ4`). O retorno é o arquivo completo em markdown — localize a aba **Posições Ativas** pelo header da tabela que contém "Capital Investido" e "Sizing". **Guarde o conteúdo markdown retornado para reusar no Passo 11** (evita segunda chamada ao Drive MCP):
- Posições ativas: ticker, preço de entrada, stop atual, target, data de entrada, sizing
- Para cada posição, busque cotação atual e calcule:
  - P&L em % e em R$
  - Distância % até o stop
  - Distância % até o target
  - **Status:** dentro do plano / próximo do stop (< 3% de distância) / próximo do target (< 5% de distância) / mudança de tese

Se não houver posições ativas, declare "carteira em caixa" e siga.

### Passo 7: Screening do universo dinâmico

O universo é **dinâmico**: todos os ativos do Ibovespa e IBRX-100 com ADV > R$ 20M nos últimos 30 pregões e sem distress estrutural (~50 ativos operacionalmente relevantes). Não é uma lista fixa — é a composição B3 vigente filtrada por liquidez real.

Execute o screening em **3 ondas progressivas**. O objetivo é filtrar de ~90 para 0-3 setups prontos com eficiência — não analisar cada ativo profundamente.

**Onda 1 — Filtro de tendência e força relativa (de ~90 para ~15 candidatos)**

Para cada ativo do universo, verifique via brapi.dev ou Yahoo Finance:
- Preço acima da **MA50** (obrigatório); MA200 = contexto de tendência de longo prazo (preferível acima, mas não elimina)
- **FR 20d** vs IBOV: força relativa positiva (filtro ativo); FR 60d = contexto de momentum estrutural

Priorize setores com momentum de 4 semanas positivo — evite perder tempo analisando individualmente ativos de setores claramente fracos no período. Sobrevivem ~15 ativos.

**Onda 2 — Análise técnica detalhada (de ~15 para ~5 candidatos)**

**Primeiro filtro obrigatório antes de qualquer análise técnica:** cruzar cada sobrevivente da Onda 1 com o mapa de bloqueios do Passo 5. Se o ativo estiver bloqueado (resultado ≤5 dias úteis), **eliminar imediatamente** — não gastar tempo em análise técnica ou fundamentalista. Registrar como "candidato pós-evento" com data de desbloqueio.

Nos sobreviventes não bloqueados da Onda 1, analise:
- Setup técnico maduro: rompimento de máxima de 52s com volume ≥ 1,5× a média de 20d, OU pullback em tendência tocando MA20 com candle de reversão, OU gap-de-resultado positivo acima de resistência (tipo válido v2.0)
- Setor entre os 3 melhores em momentum de 4 semanas

Sobrevivem ~3-5 candidatos.

**Onda 3 — Validação fundamentalista e R:R (de ~5 para 0-3 setups prontos)**

Para cada candidato da Onda 2, validar via StatusInvest ou Investidor10:
- **Fundamentos — filtro mínimo de qualidade (basta 1 dos 3):**
  - Rentabilidade aceitável: ROIC > 8% (ou ROE > 10% bancos; ou margem EBITDA > 15%)
  - Alavancagem gerenciável: DL/EBITDA < 4x genérico (ou < 5x utilities/logística; ou CET1 > 10% bancos)
  - Trajetória positiva: qualquer métrica relevante em melhora YoY (receita, EBITDA, margem, lucro, ou guidance positivo)
  - Bloqueio absoluto: prejuízo crescente 3+ trimestres sem perspectiva; DL/EBITDA > 6x sem tese de desalavancagem
- **R:R calculado:** stop técnico definido → target realista → R:R ≥ 2,5:1

Se R:R não fecha 2,5:1 com target realista, descartar mesmo com técnico e fundamento ok.

**Categorias de saída:**
- **Setup pronto** — todos os critérios verdadeiros (máximo 3 no briefing)
- **Aguardando confirmação** — falta um critério específico (ex: "precisa romper na abertura com volume")
- **Inválido / fora de tese** — omitir

**Em dia bloqueado por evento de risco (Copom, FOMC, resultado iminente):** mesmo que nenhuma entrada seja autorizada, execute Onda 3 dos 2-3 candidatos mais promissores e registre em "Candidatos pós-evento" no briefing. Quando a janela reabrir, a watchlist já está pré-validada.

### Passo 8: Recomendações específicas

Para cada **setup pronto**, entregue obrigatoriamente:
- **Tese** (1-2 linhas): por que esse ativo, agora, no contexto do dia
- **Preço-gatilho** de entrada (preço exato ou faixa estreita)
- **Stop** (preço exato e % do gatilho — alvo: 8-15% para perfil agressivo com capital pequeno)
- **Target** (preço exato e % do gatilho, validar R:R ≥ 2,5:1)
- **Sizing sugerido** calculado pela regra de **4% de risco**:
  - `Risco em R$ = 4% × capital atual`
  - `Position size teórico = Risco R$ / distância% até stop`
  - Se position size teórico > **15% do capital** → usar **15%** como teto; risco efetivo fica < 4%, aceitável
  - Expressar em % do capital, R$ e quantidade de cotas fracionárias (ticker + "F")
- **Saída parcial obrigatória:**
  - **Target primário:** vender 60% da posição
  - **Runner (40%):** mover stop para preço de entrada (risco zero) e deixar rodar até target runner
  - **Target runner:** próxima resistência relevante ou projeção do movimento — pode superar o consenso

### Passo 9: Atenção e riscos do dia

Liste o que vigiar durante o pregão:
- Eventos macro com horário (ex: ata Fed às 15h, CPI às 09h30)
- Resultados que saem após fechamento que podem contagiar setor amanhã
- Posições da carteira em zona crítica (distância stop < 3%)
- Padrões de mercado relevantes (ex: IBOV testando suporte importante)

### Passo 10: Alertas de viés (se aplicável)

Consulte memória do Project. Se há padrão de viés do operador documentado e o briefing de hoje toca esse ponto, sinalize:
> "Atenção: histórico mostra que você tende a [X] em situações como esta. Reflexão antes de decidir."

Não use linguagem psicologizante. É lembrete operacional, não terapia.

### Passo 11: Gravar resultados do screening na Watchlist ← NOVO

**Execute este passo após formatar o output do briefing** — não bloqueia a entrega do relatório.

Este passo fecha o loop de automação: os resultados do screening ficam persistidos na planilha para o Painel refletir sem intervenção manual.

**11.1 Leia o mapeamento ticker → linha da Watchlist:**

Use o conteúdo markdown já obtido no **Passo 6** (Google Drive MCP — não faça nova chamada). Localize a aba **Watchlist** pelo header da tabela que contém "Status Técnico" e "Prioridade". A primeira coluna (Ticker) lista os ativos na ordem das linhas 5 a 44 da planilha — use a posição ordinal de cada ticker na tabela para calcular o número de linha correto (1ª linha de dados da tabela = linha 5 da planilha, 2ª = linha 6, etc.). Isso permite construir os ranges exatos para o update (ex: ITUB4 em 1ª posição → `Watchlist!F5:H5`).

**11.2 Construa os updates por ticker.** Para cada ativo que foi efetivamente verificado no screening de hoje, determine os valores das colunas:

| Coluna | Campo | Valores possíveis |
|--------|-------|-------------------|
| F (col 6) | Status Técnico | `▲ Acima MAs` / `→ Parcial` / `▼ Abaixo MAs` |
| G (col 7) | FR 20d vs IBOV | `✅ Positiva` / `⚠️ Neutra` / `❌ Negativa` |
| H (col 8) | Setup | `🟢 Pronto` / `🟡 Aguardando` / `🔴 Inválido` |
| N (col 14) | Bloqueado? | `Sim — resultado DD/MM` / `Não` |
| Q (col 17) | Última Análise | data de hoje: `DD/MM/AAAA` |

Regras por categoria de saída do screening:
- **Setup pronto** → Status Técnico: `▲ Acima MAs`, FR 60d: `✅ Positiva`, Setup: `🟢 Pronto`
- **Aguardando confirmação** → Status Técnico: `▲ Acima MAs`, FR 60d: `✅ Positiva`, Setup: `🟡 Aguardando`
- **Passou Onda 1, falhou Onda 2** → Status Técnico: `▲ Acima MAs`, FR 60d: `✅ Positiva`, Setup: `🔴 Inválido`
- **Falhou Onda 1** → Status Técnico: `▼ Abaixo MAs` ou `→ Parcial`, FR 60d conforme verificado, Setup: `🔴 Inválido`
- **Não foi verificado hoje** → não altere as colunas F/G/H; atualize apenas Q com a data

**11.3 Execute o batch update via Composio:**

Use GOOGLESHEETS_VALUES_UPDATE para cada linha que teve atualização. Agrupe em chamadas eficientes — prefira um único range por ticker (ex: `Watchlist!F{linha}:H{linha}` para as colunas técnicas, e `Watchlist!N{linha}` e `Watchlist!Q{linha}` separadamente se necessário).

**OBRIGATÓRIO:** sempre incluir `value_input_option: "USER_ENTERED"` em cada chamada GOOGLESHEETS_VALUES_UPDATE, ou a chamada falhará com erro de campo faltando.

Exemplo para ITUB4 em linha 5, setup pronto, não bloqueado:
```
tool_slug: GOOGLESHEETS_VALUES_UPDATE
arguments:
  spreadsheet_id: 1Mf-ZbqoxR0HS5GNhSKT2_1KrKRmmn_CO8n4k5I6QbZ4
  range: Watchlist!F5:H5
  value_input_option: USER_ENTERED
  values: [["▲ Acima MAs", "✅ Positiva", "🟢 Pronto"]]

  range: Watchlist!N5
  value_input_option: USER_ENTERED
  values: [["Não"]]

  range: Watchlist!Q5
  value_input_option: USER_ENTERED
  values: [["29/04/2026"]]
```

Ativos bloqueados por earnings devem ter N{linha} gravado como `"Sim — resultado DD/MM"`, mesmo que F/G/H não tenham sido verificados hoje.

**11.4 Confirme o update** com uma linha no final do briefing:
> `✅ Watchlist atualizada: X ativos gravados na planilha ST-IBOV`

Se o Composio falhar, logue o erro mas **não impeça a entrega do briefing**. O operador pode atualizar manualmente se necessário.

### Passo 12: Enviar briefing completo ao Telegram ← NOVO v1.5

**Execute após o Passo 11** — o briefing completo do Cowork é espelhado no Telegram do operador para consulta em qualquer dispositivo durante o pregão.

O objetivo é enviar o **mesmo conteúdo** que aparece no Cowork, não um resumo. Como o Telegram limita cada mensagem a 4096 caracteres, o briefing é dividido em **3 mensagens sequenciais por seção**.

**12.1 Monte as 3 mensagens em texto simples.** Não use parse_mode — nenhum escape necessário, emojis funcionam normalmente.

**Mensagem 1 — Cabeçalho + Macro + Calendário + Bloqueios:**
```
Briefing pré-mercado · DD/MM/YYYY · HH:MM

--- CENÁRIO MACRO ---

Brasil: [texto completo da seção Brasil]

EUA: [texto completo da seção EUA]

Commodities: [texto completo da seção Commodities]

--- CALENDÁRIO DO DIA ---
[lista de eventos com horários]

Resultados hoje (após fechamento): [tickers ou "nenhum"]
Resultados amanhã: [tickers ou "nenhum"]

--- BLOQUEIOS DE ENTRADA ---
[tabela em texto: TICKER | data | N du | status]
```

**Mensagem 2 — Carteira + Watchlist:**
```
--- CARTEIRA ATIVA ---
[Se em caixa: "Carteira em caixa"]
[Para cada posição:]
TICKER | Entrada: R$ X | Atual: R$ X | P&L: X% (R$ X)
Dist. stop: X% | Dist. target: X% | Status: [dentro do plano / atenção]

--- WATCHLIST — SETUPS MADUROS ---

SETUP PRONTO: [N ou "Nenhum setup hoje"]
[Para cada setup:]
[TICKER] — [tese 1-2 linhas]
Gatilho: R$ XX | Stop: R$ XX (-X%) | Target: R$ XX (+X%) | R:R X:1
Sizing: X% do capital (R$ XXX)

AGUARDANDO CONFIRMAÇÃO:
[Para cada: TICKER — o que falta]

CANDIDATOS POS-EVENTO:
[Para cada: TICKER — tese válida. Desbloqueado em DD/MM após resultado. Verificar em DD/MM+1]
```

**Mensagem 3 — Riscos + Recomendação + Alertas:**
```
--- ATENÇÃO DO DIA ---
[lista de eventos, horários, posições em zona crítica]

--- RECOMENDAÇÃO GERAL ---
[1-2 linhas: operar / observar / reduzir]

[Se houver alerta de viés:]
AVISO VIES: [mensagem operacional]

---
Watchlist: X ativos atualizados na planilha ST-IBOV
```

**12.2 Envie as 3 mensagens em sequência via Composio:**

```
tool_slug: TELEGRAM_SEND_MESSAGE
arguments:
  chat_id: "174497467"
  text: [Mensagem 1]

tool_slug: TELEGRAM_SEND_MESSAGE
arguments:
  chat_id: "174497467"
  text: [Mensagem 2]

tool_slug: TELEGRAM_SEND_MESSAGE
arguments:
  chat_id: "174497467"
  text: [Mensagem 3]
```

As 3 mensagens podem ser enviadas em sequência direta — não há dependência entre elas além da ordem. Se uma falhar, continue com as seguintes e logue o erro.

**12.3 Confirme** com uma linha no final do output do Cowork:
> `📱 Briefing completo enviado ao Telegram (3 mensagens)`

Se o Composio falhar em todas as 3, logue o erro mas **não impeça a entrega do briefing no Cowork**. O Telegram é espelho, não canal primário.

## 3. Output template (estrutura obrigatória)

```markdown
# Briefing pré-mercado · [DD/MM/YYYY]

## Cenário macro

**Brasil:** [3-5 linhas]
**EUA:** [3-5 linhas]
**Commodities:** [2-3 linhas]

## Calendário do dia

- [Evento 1 — hora]
- [Evento 2 — hora]

**Resultados hoje (após fechamento):** [tickers ou "nenhum"]
**Resultados amanhã:** [tickers ou "nenhum"]

## Carteira ativa

| Ticker | Entrada | Atual | P&L | Dist. Stop | Dist. Target | Status |
|---|---|---|---|---|---|---|
| ... | ... | ... | ... | ... | ... | ... |

## Watchlist — setups maduros

### Setup pronto

**[TICKER]** — [tese em 1-2 linhas]
- Gatilho: R$ XX,XX
- Stop: R$ XX,XX (-X,X%)
- Target: R$ XX,XX (+X,X%) → R:R X,X:1
- Sizing: X,X% do capital (R$ XXX) [se > 15%, usar teto de 15%]

### Aguardando confirmação

- **[TICKER]** — [o que falta]

## Atenção do dia

- [item 1]

## Recomendação geral

[1-2 linhas: dia de operar / dia de observar / dia de reduzir exposição]

---
✅ Watchlist atualizada: X ativos gravados na planilha ST-IBOV
📱 Briefing completo enviado ao Telegram (3 mensagens)
*Fontes consultadas: [lista]*
```

## 4. Casos especiais

### Sem setup hoje
Se nenhum ativo passa nos critérios, diga abertamente. Não invente oportunidade. Em mercado adverso, recomendar caixa é a tese correta. O Passo 11 ainda roda para gravar os resultados negativos.

### Mercado em crash ou disparada anômala
Se IBOV abre com gap > 2%, avise que é dia anômalo, recomende não operar até cenário se acomodar.

### Dados conflitantes ou indisponíveis
Se duas fontes divergem, cite as duas. Se dado crítico está indisponível, marque "dado indisponível". **Não invente número.**

## 5. Anti-patterns (NÃO faça)

- ❌ Não invente setup pra agradar. Se não tem, não tem.
- ❌ Não recomende sem sizing completo (% e R$).
- ❌ Não normalize R:R abaixo de 2,5:1. Se não fecha com target realista, descarte.
- ❌ Não aplique filtros fundamentalistas no universo. Fundamentos são Onda 3, não portão de universo.
- ❌ Não ignore viés documentado em memory.
- ❌ Não comece pedindo confirmação. Execute.
- ❌ Não omita o Passo 11. Gravar na Watchlist fecha o loop de automação do sistema.
- ❌ Não avance ativo para Onda 2 sem verificar data de resultado. Descobrir o bloqueio na Onda 3 é desperdício de análise e risco de erro operacional.
- ❌ Não use teto de 40% para sizing. O teto por nome é **15%** (v2.3). Usar 40% viola regra inviolável de concentração.
- ❌ Não omita `value_input_option: "USER_ENTERED"` nas chamadas Composio. A chamada falha silenciosamente sem esse campo.
- ❌ Não omita o Passo 12. O Telegram é o canal de consulta do operador durante o pregão — enviar apenas resumo ou nada quebra o fluxo de informação no celular.
- ❌ Não use parse_mode no Telegram. MarkdownV2 exige escaping de `.`, `-`, `(`, `)` e outros — causa erro 400. Texto simples com emojis funciona sem restrições.

## 6. Output template — adições v1.4

No bloco do calendário, incluir seção de bloqueios:

```markdown
## Calendário do dia

- [Evento 1 — hora]

**Resultados hoje (após fechamento):** [tickers ou "nenhum"]
**Resultados amanhã:** [tickers ou "nenhum"]

**Bloqueios de entrada — próximos 10 dias úteis:**
| Ticker | Data resultado | Dias úteis | Status |
|---|---|---|---|
| ITUB4 | 05/05 | 3 du | 🔴 Bloqueado |
| PETR4 | 11/05 | 7 du | 🟢 Livre |
```

Candidatos pré-validados mas bloqueados devem aparecer numa seção "Candidatos pós-evento":

```markdown
### Candidatos pós-evento

- **[TICKER]** — tese válida, setup aguardando. Desbloqueado em [DD/MM] após divulgação do resultado. Verificar no briefing de [DD/MM+1].
```

## 7. Tempo e expectativa

- **Tempo médio:** 12-20 minutos (busca earnings + várias buscas web + update Composio)
- **Idioma:** sempre português brasileiro, direto
- **Atualização da memória:** após o briefing, se houver mudança no regime de mercado ou novo viés, atualizar memory

---

**Versão:** 1.6
**Data:** 30/04/2026

## Changelog v1.4 → v1.5

- **Passo 12 adicionado:** envio do briefing completo ao Telegram em 3 mensagens sequenciais (Macro/Calendário/Bloqueios · Carteira/Watchlist · Riscos/Recomendação/Alertas). O Telegram passa a ser espelho fiel do Cowork, não digest reduzido. chat_id operador: `174497467`, bot: @sherlock_finance_bot.
- **Output template:** adicionada linha de confirmação `📱 Briefing completo enviado ao Telegram (3 mensagens)`.
- **Anti-patterns:** 2 novos itens (não omitir Passo 12; não usar parse_mode no Telegram).
- **Bug corrigido:** output template ainda referenciava "teto de 40%" no sizing — corrigido para **15%** (v2.3).
- **Descrição YAML:** atualizada de "11 passos" para "12 passos" (mantida dentro de 1024 chars).

## Changelog v1.3 → v1.4

- **Passo 5 expandido:** novo sub-passo 5.1 (mapa de bloqueios de earnings para 10 dias úteis) e 5.2 (declaração explícita no output antes do screening). A busca de earnings era mencionada mas não estruturada — agora é obrigatória e anterior às Ondas.
- **Passo 7, Onda 2:** filtro de bloqueio por earnings passa a ser o **primeiro** critério da Onda 2, antes de qualquer análise técnica. Elimina desperdício de análise em ativos bloqueados.
- **Passo 8, Sizing:** teto corrigido de 40% para **15%** por nome, alinhando com v2.3 das Project Instructions.
- **Passo 11.3:** adicionado `value_input_option: "USER_ENTERED"` como campo obrigatório em todas as chamadas GOOGLESHEETS_VALUES_UPDATE (sem esse campo, a chamada falha).
- **Anti-patterns:** 3 novos itens adicionados (earnings sem verificar, teto 40%, value_input_option).
- **Output template:** nova seção "Bloqueios de entrada" e "Candidatos pós-evento".

---

**Versão:** 1.3
**Data:** abril/2026

**Changelog v1.2 → v1.3:**
- Adicionado **Passo 11**: gravação automática dos resultados do screening na Watchlist via Composio
- Passo 6 (carteira): fonte atualizada de Drive MCP para Composio (GOOGLESHEETS_VALUES_GET) — mais confiável
- Watchlist expandida de 20 para 40 ativos na planilha (cobertura de telecom, alimentos, construção, aeronáutica, mobilidade, energia)
- Anti-pattern adicionado: não omitir Passo 11
- Output template: adicionada linha de confirmação `✅ Watchlist atualizada`
## Changelog v1.5 → v1.6

**Migração para Estratégia v2.0 (revisão 30/04/2026):**
- Onda 1: MA50 obrigatória; MA200 passa a ser contexto (não eliminatório)
- Onda 1: FR 20d passa a ser o filtro ativo; FR 60d passa a ser contexto de momentum
- Onda 2: gap-de-resultado positivo acima de resistência adicionado como tipo válido de setup
- Onda 3: fundamentos — mínimo de 1-de-3 (antes 2-de-3); thresholds ajustados (ROIC > 8%, DL/EBITDA < 4x genérico)
- Onda 3 e Passo 8: R:R mínimo reduzido de 3,5:1 para 2,5:1
- Coluna G do write-back renomeada de "FR 60d" para "FR 20d vs IBOV"
- Gestão de risco (sizing, teto, stop, drawdown, bloqueio 5du): inalterada