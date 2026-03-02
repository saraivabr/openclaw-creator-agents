# Manual de Aplicacao — OpenClaw Creator Agents

Guia pratico passo-a-passo para colocar os 15 agentes no ar e operando.

Nao e um manual teorico. E um "faz isso, depois isso, depois isso" ate tudo funcionar.

---

## Indice

1. [Pre-requisitos](#1-pre-requisitos)
2. [Instalacao do OpenClaw](#2-instalacao-do-openclaw)
3. [Instalacao dos Agentes](#3-instalacao-dos-agentes)
4. [Personalizacao — Adaptar pro seu negocio](#4-personalizacao)
5. [Conectar o WhatsApp](#5-conectar-o-whatsapp)
6. [Criar os Grupos e Pegar os IDs](#6-criar-os-grupos-e-pegar-os-ids)
7. [Configurar os Bindings](#7-configurar-os-bindings)
8. [Subir o Gateway e Testar](#8-subir-o-gateway-e-testar)
9. [Como Usar no Dia-a-Dia](#9-como-usar-no-dia-a-dia)
10. [Fluxos Praticos — Situacoes Reais](#10-fluxos-praticos)
11. [Customizar Agentes](#11-customizar-agentes)
12. [Escalar — Adicionar Novos Agentes](#12-escalar)
13. [Manutencao e Backup](#13-manutencao-e-backup)
14. [Troubleshooting](#14-troubleshooting)
15. [Custos e Otimizacao](#15-custos-e-otimizacao)

---

## 1. Pre-requisitos

**Maquina:**
- macOS, Linux ou Windows (WSL)
- Node.js 22+ (`node --version` pra verificar)
- 8GB RAM minimo (recomendado 16GB se rodar muitos agentes simultaneos)
- SSD (a memoria vetorial e indexacao dependem de disco rapido)

**Contas:**
- Chave de API da Anthropic (https://console.anthropic.com)
- WhatsApp com numero dedicado (pode ser seu pessoal, mas recomenda-se um numero separado)
- Opcional: conta OpenAI, Google, ou outro provedor como fallback

**Se nao tiver Node.js 22+:**
```bash
# macOS com Homebrew
brew install node@22

# Ou use nvm
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.3/install.sh | bash
nvm install 22
nvm use 22
```

---

## 2. Instalacao do OpenClaw

```bash
# Instalar
npm install -g openclaw@latest

# Verificar
openclaw --version

# Setup inicial (wizard interativo)
openclaw onboard --install-daemon
```

O wizard vai perguntar:
1. **Provedor de IA** — Escolha "anthropic" e cole sua API key
2. **Modo** — Escolha "local"
3. **Gateway** — Aceite a porta padrao (18789)

Se preferir setup nao-interativo:
```bash
openclaw setup --workspace ~/.openclaw/workspace --non-interactive
openclaw models auth add --provider anthropic
# Cole sua API key quando pedir
```

---

## 3. Instalacao dos Agentes

```bash
# Clone o repositorio
git clone https://github.com/saraivabr/openclaw-creator-agents.git
cd openclaw-creator-agents

# De permissao e rode o setup
chmod +x setup.sh
./setup.sh
```

**O que o setup.sh faz:**
- Copia os 15 workspaces pra `~/.openclaw/workspace-[agente]/`
- Cria os diretorios de estado em `~/.openclaw/agents/[agente]/`
- Copia o `openclaw.json.template` se nao existir config

**Se preferir fazer manualmente:**
```bash
# Copiar workspaces
for agent in main bdr sdr closer cs financeiro juridico admin rh conteudo redator design comunidade trafego lancamento; do
  cp -r workspaces/$agent ~/.openclaw/workspace-$agent
  mkdir -p ~/.openclaw/workspace-$agent/memory
  mkdir -p ~/.openclaw/workspace-$agent/skills
  mkdir -p ~/.openclaw/agents/$agent/agent
done

# Copiar config
cp openclaw.json.template ~/.openclaw/openclaw.json
```

---

## 4. Personalizacao

Antes de ligar qualquer coisa, voce precisa adaptar os agentes pro SEU negocio.

### 4.1 Editar o USER.md (OBRIGATORIO)

O `USER.md` diz aos agentes quem voce e e o que sua empresa faz. Edite UM e copie pra todos:

```bash
# Edite o principal
nano ~/.openclaw/workspace-main/USER.md
```

Preencha:
```markdown
# User

## Identity
- Name: Seu Nome
- Preferred name: Como quer ser chamado
- Language: pt-BR
- Timezone: America/Sao_Paulo
- WhatsApp: +55XXXXXXXXXXX
- Role: Sua funcao (Fundador, CEO, etc)

## Preferences
- Como voce gosta de receber informacao
- Bullet points ou texto corrido?
- Formal ou informal?
- Detalhista ou direto ao ponto?

## Seu Negocio
- O que faz: [descreva]
- Produtos: [cursos, mentorias, etc]
- Servicos: [consultoria, etc]
- Publico: [pra quem voce vende]
- Stack: [ferramentas que usa]
- Canais: [onde publica conteudo]
```

Depois copie pra todos os workspaces:
```bash
for agent in bdr sdr closer cs financeiro juridico admin rh conteudo redator design comunidade trafego lancamento; do
  cp ~/.openclaw/workspace-main/USER.md ~/.openclaw/workspace-$agent/USER.md
done
```

### 4.2 Ajustar o SOUL.md de cada agente (RECOMENDADO)

O `SOUL.md` define a personalidade. Os templates ja vem prontos, mas ajuste o que for especifico do seu negocio:

**Prioridade de edicao (comece por estes):**

1. **main** — E o mais importante. Ajuste o contexto do seu negocio, produtos, processos.
2. **conteudo** — Ajuste os pilares de conteudo em `PILARES.md` e o tom da marca.
3. **closer** — Ajuste seus produtos, precos e regras de desconto.
4. **cs** — Ajuste o processo de onboarding dos seus alunos/clientes.
5. **redator** — Ajuste o tom de voz e formatos que voce mais usa.

**Os outros podem ficar com o template padrao** e voce ajusta conforme a necessidade.

### 4.3 Ajustar arquivos de conhecimento especifico

Cada agente tem um arquivo extra com conhecimento da area:

| Agente | Arquivo | O que editar |
|--------|---------|-------------|
| conteudo | `PILARES.md` | Seus pilares de conteudo reais |
| redator | `FORMATOS.md` | Formatos que voce mais usa, hooks que funcionam |
| design | `BRANDGUIDE.md` | Suas cores, fontes, estilo visual |
| trafego | `CAMPANHAS.md` | Metricas de referencia do seu nicho |
| lancamento | `PLAYBOOKS.md` | Seu modelo de lancamento preferido |
| closer | `COMUNICACAO.md` | IDs dos grupos para comunicacao entre setores |

### 4.4 Editar o openclaw.json

```bash
nano ~/.openclaw/openclaw.json
```

**O que mudar:**

1. **Seu numero no binding do main:**
```json
{
  "agentId": "main",
  "match": {
    "channel": "whatsapp",
    "peer": { "kind": "direct", "id": "+55SEU_NUMERO" }
  }
}
```

2. **Modelo primario** (se quiser trocar):
```json
"defaults": {
  "model": {
    "primary": "anthropic/claude-sonnet-4-5"
  }
}
```

3. **IDs dos grupos** (vamos pegar na etapa 6)

---

## 5. Conectar o WhatsApp

```bash
# Adicionar canal WhatsApp
openclaw channels add --channel whatsapp

# Parear (escanear QR code)
openclaw channels login --channel whatsapp
```

Vai aparecer um QR code no terminal. Escaneie com o WhatsApp:
1. Abra WhatsApp no celular
2. Configuracoes → Aparelhos conectados → Conectar aparelho
3. Escaneie o QR code

**Verificar conexao:**
```bash
openclaw channels status --channel whatsapp
```

Deve mostrar `connected`.

**DICA:** Use um numero dedicado pro bot, nao o seu pessoal. Se usar o pessoal, TODAS as mensagens passam pelo OpenClaw (o BDR e fallback e pega tudo).

---

## 6. Criar os Grupos e Pegar os IDs

### 6.1 Criar os grupos no WhatsApp

Crie um grupo pra cada setor que voce quer ativo. **Nao precisa criar todos de uma vez** — comece com os essenciais:

**Essenciais (comece com estes):**
- Grupo "Main" ou "Comando" (DM direto, nao precisa de grupo)
- Grupo "Conteudo"
- Grupo "Vendas" (Closer)
- Grupo "CS / Suporte"

**Quando precisar:**
- Grupo "Admin"
- Grupo "Financeiro"
- Grupo "RH"

**Opcionais (agentes novos):**
- Grupo "Redator"
- Grupo "Designer"
- Grupo "Comunidade"
- Grupo "Trafego"
- Grupo "Lancamento"

**Em cada grupo:**
1. Crie o grupo no WhatsApp
2. Adicione o numero do bot como participante
3. Opcional: adicione outras pessoas da equipe

### 6.2 Descobrir os IDs dos grupos

Inicie o gateway e monitore os logs:

```bash
# Terminal 1 — inicie o gateway
openclaw gateway

# Terminal 2 — monitore os logs
openclaw logs --follow
```

Agora mande uma mensagem em cada grupo. Nos logs vai aparecer algo como:
```
peer: { kind: 'group', id: '120363XXXXXXXXX@g.us' }
```

Anote o ID de cada grupo.

**Metodo alternativo:**
```bash
openclaw channels status --channel whatsapp --deep
```

Isso lista os grupos visiveis com seus IDs.

### 6.3 Anotar os IDs

Faca uma lista:
```
Conteudo:   120363XXXXXXXXX@g.us
Vendas:     120363YYYYYYYYY@g.us
CS:         120363ZZZZZZZZZ@g.us
Admin:      120363AAAAAAAAA@g.us
Financeiro: 120363BBBBBBBBB@g.us
RH:         120363CCCCCCCCC@g.us
```

---

## 7. Configurar os Bindings

Agora conecte cada grupo ao agente certo. Edite o `openclaw.json`:

```bash
nano ~/.openclaw/openclaw.json
```

Na secao `"bindings"`, substitua os IDs placeholder:

```json
"bindings": [
  {
    "agentId": "main",
    "match": {
      "channel": "whatsapp",
      "peer": { "kind": "direct", "id": "+55SEU_NUMERO" }
    }
  },
  {
    "agentId": "cs",
    "match": {
      "channel": "whatsapp",
      "peer": { "kind": "group", "id": "ID_DO_GRUPO_CS@g.us" }
    }
  },
  {
    "agentId": "conteudo",
    "match": {
      "channel": "whatsapp",
      "peer": { "kind": "group", "id": "ID_DO_GRUPO_CONTEUDO@g.us" }
    }
  },
  {
    "agentId": "closer",
    "match": {
      "channel": "whatsapp",
      "peer": { "kind": "group", "id": "ID_DO_GRUPO_VENDAS@g.us" }
    }
  },
  {
    "agentId": "bdr",
    "match": {
      "channel": "whatsapp"
    }
  }
]
```

**IMPORTANTE — Ordem dos bindings:**
- Bindings mais especificos PRIMEIRO (grupos com ID)
- O fallback (BDR sem ID) SEMPRE por ultimo
- O mais especifico vence: se uma mensagem bate em dois bindings, o mais especifico ganha

**Adicione os IDs dos grupos na allowlist tambem:**
```json
"channels": {
  "whatsapp": {
    "groupPolicy": "allowlist",
    "allowFrom": [
      "ID_DO_GRUPO_CS@g.us",
      "ID_DO_GRUPO_CONTEUDO@g.us",
      "ID_DO_GRUPO_VENDAS@g.us"
    ]
  }
}
```

---

## 8. Subir o Gateway e Testar

```bash
# Iniciar o gateway
openclaw gateway

# Ou como servico (roda em background)
openclaw gateway start
```

### Testar cada agente

**Teste via linha de comando (sem WhatsApp):**
```bash
# Testar o Main
openclaw agent --message "Quem sou eu e o que minha empresa faz?" --local

# Testar o Redator
openclaw agent --message "Escreva um script de Reels de 30s sobre IA para iniciantes" --local
```

**Teste via WhatsApp:**

1. Mande uma mensagem no DM do bot → deve responder como **Main**
2. Mande uma mensagem no grupo Conteudo → deve responder como **Conteudo**
3. Mande uma mensagem no grupo Vendas → deve responder como **Closer**

**Se nao responder:**
```bash
# Verificar saude
openclaw doctor --deep

# Verificar bindings
openclaw agents list --bindings

# Ver logs em tempo real
openclaw logs --follow
```

### Verificacao final

```bash
# Status completo
openclaw status --all

# Listar todos os agentes
openclaw agents list

# Checar canais
openclaw channels status --probe
```

---

## 9. Como Usar no Dia-a-Dia

### 9.1 Comandos do dia-a-dia

**Iniciar/parar:**
```bash
openclaw gateway start      # Ligar
openclaw gateway stop       # Desligar
openclaw gateway restart    # Reiniciar (apos mudar config)
```

**Monitorar:**
```bash
openclaw logs --follow      # Logs em tempo real
openclaw status --all       # Status geral
openclaw health             # Saude do sistema
```

**Enviar mensagem manual:**
```bash
# Pro grupo de conteudo
openclaw message send \
  --channel whatsapp \
  --peer-kind group \
  --peer-id "ID_GRUPO@g.us" \
  --message "Preciso de 3 ideias de Reels sobre IA para essa semana"
```

**Broadcast pra todos os setores:**
```bash
bash scripts/broadcast.sh "[ATUALIZACAO] Novo curso lancando sexta. Todos os setores preparem-se." all
```

### 9.2 Interagir com os agentes pelo WhatsApp

Cada grupo e o "escritorio" de um agente. Voce fala com ele como falaria com um funcionario:

**No grupo Conteudo:**
> "Preciso do calendario editorial da proxima semana"
> "O Reels sobre ChatGPT bombou, quero mais 3 nesse estilo"
> "Analisa as metricas da semana e me diz o que funcionou"

**No grupo Vendas (Closer):**
> "O lead Joao da empresa X tem interesse em mentoria, liga pra ele"
> "Qual o ticket medio do mes?"
> "Prepara uma proposta pra consultoria de 3 meses"

**No DM (Main):**
> "Quero lancar um curso novo sobre automacao com IA. Orquestra tudo."
> "Me da um resumo de todos os setores"
> "Manda pro Financeiro verificar as cobranças pendentes"

### 9.3 Fluxo de trabalho tipico

**Manha:**
1. Abra o DM com o Main
2. Pergunte: "O que temos pra hoje?"
3. O Main consulta a memoria e responde com tarefas pendentes

**Durante o dia:**
4. Mande briefings nos grupos conforme a necessidade
5. Os agentes respondem e executam

**Noite:**
6. Pergunte ao Main: "Resumo do dia"

---

## 10. Fluxos Praticos

### Fluxo 1: Criar um video pro YouTube

```
VOCE → grupo Conteudo:
"Quero fazer um video sobre as 5 melhores ferramentas de IA de 2026"

CONTEUDO responde:
- Formato sugerido, duracao, pilar
- Pede pro Redator escrever o roteiro

VOCE → grupo Conteudo (ou grupo Redator se tiver):
"@redator escreve o roteiro completo"

REDATOR entrega:
- Roteiro com hook, conteudo, CTA
- Sugestao de thumbnail
- Descricao e tags

VOCE → grupo Designer (ou grupo Conteudo):
"@designer faz o brief da thumbnail"

DESIGNER entrega:
- Brief detalhado da thumbnail
- Variacao A/B
```

### Fluxo 2: Lancar um curso

```
VOCE → DM Main:
"Quero lancar o curso de Automacao com IA daqui 30 dias. Orquestra tudo."

MAIN coordena:
- Manda briefing pro Lancamento
- Lancamento cria timeline completa e delega:
  - Redator: copies de email, pagina de vendas
  - Designer: criativos de anuncio, pagina
  - Trafego: campanhas de captacao
  - Comunidade: aquecimento organico
  - CS: preparar onboarding
  - Financeiro: links de pagamento

Cada setor executa e reporta no seu grupo.
```

### Fluxo 3: Lead entrou pelo WhatsApp

```
DESCONHECIDO manda DM pro bot:
"Oi, vi seu video sobre IA e quero saber mais"

BDR (fallback) responde:
- Faz primeiro contato
- Qualifica basicamente (BANT)
- Se qualificado → registra na memoria e alerta o SDR

SDR (quando acionado):
- Faz discovery profundo
- Mapeia dor, orcamento, timeline
- Prepara briefing pro Closer

CLOSER (quando acionado):
- Apresenta oferta personalizada
- Trata objecoes
- Fecha venda
- Avisa CS e Financeiro
```

### Fluxo 4: Aluno com problema

```
ALUNO no grupo de suporte ou DM:
"Nao consigo acessar o modulo 3 do curso"

CS responde:
- Pede detalhes
- Guia passo-a-passo
- Se problema de pagamento → direciona pro Financeiro
- Se bug tecnico → escala pro Main/Fellipe
```

### Fluxo 5: Rodar anuncios

```
VOCE → grupo Trafego (ou DM Main):
"Quero rodar anuncios pro lead magnet do ebook de IA. Orcamento R$100/dia."

TRAFEGO responde:
- Estrutura da campanha (topo, meio, fundo)
- Publicos sugeridos
- Copies de anuncio (ou pede pro Redator)
- Brief de criativo (ou pede pro Designer)
- Metricas de referencia
- Checklist pre-lancamento
```

---

## 11. Customizar Agentes

### Mudar a personalidade

Edite o `SOUL.md` do workspace:
```bash
nano ~/.openclaw/workspace-redator/SOUL.md
```

Depois reinicie o gateway:
```bash
openclaw gateway restart
```

### Mudar o modelo de um agente

No `openclaw.json`, no objeto do agente:
```json
{
  "id": "redator",
  "model": {
    "primary": "anthropic/claude-opus-4-6"
  }
}
```

**Quando usar Opus vs Sonnet:**
- **Opus** (mais caro, mais capaz): Main, Closer, Redator, Conteudo, Lancamento, Juridico
- **Sonnet** (mais barato, rapido): BDR, SDR, CS, Admin, RH, Financeiro, Design, Comunidade, Trafego

### Adicionar conhecimento especifico

Crie um arquivo `.md` no workspace e referencie no `AGENTS.md`:

```bash
# Criar arquivo de conhecimento
nano ~/.openclaw/workspace-closer/PRODUTOS.md
```

```markdown
# Produtos Saraiva.AI

## Curso de IA na Pratica
- Preco: R$497
- Duracao: 8 semanas
- Publico: iniciantes
...
```

Depois no `AGENTS.md` do Closer, adicione:
```markdown
## A Cada Sessao
1. Read `SOUL.md`
2. Read `USER.md`
3. Read `PRODUTOS.md`    ← NOVO
4. Read `memory/YYYY-MM-DD.md`
```

### Desativar heartbeat de um agente

Se nao quer que o agente faca checagens periodicas:
```json
{
  "id": "financeiro",
  "heartbeat": { "every": "0m" }
}
```

### Restringir tools

Se nao quer que um agente execute comandos no terminal:
```json
{
  "id": "bdr",
  "tools": {
    "allow": ["read", "write"],
    "deny": ["exec"]
  }
}
```

---

## 12. Escalar

### Adicionar um agente novo

```bash
# 1. Criar workspace
mkdir -p ~/.openclaw/workspace-NOVO/{memory,skills}
mkdir -p ~/.openclaw/agents/NOVO/agent

# 2. Copiar USER.md
cp ~/.openclaw/workspace-main/USER.md ~/.openclaw/workspace-NOVO/

# 3. Criar SOUL.md, AGENTS.md, IDENTITY.md, HEARTBEAT.md
nano ~/.openclaw/workspace-NOVO/SOUL.md
nano ~/.openclaw/workspace-NOVO/AGENTS.md
# ...

# 4. Adicionar no openclaw.json → agents.list
# 5. Adicionar binding se necessario
# 6. Reiniciar gateway
openclaw gateway restart
```

### Nao precisa de todos os 15 agentes?

Comece com o minimo e va adicionando:

**Nivel 1 — Criador solo (3 agentes):**
- Main (seu assistente)
- Conteudo (planeja + escreve)
- BDR (fallback pra DMs)

**Nivel 2 — Comecando a vender (6 agentes):**
- + Closer (fecha vendas)
- + CS (suporta alunos)
- + Redator (escreve dedicado)

**Nivel 3 — Escalando (10 agentes):**
- + Trafego (roda ads)
- + Lancamento (orquestra lancamentos)
- + Designer (visual)
- + Financeiro (controle de dinheiro)

**Nivel 4 — Operacao completa (15 agentes):**
- + Admin, Juridico, RH, Comunidade, SDR

### Remover um agente

```bash
# 1. Remover do openclaw.json (agents.list e bindings)
# 2. Reiniciar gateway
openclaw gateway restart

# 3. Opcional: remover workspace
rm -rf ~/.openclaw/workspace-AGENTE
rm -rf ~/.openclaw/agents/AGENTE
```

---

## 13. Manutencao e Backup

### Backup dos workspaces

Os workspaces contem toda a inteligencia dos agentes. Faca backup regularmente:

```bash
# Backup rapido
cd ~/.openclaw
tar -czf ~/openclaw-backup-$(date +%Y-%m-%d).tar.gz \
  workspace-*/  \
  agents/  \
  openclaw.json

# Ou com git
cd ~/.openclaw/workspace-main
git init && git add -A && git commit -m "Backup $(date +%Y-%m-%d)"
```

### Reindexar memoria

Se a busca semantica parar de funcionar:
```bash
openclaw memory index --all
```

### Atualizar OpenClaw

```bash
openclaw update
# ou
npm install -g openclaw@latest
```

Apos atualizar, reinicie o gateway:
```bash
openclaw gateway restart
```

### Monitorar saude

Crie um cron job pra verificar diariamente:
```bash
openclaw cron add \
  --name "health-check" \
  --cron "0 8 * * *" \
  --system-event "Verificar saude de todos os agentes e reportar problemas"
```

---

## 14. Troubleshooting

### "Agente nao responde no grupo"

```bash
# 1. O agente ta registrado?
openclaw agents list

# 2. O binding ta correto?
openclaw agents list --bindings

# 3. O ID do grupo ta certo?
openclaw logs --follow
# Mande mensagem no grupo e veja o ID que aparece

# 4. O grupo ta na allowlist?
# Verifique channels.whatsapp.allowFrom no openclaw.json

# 5. Fix automatico
openclaw doctor --deep --yes
```

### "Agente responde mas com contexto errado"

O agente nao "lembra" porque o SOUL.md ou AGENTS.md ta errado:
```bash
# Verificar os arquivos do workspace
cat ~/.openclaw/workspace-AGENTE/SOUL.md
cat ~/.openclaw/workspace-AGENTE/AGENTS.md

# Verificar se a memoria ta sendo escrita
ls ~/.openclaw/workspace-AGENTE/memory/

# Reindexar memoria
openclaw memory index --all
```

### "Gateway nao inicia"

```bash
# Ver o erro
openclaw gateway status

# Forcar parada de processo na porta
openclaw gateway --force

# Diagnostico completo
openclaw doctor --deep
```

### "WhatsApp desconectou"

```bash
# Checar status
openclaw channels status --channel whatsapp

# Reconectar
openclaw channels login --channel whatsapp

# Ver logs do canal
openclaw channels logs --channel whatsapp --lines 200
```

### "Agente errado respondeu"

O binding mais especifico vence. Verifique:
1. Se o ID do grupo esta correto no binding
2. Se nao ha conflito (dois bindings pro mesmo grupo)
3. Se o binding do BDR (fallback) esta por ULTIMO

```bash
openclaw agents list --bindings
```

### "Memoria nao funciona"

```bash
# Checar status
openclaw memory status

# Reconstruir indice
openclaw memory index --all

# Verificar se embeddings estao funcionando
openclaw models status --probe
```

### "Respostas lentas"

- Trocar agentes menos criticos de Opus para Sonnet
- Reduzir `maxConcurrent` se muitos agentes rodam ao mesmo tempo
- Verificar se o fallback (Haiku) esta configurado

---

## 15. Custos e Otimizacao

### Estimativa de custo mensal

**Cenario: uso moderado (20-50 mensagens/dia)**

| Modelo | Agentes | Custo estimado/mes |
|--------|---------|-------------------|
| Opus | main, closer, redator, conteudo, lancamento, juridico | ~$80-150 |
| Sonnet | bdr, sdr, cs, admin, rh, financeiro, design, comunidade, trafego | ~$30-60 |
| Haiku (fallback) | qualquer | ~$5-10 |
| **Total estimado** | | **~$115-220/mes** |

### Como reduzir custos

1. **Use Sonnet pra tudo e Opus so pro Main e Closer:**
```json
"defaults": {
  "model": { "primary": "anthropic/claude-sonnet-4-5" }
}
```
Isso reduz o custo pra ~$60-100/mes.

2. **Desative heartbeat dos agentes que nao precisam:**
```json
"heartbeat": { "every": "0m" }
```

3. **Use Haiku como fallback:**
```json
"fallbacks": ["anthropic/claude-haiku-4-5"]
```

4. **Reduza concorrencia:**
```json
"maxConcurrent": 2,
"subagents": { "maxConcurrent": 4 }
```

5. **Reset de sessao por idle (evita contexto infinito):**
```json
"session": {
  "reset": { "mode": "idle", "idleMinutes": 60 }
}
```

### Modelos alternativos mais baratos

Se quiser reduzir mais, use provedores alternativos:

```json
"defaults": {
  "model": {
    "primary": "openai/gpt-4o-mini",
    "fallbacks": ["anthropic/claude-haiku-4-5"]
  }
}
```

Ou modelos locais via Ollama (custo zero, mas precisa de GPU):
```bash
openclaw models scan --provider ollama --set-default
```

---

## Resumo Rapido

```bash
# Instalar
npm install -g openclaw@latest
git clone https://github.com/saraivabr/openclaw-creator-agents.git
cd openclaw-creator-agents && ./setup.sh

# Configurar
openclaw models auth add --provider anthropic
nano ~/.openclaw/openclaw.json    # Editar seus dados

# Conectar WhatsApp
openclaw channels add --channel whatsapp
openclaw channels login --channel whatsapp

# Subir
openclaw gateway start

# Testar
openclaw agent --message "Ola, quem sou eu?" --local

# Monitorar
openclaw logs --follow

# Parar
openclaw gateway stop
```
