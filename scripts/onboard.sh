#!/usr/bin/env bash
# Onboard a repo that "Used this template": set the VPS deploy secrets (pulled from SOPS),
# enable GitHub Pages (Actions source), and tag it for the portal. Idempotent.
# Run from a machine with `gh` (authed) + `sops` + the vps_deploy_key entry in SOPS.
#
#   ./scripts/onboard.sh <repo-name>           # assumes owner = labaccessnow
#   ./scripts/onboard.sh labaccessnow/<repo>   # explicit owner/repo
set -euo pipefail

ARG="${1:?usage: onboard.sh <repo-name|owner/repo>}"
REPO="$ARG"; [[ "$ARG" == */* ]] || REPO="labaccessnow/$ARG"
SOPS="${SOPS:-/home/james/.local/bin/sops}"
SEC="${SEC:-/home/james/proxmox-automation/secrets/secrets.sops.json}"

dec() { "$SOPS" -d "$SEC" | jq -r "$1"; }

echo "Onboarding $REPO ..."
dec '.vps_deploy_key.private_key' | gh secret set VPS_DEPLOY_SSH_KEY --repo "$REPO"
gh secret set VPS_HOST --repo "$REPO" -b "$(dec '.vps_deploy_key.host')"
gh secret set VPS_USER --repo "$REPO" -b "$(dec '.vps_deploy_key.user')"
gh api -X POST "repos/$REPO/pages" -f build_type=workflow >/dev/null 2>&1 || true   # ok if already enabled
gh repo edit "$REPO" --add-topic labaccessnow-showcase

echo "Done: secrets set, Pages = GitHub Actions, topic labaccessnow-showcase added."
echo "Edit mkdocs.yml + docs/, then push — live at github.labaccessnow.com/${REPO##*/}/"
