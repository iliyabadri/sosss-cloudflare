#!/bin/bash

set -eu

SCRIPT_DIR="$(cd -- "$(dirname -- "$(readlink -f -- "$0")")" && pwd)"

cd "${SCRIPT_DIR}"

sudo mkdir -p ./tor/persistence/var/lib/tor

sudo chown -R root:server-stack "${SCRIPT_DIR}"
sudo find "${SCRIPT_DIR}" -type f -exec chmod 660 {} +
sudo find "${SCRIPT_DIR}" -type d -exec chmod 770 {} +

sudo chmod -R 770 \
    build.sh \
    fix-permissions.sh \
    light-build.sh \
    service-install.sh \
    service-start.sh \
    service-stop.sh \
    start.sh \
    stop.sh

