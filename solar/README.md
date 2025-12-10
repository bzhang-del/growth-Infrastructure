Solar — Infrastructure + App

This repo contains OpenTofu (Terraform-compatible) IaC and Ansible playbooks for the Solar SaaS project.

Quick start (local):

1. Install prerequisites:
   - gcloud SDK, OpenTofu (`tofu`), Ansible
   - Authenticate: `gcloud auth login` and `gcloud config set project solar-flow-480714`
2. Create a GCS bucket for Terraform state:
   - `gsutil mb -p solar-flow-480714 gs://solar-flow-480714-tfstate`
3. Provision shared network and subnets:
   - `bash scripts/provision_project.sh`
4. Provision dev, test, staging VMs:
   - `bash scripts/provision_env.sh dev`
   - `bash scripts/provision_env.sh test`
   - `bash scripts/provision_env.sh staging`
5. Deploy Dokploy to Dev:
   - `bash scripts/deploy_dokploy.sh`

Notes:
- Update `configuration/roles/dokploy/defaults/main.yml` with your Dokploy image.
- For Production you should enable Managed Instance Group + Load Balancer; this repo contains an `app-mig-lb` module you can wire into `infrastructure/environments/prod`.
