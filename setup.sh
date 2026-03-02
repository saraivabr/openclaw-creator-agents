#!/bin/bash
# Setup automático dos agentes OpenClaw para criadores de conteúdo
# Uso: ./setup.sh

set -e

OPENCLAW_DIR="$HOME/.openclaw"
REPO_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "=========================================="
echo "  OpenClaw Creator Agents - Setup"
echo "=========================================="
echo ""

# Verificar se OpenClaw está instalado
if ! command -v openclaw &> /dev/null; then
    echo "OpenClaw não encontrado. Instalando..."
    npm install -g openclaw@latest
fi

echo "OpenClaw versão: $(openclaw --version 2>/dev/null || echo 'instalado')"
echo ""

# Lista de agentes
AGENTS="main bdr sdr closer cs financeiro juridico admin rh conteudo redator design comunidade trafego lancamento"

# Copiar workspaces
echo "Copiando workspaces..."
for agent in $AGENTS; do
    src="$REPO_DIR/workspaces/$agent"
    dst="$OPENCLAW_DIR/workspace-$agent"

    if [ -d "$src" ]; then
        mkdir -p "$dst/memory" "$dst/skills"

        # Copiar arquivos .md (não sobrescrever se já existir)
        for file in "$src"/*.md; do
            [ -f "$file" ] || continue
            basename=$(basename "$file")
            if [ ! -f "$dst/$basename" ]; then
                cp "$file" "$dst/$basename"
                echo "  ✓ $agent/$basename"
            else
                echo "  - $agent/$basename (já existe, pulando)"
            fi
        done
    fi
done
echo ""

# Criar diretórios de estado dos agentes
echo "Criando diretórios de estado..."
for agent in $AGENTS; do
    if [ "$agent" != "main" ]; then
        mkdir -p "$OPENCLAW_DIR/agents/$agent/agent"
    fi
done
echo "  ✓ Diretórios criados"
echo ""

# Config
if [ ! -f "$OPENCLAW_DIR/openclaw.json" ]; then
    echo "Copiando configuração template..."
    cp "$REPO_DIR/openclaw.json.template" "$OPENCLAW_DIR/openclaw.json"
    echo "  ✓ openclaw.json criado"
    echo ""
    echo "⚠️  IMPORTANTE: Edite ~/.openclaw/openclaw.json com seus dados:"
    echo "    - Seu número de WhatsApp nos bindings"
    echo "    - IDs dos grupos WhatsApp"
    echo "    - API keys dos provedores"
else
    echo "  - openclaw.json já existe, pulando"
fi

echo ""
echo "=========================================="
echo "  Setup concluído!"
echo "=========================================="
echo ""
echo "Próximos passos:"
echo ""
echo "  1. Configure sua API key:"
echo "     openclaw models auth add --provider anthropic"
echo ""
echo "  2. Conecte o WhatsApp:"
echo "     openclaw channels add --channel whatsapp"
echo "     openclaw channels login --channel whatsapp"
echo ""
echo "  3. Edite a config com seus IDs de grupo:"
echo "     nano ~/.openclaw/openclaw.json"
echo ""
echo "  4. Inicie o gateway:"
echo "     openclaw gateway start"
echo ""
echo "  5. Teste:"
echo "     openclaw agent --message 'Olá' --local"
echo ""
