/// Primeiros passos (chaves do servidor) com o texto e a tela de cada um.
enum OnboardingStepKind {
  settings('SETTINGS', 'Revise as configurações da empresa', '/configuracoes'),
  team('TEAM', 'Convide a equipe', '/equipe'),
  product('PRODUCT', 'Cadastre seus produtos', '/produtos'),
  customer('CUSTOMER', 'Cadastre ou importe clientes', '/clientes'),
  opportunity('OPPORTUNITY', 'Crie uma oportunidade no funil', '/funil'),
  agenda('AGENDA', 'Agende uma visita ou ligação', '/pauta'),
  sale('SALE', 'Feche a primeira venda', '/vendas');

  const OnboardingStepKind(this.wire, this.label, this.path);

  final String wire;
  final String label;
  final String path;

  static OnboardingStepKind? fromWire(Object? wire) {
    for (final k in values) {
      if (k.wire == wire) return k;
    }
    return null;
  }
}

final class OnboardingStep {
  const OnboardingStep(this.kind, this.done);

  final OnboardingStepKind kind;
  final bool done;
}

final class Onboarding {
  const Onboarding(this.steps);

  /// Passos desconhecidos (servidor mais novo) ficam de fora.
  factory Onboarding.fromJson(Map<String, dynamic> json) => Onboarding([
    for (final s in (json['steps'] as List? ?? const []))
      if (s is Map<String, dynamic>)
        if (OnboardingStepKind.fromWire(s['key']) case final kind?)
          OnboardingStep(kind, s['done'] == true),
  ]);

  final List<OnboardingStep> steps;

  int get done => steps.where((s) => s.done).length;
  bool get complete => steps.every((s) => s.done);
}
