# Toni's CRM (app)

App Flutter (Android, iOS e web) do Toni's CRM. O plano completo está em `CLAUDE.md`.
O backend fica em `../tonis-crm-api` e o contrato da API em `../tonis-crm-api/api/openapi.yaml`.

## Stack

Flutter 3.35 / Dart 3.9, Riverpod 3 com codegen, freezed 3 + json_serializable, go_router.
Camadas por feature: `presentation` / `application` / `domain` / `data`.

## Comandos

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
dart format .
flutter analyze
flutter test
```

> **Atenção:** o `flutter test` quebra quando o caminho da pasta tem apóstrofo (como
> `Toni'sCRM`): o Flutter gera código com o caminho sem escapar. Renomeie a pasta (ex.
> `tonis-crm-app`) ou rode os testes de uma cópia em outro caminho. O CI não é afetado.

## API

O app fala com o `tonis-crm-api` pela URL de `--dart-define=TONIS_API_BASE_URL`
(padrão `http://localhost:8080`; no emulador Android use `http://10.0.2.2:8080`).
Build de release recusa URL que não seja HTTPS.

Na abertura, o app consulta `GET /v1/meta/client-config`. Se a versão instalada for menor
que a mínima, mostra a tela de atualização obrigatória (no Android, com o link HTTPS do
APK). Sem conexão, o app segue normalmente.

Teste ponta a ponta contra a API real (suba a API antes com `./mvnw spring-boot:test-run`):

```bash
TONIS_LIVE_API=http://localhost:8080 flutter test test/live
```

Para o app web chamar a API pelo navegador, a origem dele precisa estar em
`TONIS_WEB_ALLOWED_ORIGINS` no backend (ex. `http://localhost:5173`).

## Builds

| Plataforma | Comando |
|---|---|
| Web | `flutter build web --no-web-resources-cdn --dart-define=TONIS_BILLING_UI=true` |
| Android (APK direto, fora da Google Play) | `flutter build apk --dart-define=TONIS_BILLING_UI=true` |
| iOS | `flutter build ipa` (**nunca** com `TONIS_BILLING_UI`) |

`TONIS_BILLING_UI` controla, em tempo de compilação, se a UI de pagamento existe na build.
O padrão é `false`, então a build iOS nunca contém tela de pagamento (Apple 2.5.19/3.1.1).
O servidor ainda decide a superfície (`billing.surface`) e o app aplica o menor privilégio.

## Gates de segurança

Rodam no CI (`.github/workflows/flutter.yml`) e localmente com `./scripts/security-check.sh`:
OSV-Scanner no `pubspec.lock`, gitleaks no histórico completo (regras em `.gitleaks.toml`)
e zizmor nos workflows. A análise estática estrita do Dart faz o papel de SAST.

## Design system "Concreto"

`lib/core/design_system/design_system.dart` exporta tema, cores, espaçamentos e componentes
(`ConcreteBlock`, `MetricTile`, `MoneyText`, `StatusBadge`, `OfflineBanner`). A tela inicial é
uma galeria com um painel de exemplo. Fontes IBM Plex (OFL) servidas pelo próprio app.
