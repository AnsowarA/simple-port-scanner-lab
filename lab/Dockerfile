# A practice target with three services: SSH, a web server and Redis.
FROM alpine:3.22
RUN apk add --no-cache openssh-server nginx redis && ssh-keygen -A
RUN printf 'server { listen 80 default_server; location / { return 200 "lab\\n"; } }\n' > /etc/nginx/http.d/default.conf
# REDIS_BIND decides who can reach Redis: the whole network, or only this machine.
ENV REDIS_BIND=0.0.0.0
CMD /usr/sbin/sshd && nginx && exec redis-server --bind $REDIS_BIND --protected-mode no
