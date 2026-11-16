# Prova — DNS

Sem consulta. Critério: 0 (não sei / errado), 1 (parcial, sem o mecanismo), 2 (completo, explica o porquê). Só passa com 2 em todas.

Peça ao agente: "corrija a prova de `trilhas/01-redes/02-dns/prova.md`".

| Tentativa | Data | Resultado |
|---|---|---|
| 1 | | |

---

### P-01 · Resolução

O que o DNS faz? Descreva o caminho de uma consulta a partir do seu notebook até a resposta (stub, recursivo, autoritativo). Quem *guarda* o registro A de um domínio seu?

>

**Nota:**

### P-02 · Registros

Para cada um, diga o que armazena e um uso concreto:

a) A  
b) AAAA  
c) CNAME  
d) TXT  

Por que um CNAME sozinho não basta para o navegador abrir o site?

>

**Nota:**

### P-03 · TTL

O que é TTL? Você muda o IP de `app.exemplo.com` no painel DNS. Um colega ainda cai no IP antigo meia hora depois. Explique o mecanismo e o que você checaria com `dig` para separar "cache" de "registro ainda errado no autoritativo".

>

**Nota:**

### P-04 · resolv.conf

Explique `nameserver`, `search` e `ndots`. De um pod no namespace `pedidos`, por que `http://api-estoque` não alcança o Service `api-estoque` no namespace `estoque`, e qual nome usaria?

>

**Nota:**

### P-05 · dig

Você roda `dig app.exemplo.com A`. O que procura em QUESTION, ANSWER e no `status` do header? Para que serve `dig @1.1.1.1` e `dig +trace`?

>

**Nota:**

### P-06 · Tipos de falha

Para cada caso, diga o que o `dig` (ou o sistema) costuma mostrar e **onde** está o problema:

a) domínio/nome que não existe  
b) resolver não responde (timeout)  
c) SERVFAIL  
d) `NOERROR` com A correto na aparência, mas o site não é o esperado  

>

**Nota:**

### P-07 · Do DNS ao cluster

Para publicar `https://app.exemplo.com` num AKS com Ingress, que registro DNS você cria e para **qual** endereço ele aponta? O DNS entrega o pacote até o pod? O que acontece depois do IP resolvido? (Nível conceitual — sem detalhar Ingress Controller.)

>

**Nota:**
