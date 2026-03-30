#!/usr/bin/env bash
set -euo pipefail

DEPLOY_DIR="/opt/terraform-deploy"
TF_VERSION="${TF_VERSION:-1.7.5}"

echo "==> Cleaning previous deployment"
rm -rf "${DEPLOY_DIR}"
mkdir -p "${DEPLOY_DIR}"

# Install Terraform if not present or version mismatch
if ! command -v terraform &>/dev/null || [[ "$(terraform version -json | python3 -c 'import sys,json; print(json.load(sys.stdin)["terraform_version"])')" != "${TF_VERSION}" ]]; then
  echo "==> Installing Terraform ${TF_VERSION}"
  curl -sSLo /tmp/terraform.zip \
    "https://releases.hashicorp.com/terraform/${TF_VERSION}/terraform_${TF_VERSION}_linux_amd64.zip"
  unzip -qo /tmp/terraform.zip -d /usr/local/bin
  rm /tmp/terraform.zip
fi

terraform version
echo "==> before_install complete"
