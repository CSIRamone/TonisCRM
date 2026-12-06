#!/usr/bin/env bash
# Prova que a UI de preço/planos some da build sem TONIS_BILLING_UI (como a build iOS).
# Compila o web (dart2js faz o mesmo tree-shaking de constantes que o AOT do iOS) com e
# sem a flag e procura textos que só existem na UI de cobrança.
set -euo pipefail
cd "$(dirname "$0")/.."
OUT="$(mktemp -d)"
trap 'rm -rf "$OUT"' EXIT
MARKERS=('Pagar com Pix' 'Pague com Pix' 'Pagar no navegador' 'v1/catalog/plans' 'v1/billing/' 'Economize '
  'Fazer upgrade' 'Cancelar assinatura' 'v1/subscription/cancellation' 'Nome ou razão social')

count() {
  local js="$1" total=0
  for m in "${MARKERS[@]}"; do
    total=$((total + $(grep -cF -- "$m" "$js" || true)))
  done
  echo "$total"
}

flutter build web --release --no-web-resources-cdn -t tool/billing_probe/main.dart \
  --dart-define=TONIS_API_BASE_URL=https://api.example.invalid -o "$OUT/off" >/dev/null
flutter build web --release --no-web-resources-cdn -t tool/billing_probe/main.dart \
  --dart-define=TONIS_API_BASE_URL=https://api.example.invalid \
  --dart-define=TONIS_BILLING_UI=true -o "$OUT/on" >/dev/null

off=$(count "$OUT/off/main.dart.js")
on=$(count "$OUT/on/main.dart.js")
echo "marcadores de cobrança: sem flag=$off, com flag=$on"
if [[ "$on" -eq 0 ]]; then
  echo "ERRO: os marcadores não aparecem nem com a flag; o check não está provando nada." >&2
  exit 1
fi
if [[ "$off" -ne 0 ]]; then
  echo "ERRO: UI de cobrança presente na build sem TONIS_BILLING_UI (iOS)." >&2
  exit 1
fi
echo "OK: UI de cobrança excluída da build sem a flag."
