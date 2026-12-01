# Checkpoint 01 — Hierarquia e papéis

Só o **item 1** do roteiro: o que o DNS faz, stub × recursivo × autoritativo, e a hierarquia root → TLD → zona. Sem registros (A/CNAME/TXT) e sem `dig`.

- Sem consulta.
- Critério 0/1/2. Ao terminar, peça: "corrija o checkpoint `trilhas/01-redes/02-dns/checkpoints/01-hierarquia.md`".

| Data | Pontos | Itens para reler |
|---|---|---|
| 2026-11-29 | 15 / 16 (94%) | `nameserver` no resolv.conf (Q8b — item 4 do roteiro) |

---

### Q1 · Para que serve

Em uma ou duas frases: o que o DNS faz? Por que a internet quase não funcionaria só com IPs?

> o protocolo DNS é responsável por "resolver" (ou traduzir) nomes de domínios em endereços IP. Técnicamente a internet pode funcionar utilizando somente IPs, mas é impraticável para humanos decorarem os endereços IP sem nomes fáceis de lembrar.

**Correção — 2/2.** Certo. Ajuste fino: DNS é o *sistema* (e o protocolo das consultas); a tradução nome→IP é o serviço.

### Q2 · Três papéis

Para cada um: o que faz, e **onde** tipicamente roda (sua máquina, ISP/Google/Cloudflare, servidor do dono do domínio…)?

a) stub resolver  
b) resolver recursivo  
c) nameserver autoritativo  

> a) é acionado quando algum programa pretende fazer uma requisição pra fora, o stub resolver é um software da própria máquina e envia um UDP 53 para o resolver recursivo com 'qual é o enderço ip desse nome de domínio?' e devolve a resposta para o programa que requisitou o endereço.  
> b) o papel do resolver recursivo é descobrir o endereço, ele faz isso consultando de forma recursiva os nameservers root, TLD e autoritativo. muitas empresas tem resolvers recursivos como Google, cloudflare, ISP.  
> c) o nameserver autoritativo é o último servidor consultado, ele de fato tem a "tabela" de qual domínio equivale para qual IP. mas um nameserver autoritativo sozinho não possui a "tabela" da internet inteira, por isso existem camaras anteriores que são consultadas pelo resolver recursivo (root e TLD) que apontam pro recursivo qual servidor autoritativo específico qque vai conter o endereço IP do DNS pesquisado. também roda na internet (servidor do dono do domínio).

**Correção — 2/2.** Papéis e *onde* estão certos. Nit: do ponto de vista do recursivo, as idas a root/TLD/autoritativo são **iterativas** (cada um só responde ou aponta); a consulta do stub ao recursivo é que é “resolva isso por mim” (recursiva). Root/TLD também são autoritativos das *suas* zonas — só não têm o A do seu site.

### Q3 · Quem pergunta para quem

Na resolução com cache frio, quem faz as perguntas à hierarquia (root, TLD, autoritativo)? O root pergunta ao TLD, ou só responde ao recursivo? Em uma frase cada.

> todos os citados (root, TLD e autoritativo) só respondem ao recursivo. 

**Correção — 2/2.** Isso fecha o ponto: **só o recursivo pergunta**; root/TLD/autoritativo só respondem (ou delegam). Ficou implícito que o perguntador é o recursivo — está ok.

### Q4 · Hierarquia

Você resolve `www.exemplo.com` (cache frio). Em ordem, que zonas/servidores o **recursivo** consulta? Quem **guarda** o endereço IP de `www`?

> com cache frio a sequencia é a seguinte:  
> stub resolver -www.exemplo.com?-> resolver recursivo  
> recursivo -www.exemplo.com-> ns root  
> ns root -endereço do NS TLD (.com)-> recursivo  
> recursivo -www.exemplo.com?-> ns TLD  
> ns TLD -endereço do autoritativo que sabe o endereço de www.exemplo.com-> recursivo  
> recursivo -www.exemplo.com?-> autoritativo  
> autoritativo -x.x.x.x-> recursivo  
> recursivo -x.x.x.x-> stub resolver  
>
> quem de fato guarda o endereço IP de [www.exemplo.com](http://www.exemplo.com) é o NS autoritativo

**Correção — 2/2.** Fluxo impecável. Ajuste de precisão: o TLD devolve os NS da zona **`exemplo.com`**, não “quem sabe o IP do www” — o IP do `www` só aparece no autoritativo.

### Q5 · O que cada zona sabe

Para cada zona, diga o que ela sabe e o que **não** sabe:

a) root (`.`)  
b) TLD `.com`  
c) zona `exemplo.com`  

> a) root conhece os NS TLD responsável por cada grupo de DNS (.com, .br, .net, etc)  
> b) NS TLD conhece todos os NS Autoritativos dos nomes de domínio que fazem parte do grupo (nesse caso .com)  
> c) conhece o endereço IP de vários nomes de domínio, incluíndo exemplo.com 

**Correção — 2/2.** (a)(b) certos; root/TLD **não** sabem o A do site. Em (c): a zona `exemplo.com` conhece os **nomes dentro dela** (`www`, `mail`, `@`…) — não “vários domínios” tipo `google.com`.

### Q6 · `.com` × `exemplo.com`

Qual a diferença entre a zona `.com` e a zona `exemplo.com`? Use a analogia que preferir (índice × gaveta, estado × empresa…), desde que fique claro o escopo de cada uma.

> a zona '.com' conhece possui todos os NS autoritativos que conhecem os endereços ip *.com. a zona 'exemplo.com' conhece o endereço IP de 'exemplo.com' e outros nomes também.

**Correção — 2/2.** (nota revista) A leitura pretendida está certa: `.com` guarda os **NS autoritativos**; quem conhece os IPs é a zona do domínio. A frase ficou ambígua (“NS … que conhecem os IPs”), mas o sujeito do “conhece” no início é a zona `.com` → lista de NS, não os IPs. `exemplo.com` = gaveta com os registros do domínio.

### Q7 · Fluxo completo

Descreva a resolução de `lucasmesquita.dev.br` com cache frio, do stub até o IP voltar à sua máquina. (Pode mencionar um degrau a mais sob `.br`, se lembrar.)

> stub -`lucasmesquita.dev.br?-`> recursivo  
> recursivo -`lucasmesquita.dev.br?->` ns root  
> recursivo <-NS TLD .br- ns root  
> recursivo -`lucasmesquita.dev.br?`-> NS TLD .br  
> recursivo <-NS TLD .dev.br- NS TLD .br  
> recursivo -lucasmesquita.dev.br?-> NS TLD .dev.br  
> recursivo <-autoritativo que possui endereço de lucasmesquita.dev.br- NS TLD .dev.br  
> recursivo -lucasmesquita.dev.br?-> NS autoritativo  
> recursivo <-x.x.x.x- NS autoritativo  
> stub <-x.x.x.x- recursivo

**Correção — 2/2.** Incluiu `.dev.br` — excelente.

### Q8 · Cache e nameserver

a) Se o recursivo **já** tem a resposta em cache (TTL válido), ele consulta root/TLD/autoritativo?  
b) O que significa a linha `nameserver` no `/etc/resolv.conf` — recursivo ou autoritativo do seu domínio?  

> a) se o recursivo já tiver a resposta em cache, ele não consulta root/tld/autoritativo  
> b) por hora não faço ideia, mas me vem à cabeça de que é um endereço privado (como [localhost](http://localhost)localhost da interface lo)  
>
> lucas@cachyos:~/dev/k8s-study$ cat /etc/resolv.conf  
> # Generated by NetworkManager  
> nameserver 127.0.0.53  
> options edns0 trust-ad

**Correção — 1/2.** (a) certo. (b) resposta esperada: é para quem o **stub** pergunta — na prática o **resolver** (recursivo ou um forwarder local), **não** o autoritativo do seu domínio. No seu Arch, `127.0.0.53` é o **systemd-resolved** (escutando na própria máquina); ele encaminha para o recursivo de verdade (ISP/`1.1.1.1`/…). Isso é o item 4 do roteiro — pode deixar para o Lab 1.
