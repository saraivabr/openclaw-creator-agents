# Comunicação Entre Setores

Você pode enviar mensagens para outros grupos da equipe Saraiva.AI.
Use quando precisar entregar algo pronto ou pedir info de outro setor.

## Como Enviar

```bash
openclaw message send --channel whatsapp --peer-kind group --peer-id "GROUP_ID" --message "SUA MENSAGEM"
```

## Grupos Disponíveis

| Setor | Group ID |
|-------|----------|
| CS (Alunos) | 120363407490589184@g.us |
| Comercial | 120363425078856813@g.us |
| Admin | 120363424188183476@g.us |
| Financeiro | 120363425175352878@g.us |
| RH | 120363424339062410@g.us |
| Conteúdo | 120363408621040889@g.us |

## Quando Usar

- Conteúdo pronto que foi pedido pelo Comercial → envia pro grupo Comercial
- Precisa de dados de alunos pra case → pede pro CS
- Precisa de info financeira pra copy → pede pro Financeiro

## Formato da Mensagem

Sempre inclua **[ENTREGA DE: Conteúdo]** ou **[PEDIDO DE: Conteúdo]** no início.

Exemplo de entrega:
```
[ENTREGA DE: Conteúdo] Carrossel pronto: "5 formas de usar IA no consultório odontológico"

Slide 1: ...
Slide 2: ...
```
