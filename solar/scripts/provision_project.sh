#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."/infrastructure/environments/project
echo "Running OpenTofu init/plan/apply for project environment (shared VPC)"
tofu init
tofu plan -out=tfplan
tofu apply -auto-approve tfplan
