#!/bin/bash

set -eu

SCRIPT_DIR="$(cd -- "$(dirname -- "$(readlink -f -- "$0")")" && pwd)"

cd "${SCRIPT_DIR}"

export COMPOSE_PROJECT_NAME=server-stack-cloudflare

docker compose -f ./docker-compose.yml up --force-recreate