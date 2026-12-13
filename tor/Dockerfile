FROM debian:latest

LABEL maintainer="Iliya Badri"

USER root

COPY --chown=root:root ./root/etc/apt/apt.conf.d/80proxy /etc/apt/apt.conf.d/80proxy

RUN apt-get update && \
    apt-get install -y tor && \
    rm -rf /var/lib/apt/lists/*

COPY --chown=root:root ./root/etc/tor/torrc /etc/tor/torrc

COPY --chown=root:root ./root/opt/app/ /opt/app/

RUN chown -R root:root /opt/app/ && \
    find /opt/app/ -type f -exec chmod 660 {} + && \
    find /opt/app/ -type d -exec chmod 770 {} + && \
    chmod -R 770 /opt/app/start.sh

WORKDIR /opt/app/

ENTRYPOINT ["/opt/app/start.sh"]