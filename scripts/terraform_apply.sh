#!/usr/bin/env bash
set -euo pipefail

DEPLOY_DIR="/opt/terraform-deploy"
TF_WORKING_DIR="${TF_WORKING_DIR:-.}"
PLAN_FILE="tfplan"

echo "==> Starting terraform apply"
cd "${DEPLOY_DIR}/${TF_WORKING_DIR}"

if [[ ! -f "${PLAN_FILE}" ]]; then
  echo "ERROR: tfplan not found in ${DEPLOY_DIR}/${TF_WORKING_DIR}" >&2
  exit 1
fi

terraform apply -input=false -auto-approve "${PLAN_FILE}"

echo "==> terraform apply complete"
