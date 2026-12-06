import 'plan_offer.dart';
import 'subscription_view.dart';

/// O que pagar um plano faria agora, espelhando a regra do servidor (que decide de fato).
enum PlanAction {
  /// Sem período pago em andamento (trial, carência, suspensa): período inteiro.
  pay,

  /// Mesmo plano e ciclo na janela de renovação.
  renew,

  /// Outro plano ou ciclo na janela de renovação: vale no próximo período.
  changeAtRenewal,

  /// Mais vagas, mesmo ciclo, antes da janela: diferença pro-rata.
  upgrade,

  /// Cancelada: pagar reativa.
  reactivate,

  /// Plano menor ou outro ciclo antes da janela: só na renovação.
  waitRenewal,

  /// Mesmo plano e ciclo antes da janela.
  renewalTooEarly,

  /// A renovação já foi paga: trocas valem no novo período.
  renewalPaid,

  /// Não cabe nas vagas em uso.
  doesNotFit,
}

extension PlanActionX on PlanAction {
  /// Dá para gerar a cobrança agora.
  bool get payable => switch (this) {
    PlanAction.pay ||
    PlanAction.renew ||
    PlanAction.changeAtRenewal ||
    PlanAction.upgrade ||
    PlanAction.reactivate => true,
    _ => false,
  };

  /// Texto do botão (só para as ações pagáveis).
  String get buttonLabel => switch (this) {
    PlanAction.renew => 'Renovar com Pix',
    PlanAction.changeAtRenewal => 'Trocar na renovação',
    PlanAction.upgrade => 'Fazer upgrade',
    PlanAction.reactivate => 'Reativar com Pix',
    _ => 'Pagar com Pix',
  };

  /// Explicação quando não dá para pagar agora.
  String? get hint => switch (this) {
    PlanAction.waitRenewal =>
      'Disponível na renovação, a partir de 7 dias antes do vencimento.',
    PlanAction.renewalTooEarly =>
      'A renovação abre 7 dias antes do vencimento.',
    PlanAction.renewalPaid =>
      'Renovação já paga. Trocas valem no novo período.',
    _ => null,
  };
}

/// Decide a ação de [plan] no [cycle] para a assinatura [view] em [now].
///
/// [currentSeatLimit] é o limite de vagas do plano atual (do catálogo); `null` quando o
/// plano atual não está à venda (trial).
PlanAction planAction({
  required AdminSubscriptionView view,
  required PlanOffer plan,
  required BillingCycle cycle,
  required DateTime now,
  int? currentSeatLimit,
}) {
  if (plan.seatLimit < view.seats.used) return PlanAction.doesNotFit;
  if (view.displayStatus == DisplayStatus.canceled) {
    return PlanAction.reactivate;
  }
  final end = view.currentPeriodEnd;
  final inPaidPeriod =
      (view.displayStatus == DisplayStatus.active ||
          view.displayStatus == DisplayStatus.expiring) &&
      end != null &&
      end.isAfter(now);
  if (!inPaidPeriod) return PlanAction.pay;
  final start = view.currentPeriodStart;
  if (start != null && start.isAfter(now)) return PlanAction.renewalPaid;
  final same = plan.code == view.planCode && cycle == view.cycle;
  // "A vencer" é derivado no servidor: é a janela de renovação (D-7).
  if (view.displayStatus == DisplayStatus.expiring) {
    return same ? PlanAction.renew : PlanAction.changeAtRenewal;
  }
  if (same) return PlanAction.renewalTooEarly;
  final bigger = plan.seatLimit > (currentSeatLimit ?? 0);
  return bigger && cycle == view.cycle
      ? PlanAction.upgrade
      : PlanAction.waitRenewal;
}

/// Motivos de cancelamento (lista fixa do contrato).
enum CancelReason {
  tooExpensive('TOO_EXPENSIVE', 'Está caro para nós'),
  notUsing('NOT_USING', 'Não estamos usando'),
  missingFeatures('MISSING_FEATURES', 'Falta algo de que precisamos'),
  switchedTool('SWITCHED_TOOL', 'Mudamos para outra ferramenta'),
  closingBusiness('CLOSING_BUSINESS', 'A empresa vai encerrar'),
  other('OTHER', 'Outro motivo');

  const CancelReason(this.wire, this.label);

  final String wire;
  final String label;
}

/// Pode pedir cancelamento? (só o titular; o servidor confere.)
bool canCancel(AdminSubscriptionView view, {required bool isOwner}) =>
    isOwner &&
    !view.cancelAtPeriodEnd &&
    view.displayStatus != DisplayStatus.canceled;

/// Cancelar agora corta o acesso na hora? (carência e suspensão não têm período pago.)
bool cancelIsImmediate(AdminSubscriptionView view) =>
    view.displayStatus == DisplayStatus.grace ||
    view.displayStatus == DisplayStatus.suspended;

/// Até quando o acesso segue se o cancelamento for agendado.
DateTime? accessUntilIfCanceled(AdminSubscriptionView view) =>
    view.displayStatus == DisplayStatus.trialing
    ? view.trialEndsAt
    : view.currentPeriodEnd;
