lucas@cachyos:~/dev/k8s-study$ docker run -d --rm --name q3 -p 8080:80 nginx:alpine
676a91f2a00b7c5309a0357b82742251560004c46b40e955540b9c0d520ec48b
lucas@cachyos:~/dev/k8s-study$ docker ps
CONTAINER ID   IMAGE          COMMAND                  CREATED         STATUS         PORTS                                     NAMES
676a91f2a00b   nginx:alpine   "/docker-entrypoint.…"   4 seconds ago   Up 3 seconds   0.0.0.0:8080->80/tcp, [::]:8080->80/tcp   q3
lucas@cachyos:~/dev/k8s-study$ curl -4 -v http://localhost:8080
* Host localhost:8080 was resolved.
* IPv6: ::1
* IPv4: 127.0.0.1
*   Trying 127.0.0.1:8080...
* Established connection to localhost (127.0.0.1 port 8080) from 127.0.0.1 port 60854 
* using HTTP/1.x
> GET / HTTP/1.1
> Host: localhost:8080
> User-Agent: curl/8.23.0
> Accept: */*
> 
* Request completely sent off
< HTTP/1.1 200 OK
< Server: nginx/1.31.8
< Date: Sun, 15 Nov 2026 22:20:27 GMT
< Content-Type: text/html
< Content-Length: 896
< Last-Modified: Wed, 21 Oct 2026 17:54:44 GMT
< Connection: keep-alive
< ETag: "6ad8fc64-380"
< Accept-Ranges: bytes
< 
<!DOCTYPE html>
<html>
<head>
<title>Welcome to nginx!</title>
<style>
html { color-scheme: light dark; }
body { width: 35em; margin: 0 auto;
font-family: Tahoma, Verdana, Arial, sans-serif; }
</style>
</head>
<body>
<h1>Welcome to nginx!</h1>
<p>If you see this page, nginx is successfully installed and working.
Further configuration is required for the web server, reverse proxy, 
API gateway, load balancer, content cache, or other features.</p>

<p>For online documentation and support please refer to
<a href="https://nginx.org/">nginx.org</a>.<br/>
To engage with the community please visit
<a href="https://community.nginx.org/">community.nginx.org</a>.<br/>
For enterprise grade support, professional services, additional 
security features and capabilities please refer to
<a href="https://f5.com/nginx">f5.com/nginx</a>.</p>

<p><em>Thank you for using nginx.</em></p>
</body>
</html>
* Connection #0 to host localhost:8080 left intact
lucas@cachyos:~/dev/k8s-study$ docker run -d --rm --name q3b -p 8080:80 nginx:alpine
6bf7710974183f9fb3cd6a553bf584f7963af3faee05f1b5ab5468f8799bde53
docker: Error response from daemon: failed to set up container networking: driver failed programming external connectivity on endpoint q3b (3ee832494ef1e835b4dd6506554a7a46d0d8691cd51fa8d296c786d58473f3a4): Bind for 0.0.0.0:8080 failed: port is already allocated

Run 'docker run --help' for more information
lucas@cachyos:~/dev/k8s-study$ docker ps -a
CONTAINER ID   IMAGE                                 COMMAND                  CREATED              STATUS                     PORTS                                                    NAMES
676a91f2a00b   nginx:alpine                          "/docker-entrypoint.…"   About a minute ago   Up About a minute          0.0.0.0:8080->80/tcp, [::]:8080->80/tcp                                                    q3
ccff7333344a   gcr.io/k8s-minikube/kicbase:v0.0.50   "/usr/local/bin/entr…"   5 months ago         Exited (255) 2 weeks ago   127.0.0.1:32768->22/tcp, 127.0.0.1:32769->2376/tcp, 127.0.0.1:32770->5000/tcp, 127.0.0.1:32771->8443/tcp, 127.0.0.1:32772->32443/tcp   minikube
lucas@cachyos:~/dev/k8s-study$ 