# Checkpoint 02 — Registros e TTL

Depois da leitura Cloudflare de **DNS records** e TTL (itens 2–3 do roteiro). Hierarquia/papéis já ficaram no [checkpoint 01](01-hierarquia.md).

- Sem consulta (exceto onde o enunciado pedir `dig`).
- Critério 0/1/2. Ao terminar, peça: "corrija o checkpoint `trilhas/01-redes/02-dns/checkpoints/02-registros.md`".

| Data | Pontos | Itens para reler |
|---|---|---|
| 2026-12-02 | 10 / 12 (83%) | CNAME no apex + MX (Q2); NS do TLD = nome do autoritativo (Q6); TXT ≠ certificado completo (Q3) |

---

### Q1 · Registro A e AAAA

O que um registro A contém? E um AAAA? Um domínio pode ter os dois?

> A -> contém um endereço IPv4  
> AAAA -> contém um endereço IPv6  
> Um domínio pode ter diversos registros DNS de tipos diferentes mas mantendo o mesmo nome. Com exceção do CNAME, pois semanticamente o CNAME representa um "apelido" para outro domínio que precisa ser resolvido.

**Correção — 2/2.** A, AAAA e a coexistência (com a exceção do CNAME) estão corretos.

### Q2 · CNAME

O que um CNAME faz? Por que, depois de receber um CNAME, o cliente (ou o resolver) ainda precisa de outra consulta? Pode existir um CNAME no apex (`exemplo.com`) junto com um MX? (Resposta curta + por quê.)

> o registro CNAME possui como valor um outro nome de domínio que precisa ser resolvido até chegar no endereço real, por isso outras consultas posteriores são necessárias.

**Correção — 1/2.** O que o CNAME faz e o “por que mais uma consulta” estão certos. Faltou a terceira parte: **não** — CNAME no apex junto com MX (e SOA/NS/TXT…) viola a regra de coexistência; no apex quase sempre já existem outros tipos. Por isso a Vercel usa ALIAS no seu `lucasmesquita.dev.br`.

### Q3 · TXT

Para que serve um TXT na prática? Cite dois usos reais (e-mail ou verificação de domínio / certificado contam).

> registros DNS do tipo TXT permitem armazenar texto em seu valor (tecnicamente todo registro DNS armazena texto, mas o TXT semanticamente também significa texto. Ou seja, não representa um endereço ou nome que precisa ser resolvido. É simplesmente texto). Esse tipo de registro pode ser utilizado para armazenar o conteúdo de um certificado, que pode ser consultado durante resolução para fins de segurança, fazer autenticação em emails e até verificar politicas do domínio.

**Correção — 2/2.** TXT = texto opaco; e-mail (SPF/DKIM/DMARC) e verificação de domínio / políticas contam. Ajuste: o TXT **não** guarda o certificado em si — no ACME DNS-01 é um **token de desafio**; quem restringe CA é o registro **CAA** (que você viu na Vercel).

### Q4 · TTL

O que é TTL num registro DNS? Se o TTL de um A é 3600 e você muda o IP agora, o que um resolver que acabou de cachear pode fazer na próxima hora?

> TTL -> time to live. na prática é o tempo que o valor do registro pode ficar "cacheado" no recursivo (ou no browser/SO). 3600 segundos são 60 minutos. ou seja, o apontamento do endereço continuará no cache por 1 hora, mesmo que sofra alterações no registro.

**Correção — 2/2.** Exato — e o lab do Mess With DNS fixou isso na prática.

### Q5 · No trabalho (sem cluster)

Para o site `app.empresa.com` responder na internet apontando para um Load Balancer com IP `20.1.2.3`, que registro você pede/cria? E se quiser que `www.app.empresa.coplique estas três diretivas:m` seja só um apelido de `app.empresa.com`?

> [app.empresa.com](http://app.empresa.com) -> A -> 20.1.2.3  
> [www.app.empresa.com](http://www.app.empresa.com) -> CNAME -> `app.empresa.com`

**Correção — 2/2.** A para o LB; CNAME do `www` como apelido. (Na Vercel o apex às vezes é ALIAS em vez de A — mesmo papel prático.)

### Q6 · NS (ligação com a hierarquia)

O que um registro NS indica numa zona? Em uma frase: qual a relação entre o NS que o TLD devolve e o nameserver autoritativo que o recursivo consulta no fim?

> NS basicamente diz (procure em outro nameserver). Isso acontece até que o autoritativo seja descoberto pelo recursivo. 

**Correção — 1/2.** A ideia de delegação está certa. Mais preciso: NS **nomeia** o autoritativo da zona delegada. O NS que o TLD devolve para `empresa.com` **é** (o hostname d)o nameserver autoritativo que o recursivo consulta em seguida para obter o A/TXT/etc. — não um “tipo especial” diferente do autoritativo final.
