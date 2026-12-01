# Redes 02 — DNS

| | |
|---|---|
| **Status** | pendente |
| **Início** | |
| **Conclusão** | |
| **Tempo total** | (estimativa: 4–5 h) |
| **Cobre (avaliação)** | K-12 (base), projeto DNS + TLS |

## Por que este módulo

Na avaliação, o DNS interno dos Services (K-12) ficou pela metade, e "solicitar DNS e instalar o certificado" é a tarefa que você evita. Este módulo fecha a base: como um nome vira IP, o que cada registro faz, o que o TTL esconde, e o que o `resolv.conf` decide. Sem isso, Ingress, Azure DNS e o projeto [DNS + TLS](../../../projetos/dns-tls-ponta-a-ponta/) não fecham. O DNS **dentro** do cluster (CoreDNS, `svc.cluster.local`) vem no Kubernetes 03 — aqui você aprende o mecanismo que ele reutiliza.

## Objetivos

Ao final, sem consulta, eu consigo:

- [ ] Explicar o que o DNS faz e o caminho de uma resolução (stub → recursivo → autoritativo)
- [ ] Diferenciar os registros A, AAAA, CNAME e TXT, e dizer quando usar cada um
- [ ] Explicar o que é TTL e o que isso implica ao mudar um registro (cache / propagação)
- [ ] Ler um `/etc/resolv.conf` (`nameserver`, `search`, `ndots`) e prever como um nome curto é expandido
- [ ] Usar `dig` para inspecionar pergunta, resposta, flags e TTL
- [ ] Diferenciar `NXDOMAIN`, `SERVFAIL`, `NOERROR` sem resposta e timeout, e dizer **onde** está o problema
- [ ] Explicar por que um registro A apontando para o IP de um Load Balancer é o elo entre DNS público e o cluster (sem ainda configurar Ingress)

## Pré-teste

Responda antes de estudar, sem consulta. Não apague depois: é o registro do ponto de partida.

**K-12 · De um pod no namespace `pedidos`, qual URL completa (com protocolo) você usaria para chamar o Service `api-estoque` no namespace `estoque`? Por que o nome curto `api-estoque` falha?**

>

**O que faz o arquivo `/etc/resolv.conf`? Cite pelo menos uma linha que costuma aparecer nele.**

>

**Qual a diferença entre um registro A e um CNAME?**

>

## Roteiro de estudo

Fonte principal: [Cloudflare Learning — DNS](https://www.cloudflare.com/learning/dns/what-is-dns/) + playground [Mess With DNS](https://messwithdns.net). Complementar: zine *How DNS Works* (Julia Evans), se tiver.

| # | Conteúdo | Fonte | Feito |
|---|---|---|---|
| 1 | O que é DNS; stub resolver × resolver recursivo × nameserver autoritativo; hierarquia (root → TLD → zona) | [Cloudflare — What is DNS?](https://www.cloudflare.com/learning/dns/what-is-dns/) + [What is a DNS server?](https://www.cloudflare.com/learning/dns/what-is-a-dns-server/) → [checkpoint 01](checkpoints/01-hierarquia.md) | [x] |
| 2 | Registros A, AAAA, CNAME, TXT (e noção de NS/MX); CNAME não pode coexistir com outros no apex | [Cloudflare — DNS records](https://www.cloudflare.com/learning/dns/dns-records/) → [checkpoint 02](checkpoints/02-registros.md) | [ ] |
| 3 | TTL, caches (browser, SO, resolver) e o que muda na prática ao apontar um domínio para um IP novo | Cloudflare (TTL nos artigos de records) + [Common DNS issues](https://www.cloudflare.com/learning/dns/common-dns-issues/) → checkpoint 02 (continua) | [ ] |
| 4 | `/etc/resolv.conf`: `nameserver`, `search`/`domain`, `ndots`; como o stub monta as consultas | `man resolv.conf` + [Lab 1](labs/) | [ ] |
| 5 | `dig`: seções (QUESTION/ANSWER/AUTHORITY/ADDITIONAL), flags (`qr`, `aa`, `rd`/`ra`), `@servidor`, `+short`, `+trace` | `man dig` + [Labs 2 e 3](labs/) → [checkpoint 03](checkpoints/03-resolv-dig.md) | [ ] |
| 6 | Criar registros de verdade e ver o efeito (A, CNAME, TXT, TTL baixo) | [Mess With DNS](https://messwithdns.net) + [Lab 4](labs/) | [ ] |
| 7 | Ponte com o trabalho: registro A → IP do LB; TXT em desafios ACME (só o *quê*, não o *como* do cert-manager) | [Projeto DNS + TLS](../../../projetos/dns-tls-ponta-a-ponta/) (ler a intro) + notas | [ ] |

## Labs

Ver [`labs/`](labs/). Pré-requisitos: `bind-tools` ou `dnsutils` (`dig`), `curl`.

```bash
sudo pacman -S --needed bind   # traz dig, nslookup, host, …
```

## Definição de pronto

- [ ] `notas.md` explica todos os objetivos com minhas palavras
- [ ] Labs feitos, incluindo a tabela de quebra-de-propósito
- [ ] `prova.md` com nota 2 em todas as perguntas
- [ ] Revisão D+1 feita

## Dúvidas para depois

-
