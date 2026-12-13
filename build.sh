#!/bin/bash

set -eu

SCRIPT_DIR="$(cd -- "$(dirname -- "$(readlink -f -- "$0")")" && pwd)"

cd "${SCRIPT_DIR}"

export COMPOSE_PROJECT_NAME=server-stack-cloudflare

HTTPS_PROXY=http://127.0.0.1:8118 \
HTTP_PROXY=http://127.0.0.1:8118 \
https_proxy=http://127.0.0.1:8118 \
http_proxy=http://127.0.0.1:8118 \
docker compose -f ./docker-compose.yml build --no-cache  