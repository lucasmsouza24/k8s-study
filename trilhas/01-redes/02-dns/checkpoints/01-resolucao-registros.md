# Checkpoint 01 — Resolução e registros

Rodada sobre **como o DNS resolve** e **tipos de registro**, depois da leitura Cloudflare (itens 1–2 do roteiro). Não é a prova do módulo.

- Sem consulta (exceto onde o enunciado pedir `dig`).
- Critério 0/1/2. Ao terminar, peça: "corrija o checkpoint `trilhas/01-redes/02-dns/checkpoints/01-resolucao-registros.md`".

| Data | Pontos | Itens para reler |
|---|---|---|
| | / | |

---

### Q1 · Para que serve

Em uma ou duas frases: o que o DNS faz? Por que a internet quase não funcionaria só com IPs?

>

**Correção:**

### Q2 · Três papéis

O que é cada um, e quem tipicamente faz cada papel no seu notebook em casa?

a) stub resolver  
b) resolver recursivo  
c) nameserver autoritativo  

>

**Correção:**

### Q3 · Hierarquia

Você consulta `www.exemplo.com`. Em ordem, que tipos de servidor o resolver recursivo consulta até achar a resposta (root, …)? Quem *guarda* o registro A de `www.exemplo.com`?

>

**Correção:**

### Q4 · Registro A e AAAA

O que um registro A contém? E um AAAA? Um domínio pode ter os dois?

>

**Correção:**

### Q5 · CNAME

O que um CNAME faz? Por que, depois de receber um CNAME, o cliente (ou o resolver) ainda precisa de outra consulta? Pode existir um CNAME no apex (`exemplo.com`) junto com um MX? (Resposta curta + por quê.)

>

**Correção:**

### Q6 · TXT

Para que serve um TXT na prática? Cite dois usos reais (e-mail ou verificação de domínio / certificado contam).

>

**Correção:**

### Q7 · TTL

O que é TTL num registro DNS? Se o TTL de um A é 3600 e você muda o IP agora, o que um resolver que acabou de cachear pode fazer na próxima hora?

>

**Correção:**

### Q8 · No trabalho (sem cluster)

Para o site `app.empresa.com` responder na internet apontando para um Load Balancer com IP `20.1.2.3`, que registro você pede/cria? E se quiser que `www.app.empresa.com` seja só um apelido de `app.empresa.com`?

>

**Correção:**
