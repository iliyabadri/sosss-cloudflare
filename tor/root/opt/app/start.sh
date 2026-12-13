#!/bin/sh

set -eu

chown -R root:root /var/lib/tor/

exec tor -f /etc/tor/torrc