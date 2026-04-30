---
name: leitura-agenda-semana
description: "Gera leitura prospectiva da agenda macro/corporativa da próxima semana pra swing trade no Ibovespa. Ative SEMPRE que o operador pedir preparo de semana ou leitura da agenda, mesmo casualmente. Triggers: 'agenda da semana', 'agenda macro', 'leitura da agenda', 'o que vem essa semana', 'preparar a semana', 'calendário macro', 'semana que vem', 'eventos da semana' e variações. Workflow de 8 passos: eventos macro Brasil (Copom, IPCA, BC), EUA (FOMC, payroll, CPI), China/Europa pra commodities, calendário corporativo (balanços do universo, AGOs), commodities (OPEC, inventários, geopolítica), MAPEAMENTO DE SENSIBILIDADE SETORIAL ao evento da semana, tese semanal preliminar, cenários alternativos. Tom prospectivo, NÃO opinativo. Flaga Super Quarta, feriados, viradas de IBOV. Cita fontes. Interprete pedidos breves pra cima.\""
---

# Leitura de Agenda Semanal — Swing Trade IBOV

Esta skill gera a leitura prospectiva da agenda da próxima semana operacional. Não é briefing diário (que é tático e recomenda ações) — é a visão de alto nível que prepara o terreno: o que vai acontecer, quando, e como isso afeta as decisões da semana.

## Quando ativar

Ative SEMPRE quando reconhecer pedido de leitura prospectiva da semana:

- "agenda da semana"
- "agenda macro"
- "agenda da próxima semana"
- "leitura da agenda"
- "o que vem essa semana"
- "o que vai acontecer na semana"
- "preparar a semana"
- "review da semana que vem"
- "calendário macro semanal"
- "semana que vem"
- "eventos da semana"
- "o que tem na agenda"

Também ativa automaticamente quando disparada via Cloud Routine aos domingos às 18h.

## O que ESTA skill cobre

- Eventos macroeconômicos previstos (Brasil, EUA, China, Europa)
- Calendário corporativo (balanços, AGOs, atualização de guidance)
- Commodities relevantes (eventos OPEC, inventários, geopolítica)
- Mapeamento de sensibilidade setorial aos eventos da semana e alertas de resultado bloqueante
- Tese semanal preliminar (posições já abertas que estão expostas a eventos)
- Cenários alternativos (impacto se evento X sair de jeito Y)

## O que ESTA skill NÃO cobre

- **Recomendações de operações específicas** → use a skill `briefing-pre-mercado` no dia
- **Análise de ticker individual** → use a skill `analise-oportunidade`
- **Pós-mortem da semana anterior** → use a skill `pos-mortem-semanal`
- **Análise de estrutura de longo prazo** → revisão mensal/trimestral

## Workflow

### Passo 1 — Eventos macro Brasil

Buscar e listar para cada dia da semana operacional:

- **Copom:** se houver reunião na semana, marcar com destaque máximo. Trazer expectativa atual (consenso de mercado), Selic vigente, próximos cortes precificados.
- **IPCA / IPCA-15:** datas e expectativas (importante: IPCA-15 é a "prévia" mensal, sai por volta do dia 24 de cada mês; IPCA cheio sai por volta do dia 10).
- **IBC-Br:** indicador de atividade (mensal).
- **PMI Brasil:** PMI industrial, PMI serviços, PMI composto.
- **Dados fiscais:** arrecadação, resultado primário, dívida pública.
- **Falas relevantes** do Banco Central (Galípolo e diretores), Ministério da Fazenda (Haddad), Casa Civil quando houver tema fiscal.
- **Eventos políticos** com impacto fiscal (votação no Congresso de matéria material, sinalização do Tesouro, leilões de títulos).

Para cada evento: data, hora (se relevante), expectativa do mercado.

**Fontes a citar:**
- Banco Central do Brasil (BCB)
- IBGE
- Tesouro Nacional
- Calendários da Reuters/B3/Money Times

### Passo 2 — Eventos macro EUA

Buscar e listar:

- **FOMC:** se houver reunião na semana, destaque máximo. Trazer Fed Funds Rate atual, dot plot mais recente, expectativa do mercado.
- **Non-farm payroll:** sempre primeira sexta do mês. Expectativa de criação de vagas, taxa de desemprego.
- **CPI / Core CPI:** mensal. Expectativa headline e core.
- **PPI:** mensal.
- **PIB:** trimestral (se aplicável na semana).
- **Vendas no varejo, produção industrial, ISM:** indicadores secundários de atividade.
- **Falas Fed:** Powell (presidente), Williams, Waller, Brainard, e outros membros do FOMC. Destacar se forem em janelas pré-decisão.
- **Risco fiscal/político:** debate de teto de dívida, votação relevante no Congresso, tarifas/comércio com efeito sobre Brasil.

**Fontes a citar:**
- Federal Reserve (FOMC calendar)
- BLS (Bureau of Labor Statistics)
- BEA (Bureau of Economic Analysis)
- Trading Economics, Investing.com

### Passo 3 — Eventos macro China/Europa relevantes

Mais focado, só o que afeta diretamente:

**China:**
- PMI Caixin (manufatura, serviços) — afeta minério/aço/petróleo
- PIB chinês (trimestral)
- Falas do PBOC sobre política monetária
- Dados de produção industrial e crédito
- Eventos políticos relevantes (NPC, política de commodities)

**Europa/BCE:**
- Decisão BCE (se houver na semana)
- HICP (inflação Eurozona)
- PMI manufatura/serviços Eurozona
- Falas Lagarde e membros do conselho

NÃO é necessário detalhar tudo — só o que está marcado pra semana específica.

### Passo 4 — Calendário corporativo (priorizando o universo)

Buscar resultados/eventos de empresas DO UNIVERSO (40 ativos) marcados pra semana:

| Empresa | Ticker | Evento | Data | Hora | O que vigiar |
|---|---|---|---|---|---|

Eventos relevantes:
- Divulgação de resultado trimestral (4T, 1T, 2T, 3T)
- Atualização de guidance
- AGOs
- Anúncios de fusão/aquisição
- Mudanças no conselho/CEO

Empresas FORA do universo mas IBOV:
- Listar APENAS se forem materiais para o setor de algum ativo do universo (ex: balanço de Suzano afeta tese setorial de Klabin)

**Fontes a citar:**
- Calendários de RI das empresas
- B3 (calendário corporativo)
- InvesTalk, Money Times, Valor

### Passo 5 — Commodities

Eventos relevantes pra petróleo e minério (que afetam VALE3, GGBR4, PETR4, PRIO3):

**Petróleo:**
- Reunião OPEC (mensal, geralmente primeiro/último de cada mês)
- Estoques EIA dos EUA (toda quarta-feira, pelo American Petroleum Institute na terça)
- Eventos geopolíticos pendentes (Oriente Médio, Rússia, sanções)
- Decisões de produção de produtores não-OPEC (Brasil, EUA shale)

**Minério de ferro/aço:**
- Dados de produção/estoques China
- Política industrial chinesa (siderurgia, restrições ambientais)
- Demanda do setor imobiliário chinês

**Outras:**
- Soja, milho (afeta agro brasileiro indiretamente)
- Ouro, dólar (afetam fluxo a EM)

**Fontes:**
- EIA (US Energy Information Administration)
- Reuters Commodities
- TradingEconomics

### Passo 6 — Mapeamento de SENSIBILIDADE SETORIAL e alertas de resultado

⭐ Este é o passo crítico, gera valor operacional direto.

**Regra atualizada (v2.3 das Project Instructions):** Eventos macro (Copom, FOMC, CPI EUA, Payroll) NÃO bloqueam novas entradas. O sistema tem stops definidos e sizing disciplinado que gerenciam esse risco. O que fazemos é sinalizar QUAL setor tem maior exposição direta ao evento, para que o operador entre com contexto.

O ÚNICO evento que bloqueia entrada em ticker específico é: **resultado trimestral da própria empresa nos próximos 5 dias úteis**.

**Tabela de sensibilidade setorial por evento:**

| Evento da semana | Setores mais sensíveis no universo | Setores menos afetados |
|---|---|---|
| Copom (decisão Selic) | Bancos (ITUB4, BBAS3, BPAC11, SANB11), Utilities (ELET3, EQTL3, CMIG4, SBSP3, EGIE3, CPFE3), Imóveis/Shoppings (MULT3) | Petróleo (PETR4, PRIO3), Mineração (VALE3), Aeronáutica (EMBR3) |
| FOMC (Fed juros) | Commodities/exportadoras (VALE3, GGBR4, PETR4, PRIO3, KLBN11, SUZB3), Holding (CSAN3) | Varejo doméstico (LREN3, ASAI3), Telecom (VIVT3, TIMS3) |
| CPI EUA / Payroll | Commodities/exportadoras (indireto via dólar), bancos (fluxo de capital) | Serviços domésticos (TOTS3, RDOR3) |
| Balanço de empresa | APENAS o ticker específico e pares diretos do mesmo setor | Restante do universo não afetado |

**Tabela de alertas por dia:**

| Dia | Evento(s) | Sensibilidade setorial | Resultados bloqueantes |
|---|---|---|---|
| Seg DD/MM | [eventos] | [setores mais expostos] | [tickers com resultado ≤5d] |
| Ter DD/MM | | | |
| Qua DD/MM | | | |
| Qui DD/MM | | | |
| Sex DD/MM | | | |

**Interpretação para o operador:**
- Dias com Copom/FOMC: avaliar se o setup do ativo sensível já precifica incerteza adequada
- Ticker com resultado nos próximos 5 dias: BLOQUEADO para nova entrada
- Restante do universo: livre para operar normalmente

### Passo 7 — Tese semanal preliminar

Análise prospectiva das posições ativas e watchlist:

**Posições ativas mais expostas a eventos da semana:**
- Quais posições têm balanço/evento corporativo na semana?
- Quais setores serão diretamente afetados pelos eventos macro previstos?
- Há posição que precise de ajuste preventivo (reduzir, mover stop pra entrada) antes de evento?

**Watchlist preliminar:**
- Ativos do universo que podem entrar em "modo setup pronto" se algum evento se confirmar
- Sinalizar APENAS sem recomendar operação (briefing diário fará a recomendação)

### Passo 8 — Cenários alternativos

Listar 2-3 cenários relevantes e impactos esperados (sem virar oráculo — é só pra preparar a leitura):

**Cenário A:** [Copom mantém Selic]
- Impacto setorial: ...
- Impacto cambial: ...
- Posições da carteira mais afetadas: ...

**Cenário B:** [payroll forte / fraco]
- Impacto em juros longos EUA: ...
- Impacto em fluxo a EM: ...
- Setores Brasil mais sensíveis: ...

**Cenário C:** [evento geopolítico de petróleo]
- Impacto em PETR4/PRIO3: ...

Cenários servem pra calibrar leitura, não pra apostar antecipadamente.

## Output template

```markdown
# Agenda da Semana — DD/MM a DD/MM/AAAA

## Resumo da semana

[2-3 linhas: dominância da semana — Super Quarta? semana de payroll? balanços concentrados? semana neutra?]

## Eventos macro Brasil

| Dia | Hora | Evento | Expectativa |
|---|---|---|---|
| ... |

## Eventos macro EUA

| Dia | Hora | Evento | Expectativa |
|---|---|---|---|
| ... |

## Eventos macro China/Europa

[Listar apenas o que está marcado pra semana e é relevante]

## Calendário corporativo

### Empresas DO universo

| Empresa | Ticker | Evento | Data | O que vigiar |
|---|---|---|---|---|

### Empresas fora do universo (relevantes setorialmente)
[Se houver]

## Commodities

### Petróleo
[Eventos da semana + preço atual]

### Minério/aço
[Eventos da semana]

## ⭐ Sensibilidade setorial e alertas de resultado

### Tabela por evento da semana

| Evento da semana | Setores mais sensíveis | Setores menos afetados |
|---|---|---|
| [evento] | [setores] | [setores] |

### Alertas por dia

| Dia | Evento(s) | Sensibilidade setorial | Resultados bloqueantes |
|---|---|---|---|
| Seg DD/MM | | | |
| Ter DD/MM | | | |
| Qua DD/MM | | | |
| Qui DD/MM | | | |
| Sex DD/MM | | | |

[Resumo: tickers bloqueados por resultado na semana (se houver). Restante do universo livre para operar.]

## Tese semanal preliminar

### Posições ativas mais expostas
[Lista]

### Watchlist (sinal preliminar)
[Ativos a vigiar — sem recomendação operacional]

## Cenários alternativos

### Cenário A: [descrição]
- Impacto: ...

### Cenário B: [descrição]
- Impacto: ...

### Cenário C (se relevante): [descrição]
- Impacto: ...

## Atenção especial

[Apenas se aplicável: feriados, virada de carteira IBOV, Super Quarta, etc.]

---

**Próximo briefing pré-mercado:** segunda DD/MM às 06h45.
**Fontes consultadas:** [listar 3-5 fontes principais usadas]
```

## Casos especiais

### Super Quarta (Copom + FOMC simultâneos)
Flagar com destaque máximo no resumo da semana. Os setores mais sensíveis (bancos, utilities, commodities exportadoras) terão exposição dupla ao evento. Volatilidade tende a ser alta. O briefing de segunda e terça deve sinalizar essa exposição para o operador decidir se quer entrar em setores sensíveis antes do evento. Posições já abertas: revisar stops para garantir folga adequada. Setores menos correlacionados (saúde, tech, varejo doméstico) permanecem operáveis normalmente.

### Semana com feriado nacional
- Ajustar a contagem de "dias úteis" excluindo o feriado
- Alertar se o feriado cai antes/depois de evento (efeito de gap)
- Lembrar que volume tende a ser menor em semana de feriado, podendo causar movimentos exagerados em ativos menos líquidos

### Virada de carteira IBOV (janeiro, maio, setembro)
Em semanas em que entra a nova carteira do Ibovespa:
- Listar as inclusões e exclusões confirmadas
- Avaliar se algum ativo do universo está saindo (precisa sair do universo automaticamente)
- Sinalizar que pode haver volatilidade pelas movimentações de fundos passivos

### Semana com balanços concentrados (setor inteiro reportando)
Se mais de 2 ativos do mesmo setor reportam na mesma semana:
- Tratar a semana como "evento setorial"
- Bloquear novas entradas nos tickers específicos com resultado em ≤ 5 dias úteis
- Posições ativas nos tickers bloqueados: avaliar redução preventiva ou stop ajustado
- Demais ativos do setor: podem operar normalmente, mas sinalizar correlação no briefing

### Início ou final de mês com volume de eventos macro
Início de mês concentra: Copom (geralmente entre dias 5-10 ou 25-30, dependendo do calendário), payroll (primeira sexta), PMIs, balanços do trimestre anterior. Calendário muito carregado = sinalizar sensibilidade setorial ampla; verificar quais tickers específicos têm resultado bloqueante.

### Semana sem eventos relevantes (rara mas possível)
Marcar com clareza: "semana sem catalisador macro relevante. Movimento será dominado por fluxo, fatores técnicos e notícias pontuais. Foco em posições já abertas e setups técnicos."

### Operador pede leitura no meio da semana (ex: terça)
OK. A skill funciona. Apenas marcar: "leitura prospectiva — semana já em curso a partir de [dia atual]". Cobrir só o que ainda falta acontecer.

## Anti-patterns

- **NUNCA inventar evento.** Sempre buscar via web search e citar fonte. Se não conseguir confirmar, dizer explicitamente "não consegui confirmar via fontes — verificar manualmente".
- **NÃO fazer recomendação operacional** ("compre X" / "venda Y"). Isso é função do briefing diário. A leitura semanal é prospectiva, não tática.
- **NÃO confundir agenda macro com tese.** Listar eventos não é dizer "vai cair / vai subir". É dizer "ATENÇÃO, isso vai acontecer, prepare-se".
- **NÃO exagerar em detalhe.** O operador precisa de visão clara, não de relatório de economista de 20 páginas. Foco em o que pode mudar a tese ou bloquear operação.
- **NÃO citar evento que NÃO afeta o universo.** Dado de inflação da Argentina não importa pra IBOV. Filtrar pelo que tem efeito real.
- **NÃO confundir sensibilidade setorial com bloqueio total.** O único bloqueio real é resultado da própria empresa. Sinalizar contexto ao operador, não decidir por ele.
- **NÃO virar profecia.** Cenários alternativos são pra calibrar leitura, não pra apostar. "Se X acontecer, espere Y" é leitura. "Vai acontecer X, então faça Y" é palpite. A skill faz leitura, não palpite.

## Conexões com outras skills

- **briefing-pre-mercado:** a leitura semanal alimenta o briefing de segunda. O briefing usa o mapeamento de sensibilidade setorial pra contextualizar recomendações.
- **pos-mortem-semanal:** os ajustes propostos no pós-mortem podem mudar a leitura semanal (ex: "não operar X setor por enquanto" vai aparecer no preâmbulo).
- **analise-oportunidade:** se a leitura semanal sinalizar ativo do universo digno de deep-dive, recomendar rodar `analise-oportunidade [TICKER]` no dia.
- **revisao-mensal:** fim de mês geralmente coincide com semana cheia de balanços do trimestre anterior — a leitura semanal deve flagar isso.

---

**Versão:** 1.1
**Data:** abril/2026

**Changelog:**

v1.0 → v1.1:
- Regra de bloqueio macro removida (alinhamento com Project Instructions v2.3). Passo 6 reescrito de "Dias Bloqueados" para "Sensibilidade Setorial e alertas de resultado".
- Único bloqueio real mantido: resultado da empresa em ≤5 dias úteis por ticker.
- Universo atualizado de 20 para 40 ativos no Passo 4.
- Super Quarta: reescrita de bloqueio total para contexto de exposição setorial.
- Output template atualizado: seção "Dias bloqueados" substituída por "Sensibilidade setorial e alertas de resultado".
- Caso especial "Semana com balanços concentrados" atualizado: bloqueio passa a ser por ticker com resultado bloqueante, não por setor inteiro.
- Anti-pattern atualizado: "não confundir sensibilidade setorial com bloqueio total" substitui regra dos 5 dias pré-evento macro.
- Conexão com briefing-pre-mercado atualizada para refletir nova lógica.
- Descrição no frontmatter atualizada: "MAPEAMENTO DE SENSIBILIDADE SETORIAL" substitui "MAPEAMENTO DE DIAS BLOQUEADOS".
