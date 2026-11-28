#!/usr/bin/env bash
# One-time setup. Then connect this repo in the Fly dashboard (quack-umami > Deployments) to deploy on push.
set -e
fly apps create quack-umami
fly secrets set APP_SECRET="$(openssl rand -hex 32)" -a quack-umami --stage
fly deploy --ha=false
