FROM quay.io/frrouting/frr:10.2.1
RUN apk add --no-cache tcpdump curl bind-tools iputils-ping
RUN sed -i 's/^staticd=no/staticd=yes/' /etc/frr/daemons
RUN echo "service integrated-vtysh-config" > /etc/frr/vtysh.conf
