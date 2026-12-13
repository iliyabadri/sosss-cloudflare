#!/bin/sh

set -eu

ip route replace default via 10.100.100.200 dev eth0
ip route show default

exec cloudflared tunnel --protocol http2 run --token "${TUNNEL_TOKEN}"