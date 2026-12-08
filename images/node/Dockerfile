FROM quay.io/frrouting/frr:10.2.1
RUN apk add --no-cache tcpdump curl bind-tools iputils-ping python3 openssl dnsmasq iptables bridge-utils conntrack-tools tshark
RUN sed -i 's/^staticd=no/staticd=yes/' /etc/frr/daemons
RUN echo "service integrated-vtysh-config" > /etc/frr/vtysh.conf
# 練習用の認証局と Web サーバーの証明書（www.example.com と 192.168.2.10・203.0.113.10）。
# 認証局を全部の機器の「信頼する発行元」に入れるので、curl は -k なしで https を確かめられる
COPY websrv /usr/local/bin/websrv
COPY udhcpc.script /usr/share/udhcpc/default.script
RUN chmod +x /usr/share/udhcpc/default.script
RUN chmod +x /usr/local/bin/websrv && mkdir -p /etc/websrv && cd /etc/websrv \
 && openssl req -x509 -newkey rsa:2048 -nodes -days 3650 -subj "/CN=Network Lab CA" -keyout ca.key -out ca.crt 2>/dev/null \
 && openssl req -newkey rsa:2048 -nodes -subj "/CN=www.example.com" -keyout server.key -out server.csr 2>/dev/null \
 && printf "subjectAltName=DNS:www.example.com,DNS:web.example.com,IP:192.168.2.10,IP:203.0.113.10\n" > san.ext \
 && openssl x509 -req -in server.csr -CA ca.crt -CAkey ca.key -CAcreateserial -days 3650 -extfile san.ext -out server.crt 2>/dev/null \
 && cp ca.crt /usr/local/share/ca-certificates/network-lab-ca.crt && update-ca-certificates 2>/dev/null; true
