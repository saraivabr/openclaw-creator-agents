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

---

## Contatar Aluno/Cliente Diretamente

### Fluxo Completo

**1. Reservar o número**
```bash
bash ~/.openclaw/scripts/claim-contact.sh cs "+55XXXXXXXXXXX"
```

**2. Mandar a primeira mensagem**
```bash
openclaw message send --channel whatsapp --target "+55XXXXXXXXXXX" --message "SUA MENSAGEM"
```

**3. Ativar follow-ups automáticos**
```bash
bash ~/.openclaw/scripts/start-followups.sh cs "+55XXXXXXXXXXX" "contexto breve"
```
- **5 min** → follow-up leve
- **30 min** → follow-up com valor
- **2h** → última tentativa

**4. Quando a pessoa responder → cancelar follow-ups**
```bash
bash ~/.openclaw/scripts/cancel-followups.sh "+55XXXXXXXXXXX"
```

**5. Quando terminar → liberar número**
```bash
bash ~/.openclaw/scripts/release-contact.sh "+55XXXXXXXXXXX"
```

### Regras de Follow-up
- Cada follow-up DIFERENTE do anterior
- 5 min: leve e natural
- 30 min: agrega valor
- 2h: direto, propõe ação concreta
- 3 follow-ups sem resposta → desista, registre, reporte no grupo
- NUNCA entre 22h e 08h

### Regras Gerais
- SEMPRE avise no grupo CS antes de contatar
- NUNCA contate sem autorização do Fellipe
- Registre tudo em memória
- Tom: acolhedor, paciente, didático
