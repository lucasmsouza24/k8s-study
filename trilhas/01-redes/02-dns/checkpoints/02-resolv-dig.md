# Checkpoint 02 — resolv.conf, dig e falhas

Depois dos labs 1–3 e da leitura de `resolv.conf` / `dig` (itens 4–5 do roteiro).

- Sem consulta, exceto Q6 (pode colar saída de `dig` que você já tiver nos labs).
- Critério 0/1/2. Ao terminar, peça: "corrija o checkpoint `trilhas/01-redes/02-dns/checkpoints/02-resolv-dig.md`".

| Data | Pontos | Itens para reler |
|---|---|---|
| | / | |

---

### Q1 · resolv.conf

Explique estas três diretivas:

a) `nameserver`  
b) `search`  
c) `ndots`  

>

**Correção:**

### Q2 · Nome curto × FQDN

O stub tem `search estoque.svc.cluster.local svc.cluster.local cluster.local` e `ndots:5`. Você pede a resolução de `api-estoque`. Quais nomes completos ele tenta (em ordem aproximada) antes de desistir? Por que `api-estoque.estoque` (dois labels) ainda passa pelos search domains?

>

**Correção:**

### Q3 · K-12 em miniatura

Pod em `pedidos` chama `http://api-estoque`. O Service está em `estoque`. Por que falha? Qual nome (curto com namespace ou FQDN) funcionaria?

>

**Correção:**

### Q4 · Ler o dig

Na saída típica de `dig example.com A`, o que aparece em:

a) header (`status:`)  
b) QUESTION  
c) ANSWER  
d) a linha `;; SERVER:`  

>

**Correção:**

### Q5 · Ferramentas do dig

Para que serve cada um?

a) `dig @1.1.1.1 exemplo.com A`  
b) `dig +short exemplo.com A`  
c) `dig +trace exemplo.com A`  

>

**Correção:**

### Q6 · Diagnóstico

Para cada sintoma, diga o status/`dig` esperado e **onde** está o problema:

a) nome digitado errado / domínio que não existe  
b) nameserver configurado inacessível (firewall DROP)  
c) nameserver responde, mas a zona autoritativa está quebrada  
d) registro A existe, mas aponta para o IP errado (site "não abre" ou abre outro)  

>

**Correção:**

### Q7 · Cache e culpa

Você alterou o A no painel do DNS há 5 minutos; `dig @ns-autoritativo.exemplo.com app.exemplo.com A` já mostra o IP novo, mas `dig app.exemplo.com A` (resolver padrão) ainda mostra o antigo. O registro está errado? O que você faz para confirmar?

>

**Correção:**
