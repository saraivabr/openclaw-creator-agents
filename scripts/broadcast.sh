#!/bin/bash
# Broadcast de mensagens entre setores
# Uso: ./broadcast.sh "Mensagem" [all|comercial|cs|conteudo|admin|financeiro|rh]

MESSAGE="$1"
TARGET="${2:-all}"

if [ -z "$MESSAGE" ]; then
    echo "Uso: ./broadcast.sh \"Mensagem\" [all|comercial|cs|conteudo|admin|financeiro|rh]"
    exit 1
fi

# IDs dos grupos (editar com seus IDs reais)
declare -A GROUPS
GROUPS[cs]="GRUPO_CS_ID@g.us"
GROUPS[conteudo]="GRUPO_CONTEUDO_ID@g.us"
GROUPS[admin]="GRUPO_ADMIN_ID@g.us"
GROUPS[financeiro]="GRUPO_FINANCEIRO_ID@g.us"
GROUPS[rh]="GRUPO_RH_ID@g.us"
GROUPS[comercial]="GRUPO_CLOSER_ID@g.us"

send_to_group() {
    local group_id=$1
    local sector=$2
    echo "Enviando para $sector..."
    openclaw message send \
        --channel whatsapp \
        --peer-kind group \
        --peer-id "$group_id" \
        --message "$MESSAGE" 2>/dev/null && echo "  ✓ $sector" || echo "  ✗ $sector (falhou)"
}

if [ "$TARGET" = "all" ]; then
    for sector in "${!GROUPS[@]}"; do
        send_to_group "${GROUPS[$sector]}" "$sector"
    done
else
    # Enviar para setores específicos
    shift  # Remove a mensagem
    for sector in "$@"; do
        if [ -n "${GROUPS[$sector]}" ]; then
            send_to_group "${GROUPS[$sector]}" "$sector"
        else
            echo "  ✗ Setor desconhecido: $sector"
        fi
    done
fi

echo ""
echo "Broadcast concluído."
