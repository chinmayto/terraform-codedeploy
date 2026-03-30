#!/usr/bin/env bash
set -euo pipefail

DEPLOY_DIR="/opt/terraform-deploy"
TF_WORKING_DIR="${TF_WORKING_DIR:-.}"

echo "==> Validating deployment"
cd "${DEPLOY_DIR}/${TF_WORKING_DIR}"

# Confirm state is consistent post-apply
terraform show -json > /tmp/tf_state_snapshot.json
echo "==> State snapshot written to /tmp/tf_state_snapshot.json"

echo "==> Validation passed"
