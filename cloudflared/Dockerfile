FROM debian:latest

LABEL maintainer="Iliya Badri"

USER root

COPY --chown=root:root ./root/etc/apt/apt.conf.d/80proxy /etc/apt/apt.conf.d/80proxy

RUN apt-get update && \
    apt-get install -y curl ca-certificates iproute2 && \
    mkdir -p --mode=0755 /usr/share/keyrings && \
    curl -fsSL https://pkg.cloudflare.com/cloudflare-main.gpg | tee /usr/share/keyrings/cloudflare-main.gpg >/dev/null 


COPY --chown=root:root ./root/etc/apt/sources.list.d/cloudflared.list /etc/apt/sources.list.d/cloudflared.list

RUN apt-get update && \
    apt-get install -y cloudflared && \
    rm -rf /var/lib/apt/lists/*

COPY --chown=root:root ./root/opt/app/ /opt/app/

WORKDIR /opt/app/

RUN chown -R root:root /opt/app/ && \
    find /opt/app/ -type f -exec chmod 660 {} + && \
    find /opt/app/ -type d -exec chmod 770 {} + && \
    chmod -R 770 /opt/app/start.sh

ENTRYPOINT ["/opt/app/start.sh"]