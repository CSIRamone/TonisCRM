#!/usr/bin/env bash
# Roda localmente os mesmos gates de segurança do CI. Requer Docker.
# Com Colima, o repositório precisa estar dentro de $HOME (só ele é compartilhado).
set -euo pipefail
cd "$(dirname "$0")/.."

GITLEAKS_IMAGE='ghcr.io/gitleaks/gitleaks:v8.30.1@sha256:c00b6bd0aeb3071cbcb79009cb16a60dd9e0a7c60e2be9ab65d25e6bc8abbb7f'
OSV_IMAGE='ghcr.io/google/osv-scanner:v2.7.1@sha256:a70ffffc2bfd33482953e5d6b64c6fcdb30239717a07b0f0d3ab2859ce3e4cde'
ZIZMOR_IMAGE='ghcr.io/zizmorcore/zizmor:1.33.1@sha256:ecd3ffe6158de1322e05a044ed43749bee12b1dccb7e1a7859bc6ac4b2a1c516'

echo "== Segredos (gitleaks)"
docker run --rm -v "$PWD:/repo" "$GITLEAKS_IMAGE" git /repo --redact --no-banner

echo "== Dependências (OSV-Scanner no pubspec.lock)"
docker run --rm -v "$PWD:/src:ro" "$OSV_IMAGE" scan source /src/pubspec.lock

echo "== Workflows (zizmor)"
docker run --rm -v "$PWD:/repo:ro" "$ZIZMOR_IMAGE" --offline /repo/.github

echo "Todos os gates de segurança passaram."
