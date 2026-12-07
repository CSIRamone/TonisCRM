#!/usr/bin/env bash
# Builds de release das três superfícies. URLs não são segredo (dart-define); senhas e chaves
# nunca passam por aqui (keystore em android/key.properties, assinatura iOS no Xcode/CI).
#
#   TONIS_API_BASE_URL=https://api.exemplo.com.br \
#   TONIS_WEB_PORTAL_URL=https://app.exemplo.com.br \
#   scripts/build-release.sh android|ios|web
#
# Regras fixas (não aceitam opção):
#   - Android (APK direto, fora da Google Play): com a UI de cobrança (checkoutLink).
#   - iOS: SEM TONIS_BILLING_UI. A UI de pagamento fica fora do binário (Apple 2.5.19/3.1.1).
#   - Web: com a UI de cobrança (portal /cobranca), sem CDN (fontes e CanvasKit locais).
set -euo pipefail
cd "$(dirname "$0")/.."

target="${1:-}"
: "${TONIS_API_BASE_URL:?defina TONIS_API_BASE_URL (https)}"
if [[ "$TONIS_API_BASE_URL" != https://* ]]; then
  echo "ERRO: TONIS_API_BASE_URL precisa ser HTTPS." >&2
  exit 1
fi
common=(--release --dart-define=TONIS_API_BASE_URL="$TONIS_API_BASE_URL")

case "$target" in
  android)
    : "${TONIS_WEB_PORTAL_URL:?defina TONIS_WEB_PORTAL_URL (https), usado pelo checkoutLink}"
    if [[ ! -f android/key.properties ]]; then
      echo "ERRO: falta android/key.properties (keystore de release). Nunca assine com a chave de debug." >&2
      exit 1
    fi
    flutter build apk "${common[@]}" --dart-define=TONIS_WEB_PORTAL_URL="$TONIS_WEB_PORTAL_URL" \
      --dart-define=TONIS_BILLING_UI=true --obfuscate --split-debug-info=build/symbols/android
    apk=build/app/outputs/flutter-apk/app-release.apk
    echo "APK: $apk"
    echo "SHA-256 (publique junto com a versão no backoffice): $(shasum -a 256 "$apk" | cut -d' ' -f1)"
    ;;
  ios)
    # Sem TONIS_BILLING_UI de propósito. Assinatura e envio pelo Xcode/CI (sem segredos aqui).
    flutter build ipa "${common[@]}" --obfuscate --split-debug-info=build/symbols/ios "${@:2}"
    ;;
  web)
    : "${TONIS_WEB_PORTAL_URL:?defina TONIS_WEB_PORTAL_URL (https)}"
    flutter build web "${common[@]}" --no-web-resources-cdn \
      --dart-define=TONIS_WEB_PORTAL_URL="$TONIS_WEB_PORTAL_URL" --dart-define=TONIS_BILLING_UI=true
    ;;
  *)
    echo "uso: scripts/build-release.sh android|ios|web" >&2
    exit 2
    ;;
esac
