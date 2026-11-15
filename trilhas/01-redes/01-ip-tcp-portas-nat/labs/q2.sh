############## Terminal 1
lucas@cachyos:~/dev/k8s-study/$ docker run -d --rm --name q2 -p 8002:8080 nginx:alpine
9659733dc46689455fd4a88b7fe8aa0c6c530a083fc5cd31fe3361504e0cd8ec
lucas@cachyos:~/dev/k8s-study/$ sudo tcpdump -i lo -n 'tcp port 8002'
[sudo] senha para lucas: 
tcpdump: verbose output suppressed, use -v[v]... for full protocol decode
listening on lo, link-type EN10MB (Ethernet), snapshot length 262144 bytes
18:53:55.945045 IP 127.0.0.1.41040 > 127.0.0.1.8002: Flags [S], seq 3511097526, win 65495, options [mss 65495,sackOK,TS val 4026857056 ecr 0,nop,wscale10], length 0
18:53:55.945065 IP 127.0.0.1.8002 > 127.0.0.1.41040: Flags [S.], seq 1461173827, ack 3511097527, win 65483, options [mss 65495,sackOK,TS val 2535468036ecr 4026857056,nop,wscale 10], length 0
18:53:55.945078 IP 127.0.0.1.41040 > 127.0.0.1.8002: Flags [.], ack 1, win 64, options [nop,nop,TS val 4026857056 ecr 2535468036], length 0
18:53:55.945125 IP 127.0.0.1.41040 > 127.0.0.1.8002: Flags [P.], seq 1:79, ack 1, win 64, options [nop,nop,TS val 4026857056 ecr 2535468036], length 78
18:53:55.945131 IP 127.0.0.1.8002 > 127.0.0.1.41040: Flags [.], ack 79, win 64, options [nop,nop,TS val 2535468036 ecr 4026857056], length 0
18:53:55.945352 IP 127.0.0.1.8002 > 127.0.0.1.41040: Flags [R.], seq 1, ack 79, win 64, options [nop,nop,TS val 2535468037 ecr 4026857056], length 0
18:54:09.211011 IP 127.0.0.1.42600 > 127.0.0.1.8002: Flags [S], seq 2119749685, win 65495, options [mss 65495,sackOK,TS val 51438272 ecr 0,nop,wscale 10], length 0
18:54:09.211022 IP 127.0.0.1.8002 > 127.0.0.1.42600: Flags [S.], seq 3261629198, ack 2119749686, win 65483, options [mss 65495,sackOK,TS val 2232617982ecr 51438272,nop,wscale 10], length 0
18:54:09.211031 IP 127.0.0.1.42600 > 127.0.0.1.8002: Flags [.], ack 1, win 64, options [nop,nop,TS val 51438272 ecr 2232617982], length 0
18:54:09.211071 IP 127.0.0.1.42600 > 127.0.0.1.8002: Flags [P.], seq 1:79, ack 1, win 64, options [nop,nop,TS val 51438272 ecr 2232617982], length 78
18:54:09.211076 IP 127.0.0.1.8002 > 127.0.0.1.42600: Flags [.], ack 79, win 64, options [nop,nop,TS val 2232617982 ecr 51438272], length 0
18:54:09.211201 IP 127.0.0.1.8002 > 127.0.0.1.42600: Flags [R.], seq 1, ack 79, win 64, options [nop,nop,TS val 2232617982 ecr 51438272], length 0

############## Terminal 2
lucas@cachyos:~/dev/k8s-study/$ sudo tcpdump -i docker0 -n 'tcp port 8080'
[sudo] senha para lucas: 
tcpdump: verbose output suppressed, use -v[v]... for full protocol decode
listening on docker0, link-type EN10MB (Ethernet), snapshot length 262144 bytes
18:53:55.945252 IP 172.17.0.1.39890 > 172.17.0.2.8080: Flags [S], seq 2162151479, win 64240, options [mss 1460,sackOK,TS val 377530964 ecr 0,nop,wscale10], length 0
18:53:55.945262 IP 172.17.0.2.8080 > 172.17.0.1.39890: Flags [R.], seq 0, ack 2162151480, win 0, length 0
18:54:09.211132 IP 172.17.0.1.48762 > 172.17.0.2.8080: Flags [S], seq 1330436251, win 64240, options [mss 1460,sackOK,TS val 449131857 ecr 0,nop,wscale10], length 0
18:54:09.211150 IP 172.17.0.2.8080 > 172.17.0.1.48762: Flags [R.], seq 0, ack 1330436252, win 0, length 0

############## Terminal 3
lucas@cachyos:~/dev/k8s-study/$ curl -4 -v http://localhost:8002/
* Host localhost:8002 was resolved.
* IPv6: ::1
* IPv4: 127.0.0.1
*   Trying 127.0.0.1:8002...
* Established connection to localhost (127.0.0.1 port 8002) from 127.0.0.1 port 42600 
* using HTTP/1.x
> GET / HTTP/1.1
> Host: localhost:8002
> User-Agent: curl/8.23.0
> Accept: */*
> 
* Request completely sent off
* Recv failure: Conexão fechada pela outra ponta
* closing connection #0
curl: (56) Recv failure: Conexão fechada pela outra ponta