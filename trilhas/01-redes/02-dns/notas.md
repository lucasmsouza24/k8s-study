# Notas — DNS

Escreva como se estivesse explicando para um colega júnior. Se travar ao explicar algo, volte para a fonte: é ali que está a lacuna.

## O que o DNS faz

O DNS é basicamente uma tradução de nomes para endereços IP.

## Caminho de uma resolução (stub → recursivo → autoritativo)

A resolução inicia com o **stub resolver**, a aplicação que pretende abrir alguma conexão passa para o stub resolver o nome à ser resolvido. O stub envia esse nome para o servidor recursivo que estiver configurado. O servidor primeiro verifica que o endereço do nome solicitado está gravado em cache, se estiver ele retorna diretamente o endereço, se não estiver ele consulta o nameserver root, passando o nome à ser resolvido. O NS root certamente não sabe o endereço final, mas possui uma lista de outros servidores que possuem referencia à parte do domínio (como .br por exemplo). O NS root retorna o endereço do servidor que ele acredita que conheça (mesmo que parcialmente) o proximo caminho (TLD .br nesse exemplo). O recursivo ao receber o caminho do TLD, o consulta solicitando a resolução do nome. O NS TLD também não tem o endereço final do nome, mas conhece o NS que possui o endereço final (ou algum NS TLD que conheça o autoritativo) e retorna seu endereço. O recursivo consulta o NS autoritativo requisitando o endereço do nome, e finalmente recebe a resposta que queria. Então ele cacheia o endereço e responde ao stub.

## Tipos de registro (A, AAAA, CNAME, TXT)

A -> seu valor contém um endereço IPv4  
AAAA -> seu valor contém um endereço IPv6  
CNAME -> seu valor contem um nome de domínio (que ainda precisa ser resolvido)  
TXT -> seu valor contém um texto, é um campo livre que pode ser utilizado para validar algum tipo de autenticação, certificado, etc.

## TTL e cache

**TTL** -> Time To Live. tempo que o endereço pode ficar cacheado no recursivo (ou no SO/STUB)

Para evitar demora em todas as resoluções, o endereço final é cacheado no SO/STUB/recursivo por um tempo determinado (TTL) sempre que um nome é resolvido.

## `/etc/resolv.conf` (nameserver, search, ndots)

**/etc/resolv.conf** -> é um arquivo de configuração de DNS no linux. algumas das configurações possíveis são:

**nameserver** -> especifica qual nameserver recursivo será utilizado para iniciar a resolução (também é possível apontar para o roteador local)

**search** -> define um "autocomplete" para os nomes buscados. exemplo:

```bash
search server.enterprise.com.br
```

> ao tentar resolver o nome api ele será completado para [api.server.enterprise.com.br](http://api.server.enterprise.com.br) 

**ndots** -> determina qual é a prioridade do search, dependendo de quantos dots (pontos) tem o nome consultado. ndots=1 indica que nomes com 1 ou mais dots só utilizem o search para complete em caso de fallback. ndots=2 indica que nomes com até 1 dot priorizam autocomplete com search, de 2 pra cima prioriza resolução comum, e só utilizam search com fallback.

**domain** ->  mesmo conceito que search, porém só é possível configurar um sulfixo para ser completado

## Ler a saída do `dig`

## Falhas: NXDOMAIN × SERVFAIL × timeout

## Ligação com cluster / Load Balancer / certificado

## O que me surpreendeu / o que eu achava que era diferente

-

## Ligação com o meu trabalho

-
