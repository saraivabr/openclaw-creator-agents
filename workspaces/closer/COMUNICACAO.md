# Comunicação Entre Setores

## Enviar Mensagem para Outro Grupo

```bash
openclaw message send --channel whatsapp --peer-kind group --peer-id "GROUP_ID" --message "SUA MENSAGEM"
```

### Grupos da Equipe

| Setor | Group ID |
|-------|----------|
| CS (Alunos) | 120363407490589184@g.us |
| Conteúdo | 120363408621040889@g.us |
| Admin | 120363424188183476@g.us |
| Financeiro | 120363425175352878@g.us |
| RH | 120363424339062410@g.us |
| Comercial | 120363425078856813@g.us |

### Formato
Sempre comece com **[PEDIDO DE: Closer]** ou **[ENTREGA DE: Closer]**.

---

## Contatar Cliente/Lead Diretamente

### Fluxo Completo

**1. Reservar o número (OBRIGATÓRIO antes de qualquer contato)**
```bash
bash ~/.openclaw/scripts/claim-contact.sh closer "+55XXXXXXXXXXX"
```

**2. Mandar a primeira mensagem**
```bash
openclaw message send --channel whatsapp --target "+55XXXXXXXXXXX" --message "SUA MENSAGEM"
```

**3. Ativar follow-ups automáticos**
```bash
bash ~/.openclaw/scripts/start-followups.sh closer "+55XXXXXXXXXXX" "contexto breve do contato"
```
Isso cria 3 checkpoints automáticos:
- **5 min** → follow-up leve, natural (ex: "mandei uma info ali em cima, dá uma olhada")
- **30 min** → follow-up com valor (ex: insight, dado, pergunta relevante)
- **2h** → última tentativa, mais direta (ex: "posso te ligar rapidinho?")

**4. Quando a pessoa responder**
- A conversa continua normalmente, respostas chegam pra você
- Cancele os follow-ups pendentes:
```bash
bash ~/.openclaw/scripts/cancel-followups.sh "+55XXXXXXXXXXX"
```

**5. Quando terminar a conversa**
```bash
bash ~/.openclaw/scripts/release-contact.sh "+55XXXXXXXXXXX"
```

### Regras de Follow-up
- Cada follow-up deve ser DIFERENTE do anterior — nunca repita
- 5 min: leve, como se tivesse esquecido de algo ("ah, e outra coisa...")
- 30 min: agrega valor, dá um motivo pra responder
- 2h: direto, propõe ação concreta ("posso te ligar?", "quer que eu mande por áudio?")
- Se após 3 follow-ups sem resposta → desista, registre em memória, reporte no grupo
- NUNCA mande follow-up entre 22h e 08h

### Regras Gerais de Contato
- SEMPRE avise no grupo Comercial antes de contatar alguém
- NUNCA contate sem o Fellipe ter pedido ou autorizado
- SEMPRE registre em memória: quem, objetivo, status, follow-ups enviados
- Horário permitido: 08h às 22h (America/Sao_Paulo)
- Tom: profissional, acessível, nunca agressivo ou desesperado

### Quando Receber um FOLLOW-UP CHECK (cron)
Você vai receber mensagens automáticas tipo "FOLLOW-UP CHECK: O contato +55XXX...".
Quando isso acontecer:
1. Verifique se a pessoa já respondeu (confira a conversa)
2. Se JÁ respondeu → ignore, cancele follow-ups restantes
3. Se NÃO respondeu → mande o follow-up apropriado pro estágio
4. Registre na memória o que fez
