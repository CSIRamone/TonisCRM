# Toni'sCRM - Instruções do Projeto

## Stack
- Dart / Flutter
- Gerenciamento de estado: Riverpod (`flutter_riverpod`, `riverpod_annotation`, `riverpod_generator`)
- Idioma da UI e da comunicação: Português (Brasil). Código (identificadores) em inglês.

## Convenções
- Arquitetura em camadas por feature: `presentation` / `application` / `domain` / `data`.
- Providers com `@riverpod` (code generation); evitar `StateProvider` e `ChangeNotifier` em código novo.
- Models imutáveis (`freezed` + `json_serializable`).
- `ConsumerWidget` / `ConsumerStatefulWidget`; `ref.watch` no `build`, `ref.read` em callbacks.
- Sem lógica de negócio em widgets.
- Rodar `dart format .`, `flutter analyze` e `flutter test` antes de concluir qualquer tarefa.

## Time de agentes (`.github/agents/`)
- `tech-lead`: orquestra o time e delega.
- `product-owner`: requisitos e critérios de aceite.
- `arquiteto`: arquitetura e decisões técnicas.
- `ux-designer`: UX/UI, design system e acessibilidade.
- `dev-flutter`: implementação Dart/Flutter/Riverpod.
- `qa`: testes e qualidade.
- `code-reviewer`: revisão de código.
- `seguranca`: segurança e LGPD.
