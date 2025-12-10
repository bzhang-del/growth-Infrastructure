#!/usr/bin/env bash
set -euo pipefail
# Get dev instance IP from terraform outputs
pushd "$(dirname "$0")/.."/infrastructure/environments/dev >/dev/null
DEV_IP=$(tofu output -raw dev_instance_ip 2>/dev/null || terraform output -raw dev_instance_ip 2>/dev/null)
popd >/dev/null
if [ -z "$DEV_IP" ]; then
  echo "Could not read dev_instance_ip from terraform outputs. Ensure you've applied dev environment."
  exit 1
fi
cat > configuration/inventory/hosts.ini <<EOF
[dev]
${DEV_IP} ansible_user=ubuntu ansible_ssh_private_key_file=~/.ssh/id_rsa
EOF

ansible-playbook -i configuration/inventory/hosts.ini configuration/playbooks/deploy-dokploy.yml
