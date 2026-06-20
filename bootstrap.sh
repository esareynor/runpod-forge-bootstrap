#!/usr/bin/env bash
# Generic RunPod bootstrap (no personal data).
# Clones a (possibly private) repo using GH_TOKEN, then runs its provisioning.sh.
#
# Usage: set the pod's PROVISIONING_SCRIPT to the raw URL of this file, and pass:
#   GH_TOKEN  = GitHub fine-grained PAT (Contents: Read-only)   [RunPod Secret]
#   GH_REPO   = owner/repo to clone                              [pod env]
#   REPO_DIR  = optional clone destination (default /opt/runpod-repo)
set -euo pipefail

: "${GH_TOKEN:?GH_TOKEN env required}"
: "${GH_REPO:?GH_REPO env required (owner/repo)}"
DEST="${REPO_DIR:-/opt/runpod-repo}"

echo "[bootstrap] cloning ${GH_REPO} -> ${DEST}"
rm -rf "$DEST"
git clone --depth 1 "https://oauth2:${GH_TOKEN}@github.com/${GH_REPO}.git" "$DEST"

echo "[bootstrap] running provisioning.sh"
bash "${DEST}/provisioning.sh"

echo "[bootstrap] done"
