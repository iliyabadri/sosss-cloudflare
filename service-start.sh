#!/bin/bash

set -eu

sudo systemctl enable --now server-stack-cloudflare.service

sudo systemctl status server-stack-cloudflare.service --no-pager