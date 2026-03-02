# OpenClaw Creator Agents

Estrutura completa de agentes OpenClaw para **criadores de conteúdo** que vendem infoprodutos (cursos, mentorias, comunidades, consultoria).

15 agentes que cobrem a operação inteira — da criação de conteúdo até o financeiro.

## A Máquina

```
ATRAIR ──────────────────────────────────────────────────
  ✍️ Conteúdo (planeja) → 📝 Redator (escreve) → 🎨 Designer (visual)
  🚀 Tráfego (amplifica com ads)
  💬 Comunidade (engaja e cresce orgânico)

CONVERTER ───────────────────────────────────────────────
  🎪 Lançamento (orquestra abertura de produto)
  🎯 BDR (prospecta) → 🔍 SDR (qualifica) → 🤝 Closer (fecha)

ENTREGAR ────────────────────────────────────────────────
  💚 CS (onboarding, suporte, retenção)

OPERAR ──────────────────────────────────────────────────
  💰 Financeiro (dinheiro)
  ⚖️ Jurídico (contratos, LGPD)
  📋 Admin (processos, agenda)
  👥 RH (pessoas)

COORDENAR ───────────────────────────────────────────────
  🧠 Main (hub central, braço direito do dono)
```

## Os 15 Agentes

### Comando Central
| Agente | Emoji | Papel |
|--------|-------|-------|
| **main** | 🧠 | CEO virtual. Resolve tudo, coordena todos, faz broadcast entre setores. |

### Comercial
| Agente | Emoji | Papel |
|--------|-------|-------|
| **bdr** | 🎯 | Primeiro contato com leads frios. Qualifica e passa pro SDR. |
| **sdr** | 🔍 | Diagnóstico profundo do lead. Mapeia dor e prepara pro Closer. |
| **closer** | 🤝 | Apresenta proposta, negocia, fecha a venda. |

### Conteúdo e Crescimento
| Agente | Emoji | Papel |
|--------|-------|-------|
| **conteudo** | ✍️ | Produtor/Head. Planeja calendário, analisa métricas, decide o que criar. |
| **redator** | 📝 | Escreve TUDO — roteiros, scripts, legendas, copies, emails, threads. |
| **design** | 🎨 | Briefs visuais — thumbnails, carrossel, criativos de anúncio. |
| **comunidade** | 💬 | Engaja audiência, responde comentários, modera grupos, coleta depoimentos. |
| **trafego** | 🚀 | Roda e otimiza anúncios pagos — Meta Ads, Google, YouTube. |
| **lancamento** | 🎪 | Orquestra lançamentos — timeline, coordenação, emails, lives, carrinho. |

### Pós-Venda e Operações
| Agente | Emoji | Papel |
|--------|-------|-------|
| **cs** | 💚 | Onboarding de alunos, suporte, FAQ, retenção, NPS. |
| **financeiro** | 💰 | Cobranças, pagamentos, NFs, controle financeiro. |
| **juridico** | ⚖️ | Contratos, termos de uso, LGPD, compliance. |
| **admin** | 📋 | Agenda, tarefas, processos internos, SOPs. |
| **rh** | 👥 | Recrutamento, onboarding de colaboradores, cultura. |

## Estrutura do Repositório

```
openclaw-creator-agents/
├── README.md
├── openclaw.json.template     # Config do OpenClaw (editar com seus dados)
├── setup.sh                   # Script de instalação automática
├── workspaces/
│   ├── main/                  # 🧠 Hub central
│   │   ├── SOUL.md
│   │   ├── AGENTS.md
│   │   ├── USER.md
│   │   └── ...
│   ├── bdr/                   # 🎯 Prospecção
│   ├── sdr/                   # 🔍 Qualificação
│   ├── closer/                # 🤝 Vendas
│   ├── cs/                    # 💚 Customer Success
│   ├── conteudo/              # ✍️ Produtor de Conteúdo
│   ├── redator/               # 📝 Redator
│   ├── design/                # 🎨 Designer
│   ├── comunidade/            # 💬 Community Manager
│   ├── trafego/               # 🚀 Gestor de Tráfego
│   ├── lancamento/            # 🎪 Gestor de Lançamento
│   ├── financeiro/            # 💰 Financeiro
│   ├── juridico/              # ⚖️ Jurídico
│   ├── admin/                 # 📋 Administrativo
│   └── rh/                    # 👥 RH
└── scripts/
    └── broadcast.sh           # Script de broadcast entre setores
```

## Como Usar

### Pré-requisitos

- [OpenClaw](https://github.com/openclaw/openclaw) instalado (`npm install -g openclaw@latest`)
- Node.js 22+
- Chave de API da Anthropic (ou outro provedor)

### Instalação Rápida

```bash
# 1. Clone o repositório
git clone https://github.com/SEU_USUARIO/openclaw-creator-agents.git
cd openclaw-creator-agents

# 2. Rode o script de setup
chmod +x setup.sh
./setup.sh

# 3. Configure sua API key
openclaw models auth add --provider anthropic

# 4. Conecte o WhatsApp (ou outro canal)
openclaw channels add --channel whatsapp
openclaw channels login --channel whatsapp

# 5. Inicie o gateway
openclaw gateway start
```

### Instalação Manual

```bash
# 1. Copie os workspaces
for agent in main bdr sdr closer cs financeiro juridico admin rh conteudo redator design comunidade trafego lancamento; do
  cp -r workspaces/$agent ~/.openclaw/workspace-$agent
done

# 2. Copie e edite a config
cp openclaw.json.template ~/.openclaw/openclaw.json
# Edite com seus dados (API keys, IDs de grupo WhatsApp, etc)

# 3. Crie os diretórios de estado dos agentes
for agent in bdr sdr closer cs financeiro juridico admin rh conteudo redator design comunidade trafego lancamento; do
  mkdir -p ~/.openclaw/agents/$agent/agent
done
```

## Personalização

### Adaptar para seu negócio

1. **USER.md** — Edite em TODOS os workspaces com seus dados (nome, empresa, produtos)
2. **SOUL.md** — Ajuste a personalidade e tom de cada agente
3. **AGENTS.md** — Ajuste prioridades e regras operacionais
4. **openclaw.json** — Configure seus IDs de grupo WhatsApp nos bindings

### Adicionar bindings WhatsApp

Depois de criar grupos no WhatsApp, pegue os IDs nos logs do gateway e adicione nos bindings:

```json
{
  "agentId": "redator",
  "match": {
    "channel": "whatsapp",
    "peer": { "kind": "group", "id": "SEU_GROUP_ID@g.us" }
  }
}
```

### Modelos recomendados

| Agente | Modelo | Por quê |
|--------|--------|---------|
| main, closer, conteudo, redator, lancamento, juridico | opus | Precisam de raciocínio complexo |
| Todos os outros | sonnet | Boa relação custo/qualidade |
| Fallback geral | haiku | Barato, para quando sonnet falhar |

## Licença

MIT — Use, adapte e compartilhe.
