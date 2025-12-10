#!/usr/bin/env bash
set -euo pipefail
ENV=${1:-}
if [ -z "$ENV" ]; then
  echo "usage: $0 dev|test|staging|prod"
  exit 1
fi
cd "$(dirname "$0")/.."/infrastructure/environments/$ENV
echo "Provisioning environment: $ENV"
tofu init
tofu plan -out=tfplan
tofu apply -auto-approve tfplan
