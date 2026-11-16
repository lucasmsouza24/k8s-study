# Labs — DNS

Quatro labs curtos, em ordem. Anote as respostas e saídas relevantes direto neste arquivo.

---

## Lab 1 — O seu resolver

```bash
cat /etc/resolv.conf
resolvectl status 2>/dev/null || true    # se usar systemd-resolved
dig example.com A +noall +answer +stats
```

Responda:

1. Quais `nameserver`s o seu sistema usa? De onde eles vieram (roteador/DHCP, systemd-resolved, ISP, `1.1.1.1`…)?

>

2. Há linhas `search` ou `domain`? O que aconteceria se você resolvesse só o hostname curto da sua máquina (sem domínio)?

>

3. Na saída do `dig`, qual foi o *server* consultado, o status (`NOERROR`?) e o TTL do registro A?

>

---

## Lab 2 — Tipos de registro com `dig`

```bash
dig example.com A +noall +answer
dig example.com AAAA +noall +answer
dig www.github.com CNAME +noall +answer
dig www.github.com A +noall +answer          # siga o CNAME até o A
dig cloudflare.com TXT +noall +answer | head -20
dig example.com NS +noall +answer
dig @1.1.1.1 example.com A +short
dig +trace example.com A                    # caminho root → TLD → autoritativo
```

Responda:

1. `www.github.com`: qual o CNAME? Qual o A final? Por que um `dig ... CNAME` sozinho não basta para conectar?

>

2. Cite um TXT que você viu e para que ele serve (SPF, verificação de domínio, etc. — pelo texto do registro).

>

3. O `+trace` passou por quantos níveis? Quem deu a resposta autoritativa (`aa`)?

>

---

## Lab 3 — Falhas e onde está o problema

```bash
dig este-nome-quase-certeza-nao-existe-xyz.invalid A
dig @127.0.0.1 example.com A +time=2 +tries=1     # se nada escuta 53 aí
dig @1.1.1.1 example.com A +tcp                   # comparação UDP × TCP
```

Opcional — simular search domains (como um pod faria):

```bash
# sem alterar o resolv.conf do sistema: dig com opções
dig +search +domain=svc.cluster.local api-estoque.estoque A
# (vai falhar na internet — o ponto é ver *quais* nomes o dig tenta)
```

Responda:

1. No nome inexistente: qual o **status** na seção header? É `NXDOMAIN` ou outra coisa? O que isso diz sobre o problema?

>

2. Consultar `@127.0.0.1` quando não há DNS local: qual o sintoma (timeout, connection refused, SERVFAIL)? Onde está o problema?

>

3. Se um colega diz "o DNS não resolve", quais **dois** comandos `dig` você roda primeiro e o que cada um descarta?

>

---

## Lab 4 — Mess With DNS (quebra de propósito)

Abra [https://messwithdns.net](https://messwithdns.net), pegue o domínio de playground e faça:

1. Crie um registro **A** `lab` apontando para um IP qualquer (ex.: `203.0.113.10`), TTL baixo (ex.: 30–60 s).
2. `dig lab.<seu-dominio-playground> A +noall +answer` — confira IP e TTL.
3. Mude o A para outro IP. Consulte de novo **na hora** e depois de passar o TTL. O que mudou?
4. Crie um **CNAME** `www` → `lab.<seu-dominio-playground>`. Resolva `www` e `lab`.
5. Crie um **TXT** `ok` com o texto `k8s-study`. Consulte com `dig`.

Para cada quebra abaixo, preveja o sintoma **antes** de rodar, depois rode e registre.

| O que quebrei | Previ | Sintoma observado | Como diagnostiquei (`dig`/UI) | Causa |
|---|---|---|---|---|
| A apontando para IP errado / inexistente | | | | |
| CNAME para um nome que não tem A | | | | |
| TTL alto depois de mudar o A | | | | |
| Nome digitado errado (typo) | | | | |

### Ligação com o cluster (só conceito)

Quando você publicar `https://app.seu-dominio` num AKS, o registro **A** (ou CNAME para um A) aponta para o **IP público do Load Balancer** do Ingress Controller — não para um pod. O DNS para no LB; dali L4/L7 e o cluster entram (módulos Redes 04 e Kubernetes 03). Anote aqui, com suas palavras, essa frase completa:

>

---

## Registro

- Tempo gasto:
- Consultas à documentação:
- O que mais me surpreendeu:
