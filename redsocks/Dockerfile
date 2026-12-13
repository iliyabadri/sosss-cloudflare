FROM debian:latest

LABEL maintainer="Iliya Badri"

USER root

COPY --chown=root:root ./root/etc/apt/apt.conf.d/80proxy /etc/apt/apt.conf.d/80proxy

COPY --chown=root:root ./root/etc/redsocks.conf /etc/redsocks.conf

RUN DEBIAN_FRONTEND=noninteractive apt-get update && \
    DEBIAN_FRONTEND=noninteractive apt-get install -y \
        -o Dpkg::Options::="--force-confdef" \
        -o Dpkg::Options::="--force-confold" \ 
        redsocks iptables && \
    rm -rf /var/lib/apt/lists/*

COPY --chown=root:root ./root/opt/app/ /opt/app/

WORKDIR /opt/app/

RUN chown -R root:root /opt/app/ && \
    find /opt/app/ -type f -exec chmod 660 {} + && \
    find /opt/app/ -type d -exec chmod 770 {} + && \
    chmod -R 770 /opt/app/start.sh

ENTRYPOINT ["/opt/app/start.sh"]