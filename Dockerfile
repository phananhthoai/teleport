FROM ubuntu:24.04

#RUN apt-get -qq update && \
#    apt-get -qq install -y openssl ca-certificates

ARG ID=ubuntu
ARG TELEPORT_PKG=teleport
ARG TELEPORT_VERSION=v16
ARG TELEPORT_CHANNEL=stable/${TELEPORT_VERSION?}

RUN <<EOF
    apt-get -qq update && \
    apt-get -qq install -y jq curl net-tools netcat-openbsd wget
EOF

ARG HOST
ARG DOMAIN

RUN curl https://apt.releases.teleport.dev/gpg -o /usr/share/keyrings/teleport-archive-keyring.asc
RUN echo "deb [signed-by=/usr/share/keyrings/teleport-archive-keyring.asc] https://apt.releases.teleport.dev/${ID?} noble ${TELEPORT_CHANNEL?}" | tee /etc/apt/sources.list.d/teleport.list

RUN apt-get update
RUN apt-get install teleport -y

RUN <<EOF
    curl https://getmic.ro | bash && \
    mv micro /usr/local/bin/
EOF

#COPY teleport_crt /tmp/
#COPY teleport_crt/root_ca.crt /etc/ssl/certs/root_ca.pem
#COPY teleport_crt/server_chain.crt /var/lib/teleport/teleport.pem
#COPY teleport_crt/server.key /var/lib/teleport/teleport.key
COPY teleport.yaml /etc/teleport.yaml

#RUN <<EOF
#    wget -qO /usr/local/bin/yq https://github.com/mikefarah/yq/releases/latest/download/yq_linux_amd64 && \
#    chmod a+x /usr/local/bin/yq
#EOF

COPY init.sh /
CMD ["/init.sh"]
