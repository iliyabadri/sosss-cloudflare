#!/bin/sh

set -eu

redsocks -t -c /etc/redsocks.conf

iptables -t nat -N REDSOCKS
iptables -t nat -A REDSOCKS -d 10.100.100.111/32 -j RETURN
iptables -t nat -A REDSOCKS -p tcp -j REDIRECT --to-ports 12345
iptables -t nat -A PREROUTING -i eth0 -s 10.100.100.100/32 -p tcp -j REDSOCKS

exec redsocks