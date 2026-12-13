#!/bin/bash

set -eu

sudo systemctl disable server-stack-cloudflare.service

sudo systemctl stop server-stack-cloudflare.service

sudo systemctl status server-stack-cloudflare.service --no-pager