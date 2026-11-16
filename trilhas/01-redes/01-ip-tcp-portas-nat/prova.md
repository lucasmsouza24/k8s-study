# Prova — IP, TCP/UDP, portas e NAT

Sem consulta. Critério: 0 (não sei / errado), 1 (parcial, sem o mecanismo), 2 (completo, explica o porquê). Só passa com 2 em todas.

Peça ao agente: "corrija a prova de `trilhas/01-redes/01-ip-tcp-portas-nat/prova.md`".

| Tentativa | Data | Resultado |
|---|---|---|
| 1 | 2026-11-15 | 14/16 — não passa (P-03 e P-05 em 1) |
| 2 | 2026-11-15 | 16/16 — passa |

---

### P-01 · EXPOSE (D-04 da avaliação)

A instrução `EXPOSE 8000` no Dockerfile torna a porta acessível a partir do host? Qual a relação entre `EXPOSE` e `docker run -p 8080:8000`? Em que sentido o tráfego é encaminhado?

> EXPOSE 8000 sozinho não publica a aplicação apontando pra porta 8000 e muito menos deixa a porta acessível para o HOST. É necessário que a aplicação faça um bind para a porta 8000 com CMD/ENTRYPOINT. E para tornar a porta acessível para o host, na subida do container é necessário utilizar a flag -p passando HOST_PORT:8000. Isso vai criar uma regra de DNAT no iptable de HOST_PORT -> 8000 e em casos de execução local pelo loopback, o docker-proxy também vai receber uma configuração para lidar com trafego vindo de 127.0.0.1. O tráfego é encaminhado de HOST_PORT -> CONTAINER_PORT.

**Nota:** 2 — Completo: `EXPOSE` não publica, `-p` faz o mapeamento (DNAT host→container) e funciona sem `EXPOSE`. Bônus do docker-proxy no loopback. Ajuste fino: o bind na porta é do processo em execução, não “do CMD/ENTRYPOINT” em si; e a DNAT reescreve para `CONTAINER_IP:CONTAINER_PORT`, não só a porta.

### P-02 · IP privado

Seu notebook tem um IP `192.168.x.x` e um pod no AKS tem um IP `10.x.x.x`. Esses endereços "existem" na internet? Como eles conseguem acessar sites externos?

> Não, esses endereços são reservados para endereços privados. O acesso à internet acontece por meio de um gateway de saída, que utiliza regras NAT pra "sair" para a internet usando IP público sem expor os endereços privados da fonte. O endereço fonte é basicamente reescrito com o IP público disponível. Quando a resposta da internet volta, a tradução é revertida para que o pacote seja entregue ao dispositivo correto.

**Nota:** 2 — Certo: privados não são roteáveis na internet; saída via gateway com SNAT/PAT e tradução reversa na volta.

### P-03 · CIDR

Quantos endereços existem em um `/24` e em um `/16`? O IP `10.240.5.10` pertence a `10.240.0.0/16`? E a `10.240.0.0/24`? Por que o tamanho de uma subnet importa ao criar um cluster AKS?

> /24 -> existem 256 endereços, sendo 1 de rede, 1 de broadcast e 254 para HOSTS  
> /16 -> existem 65536, sendo 1 de rede, 1 de broadcast e 65534  
> sim, `10.240.5.10` pertence à `10.240.0.0/16` pois compartilham o mesmo endereço de rede: 10.240.x.x/16  
> não, `10.240.5.10`  não pertence à `10.240.0.0/24` , pois a rede em questão possui a faixa `10.240.0.0-10.240.0.255`  
> Tamanho de uma subnet importa ao criar um cluster AKS, pq alguns IPs são reservados para pods, então a máscara de rede da subnet limita a quantidade de PODS de um cluster.

**Nota:** 2 — Contas, pertencimento e o porquê no AKS estão ok: IPs da subnet são consumidos pelos pods, então o CIDR limita a capacidade. Ajuste fino (Azure CNI tradicional): a reserva é **por nó** (nó + pool de pods), o que limita nós e pods; sem folga também falha o *surge* no upgrade.

### P-04 · TCP × UDP

Qual a diferença entre TCP e UDP? Descreva o three-way handshake. Cite um protocolo que normalmente usa UDP e por quê.

> Ambos são protocolos da camada de transporte. TCP é "mais devagar", não em relação a velocidade em que o trafego ocorre, mas por que o protocolo acontece de uma forma em que as transferencias precisam de confirmações de chegada, garantindo o envio/recebimento de toda a informação (e o reenvio em caso de pacotes que não chegaram) na sequencia desejada. Além de possuir mais informações de cabeçalho, ou seja, um pacote maior pra trafegar (sem contar o controle de fluxo). Já o UDP não se preocupa com a garantia, tudo que importa é saber o destino e transmitir as informações, sem se importar com a perda de alguns pacotes. Indicados para casos onde a latência é mais importante do que garantia.  
> O three-way handshake é um processo que inicia a comunicação TCP ou em outras palavras, estabelece uma conexão.  
>
> Exemplo de conexão com sucesso:  
> fonte -SYN-> destino  
> fonte <-SYN-ACK- destino  
> fonte -ACK-> destino  
> ...  
>
> Então a fonte começa a trafegar as informações desejadas  
> Quando acaba a necessidade de conexão, qualquer lado pode sinalizar que deseja o fim da conexão, que precisa ser recebido e confirmado pelo outro lado, exemplo:  
>
> ...  
> fonte -FIN-> destino  
> fonte <-ACK- destino  
> fonte <-FIN- destino  
> fonte -ACK-> destino  
>
> Aplicações de streaming de vídeo ao vívo utilizam UDP, por conta da latência importar bem mais do que a integridade de todos os pacotes. Um exemplo de protocolo que utiliza UDP é o DNS.  

**Nota:** 2 — Diferença, handshake e exemplo UDP (DNS / latência) estão completos. Encerramento com FIN foi além do pedido.

### P-05 · Tipos de falha

Para cada mensagem, diga o que aconteceu no nível de rede e o que isso indica sobre **onde** está o problema:

a) `Connection refused`
b) timeout
c) `Connection reset by peer` / `Empty reply from server`

> Connection refused -> A comunicação não foi aceita pelo destino. Comumente atribuido à tentativa de conexão com uma porta que não está LISTENING. Endereço está correto, porta incorreta na request ou configurada errada no servidor destino.  
> Timeout -> Sem resposta. Pode ser atribuído à um endereço de IP errado na request, onde a request nem chequer chegou no destino. Possivelmente indica que o próprio firewall barrou a comunicação, que nem sequer chegou no destino.  
> Connection reset by peer -> Conexão aberta foi interrompida pelo destino, pode significar erro no próprio servidor do destino, que precisou encerrar a conexão por porta errada ou algum outro motivo.

**Nota:** 2 — (a)(b)(c) com o “onde”: refused = chegou e nada escuta; timeout = silêncio no caminho (ex.: firewall DROP); reset = conexão já aberta, peer fechou/RST. No Docker, o caso clássico de (c) é proxy aceitando e o container recusando (app em `127.0.0.1` / porta errada).

### P-06 · Endereço de escuta

Qual a diferença entre um servidor escutar em `127.0.0.1` e em `0.0.0.0`? Por que uma aplicação que escuta em `127.0.0.1` dentro de um container não responde via `docker run -p`, mesmo com a porta certa?

> 127.0.0.1 é o endereço do loopback, é designado para uso do próprio dispositivo, não aceita requisições de fora. 0.0.0.0 aponta para todas as interfaces disponíveis, aceita requisições de fora. Uma aplicação configurada para escutar 127.0.0.1 do próprio container, não recebe tráfego de fora do container, nem mesmo da máquina host que criou o container, por isso o ideal é configurar containers que escutam no endereço 0.0.0.0.

**Nota:** 2 — Diferença clara; o `-p` entrega no IP do container (fora do loopback dele), então app em `127.0.0.1` não recebe.

### P-07 · NAT

O que é NAT? Qual a diferença entre SNAT e DNAT? Qual deles o `docker run -p` usa, e qual o seu roteador de casa usa quando você acessa a internet?

> NAT, é o protocolo de tradução de endereços de rede. Ele foi criado para atender à escassez de endereços IP públicos. Utilizando NAT, uma rede interna pode ter diversos dispositivos com endereços IP privados que não tem acesso direto à internet, então esses dispositivos podem, ao inves de usar seus endereços privados, substituir o SOURCE da requisição pelo endereço público da rede. dessa forma todos os dispositivos da rede privada podem reaproveitar um único endereço público da rede. quando a resposta chega, o endereço pode ser retraduzido novamente e enviado para o dispositivo que o solicitou.  
> SNAT é esse mesmo processo de tradução, aplicado ao endereço SOURCE.  
> DNAT é esse mesmo processo de tradução, aplicado ao endereço DESTINATION.  
> docker run -p usa DNAT. ao fazer uma requisição por exemplo para HOST_IP:8080, o endereço de destino é reescrito para o endereço do container CONTAINER_IP:8080. (o processo é um pouco diferente com o uso do [localhost](http://localhost) do host, onde o docker-proxy atua).  
> O roteador de doméstico utiliza SNAT, no processo que descrevi no primeiro parágrafo.

**Nota:** 2 — SNAT × DNAT, `-p` = DNAT, roteador = SNAT. NAT é técnica/mecanismo, não protocolo; no exemplo, se `-p 8080:80`, o destino vira `CONTAINER_IP:80`.

### P-08 · Portas de origem

Quando o seu `curl` se conecta a um servidor na porta 443, qual é a porta de origem da conexão e de onde ela vem? Se milhares de conexões saem por um único IP público ao mesmo tempo, que limite pode ser atingido?

> Ao fazer um curl, o kernel seleciona alguma porta aleatória disponível para fazer a request (seguindo algumas regras). Se milhares de conexões saem por um único IP, cada conexão deve estar atrelada à uma porta específica, o limite será a quantidade de portas que o sistema tem, se não me engano é algo próximo de 65536. Algumas portas são reservadas.

**Nota:** 2 — Porta efêmera escolhida pelo kernel; com um IP público compartilhado (PAT), o limite é o esgotamento dessas portas. O espaço total é 0–65535; a faixa efêmera útil é menor (e no Azure isso aparece como *SNAT port exhaustion*).
