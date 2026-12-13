#!/bin/bash

set -eu

SCRIPT_DIR="$(cd -- "$(dirname -- "$(readlink -f -- "$0")")" && pwd)"

sudo cp "${SCRIPT_DIR}/server-stack-cloudflare.service" /etc/systemd/system/server-stack-cloudflare.service

sudo chown -R root:root /etc/systemd/system/server-stack-cloudflare.service
sudo chmod 755 /etc/systemd/system/server-stack-cloudflare.service

sudo systemctl daemon-reload

sudo systemctl disable server-stack-cloudflare.service

sudo systemctl stop server-stack-cloudflare.service

sudo systemctl status server-stack-cloudflare.service --no-pager