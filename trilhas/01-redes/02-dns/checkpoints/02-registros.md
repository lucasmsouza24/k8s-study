# Checkpoint 02 — Registros e TTL

Depois da leitura Cloudflare de **DNS records** e TTL (itens 2–3 do roteiro). Hierarquia/papéis já ficaram no [checkpoint 01](01-hierarquia.md).

- Sem consulta (exceto onde o enunciado pedir `dig`).
- Critério 0/1/2. Ao terminar, peça: "corrija o checkpoint `trilhas/01-redes/02-dns/checkpoints/02-registros.md`".

| Data | Pontos | Itens para reler |
|---|---|---|
| | / | |

---

### Q1 · Registro A e AAAA

O que um registro A contém? E um AAAA? Um domínio pode ter os dois?

>

**Correção:**

### Q2 · CNAME

O que um CNAME faz? Por que, depois de receber um CNAME, o cliente (ou o resolver) ainda precisa de outra consulta? Pode existir um CNAME no apex (`exemplo.com`) junto com um MX? (Resposta curta + por quê.)

>

**Correção:**

### Q3 · TXT

Para que serve um TXT na prática? Cite dois usos reais (e-mail ou verificação de domínio / certificado contam).

>

**Correção:**

### Q4 · TTL

O que é TTL num registro DNS? Se o TTL de um A é 3600 e você muda o IP agora, o que um resolver que acabou de cachear pode fazer na próxima hora?

>

**Correção:**

### Q5 · No trabalho (sem cluster)

Para o site `app.empresa.com` responder na internet apontando para um Load Balancer com IP `20.1.2.3`, que registro você pede/cria? E se quiser que `www.app.empresa.com` seja só um apelido de `app.empresa.com`?

>

**Correção:**

### Q6 · NS (ligação com a hierarquia)

O que um registro NS indica numa zona? Em uma frase: qual a relação entre o NS que o TLD devolve e o nameserver autoritativo que o recursivo consulta no fim?

>

**Correção:**
