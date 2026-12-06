import '../../../core/time/business_date.dart';
import 'subscription_view.dart';

/// Aviso de assinatura para o início do app (o mesmo que os e-mails de cobrança dizem).
final class SubscriptionAlert {
  const SubscriptionAlert(this.message, {required this.urgent});

  final String message;

  /// Carência, suspensão ou cancelamento (destaque forte).
  final bool urgent;

  /// `null`: nada a avisar. Admin vê prazos; os demais só que há pendência (sem valores).
  static SubscriptionAlert? of(SubscriptionView view, DateTime now) =>
      switch (view) {
        final AdminSubscriptionView v => _admin(v, now),
        final NeutralSubscriptionView v => _neutral(v),
      };

  static SubscriptionAlert? _admin(AdminSubscriptionView v, DateTime now) {
    final cutoff = v.cutoffAt;
    switch (v.displayStatus) {
      case DisplayStatus.trialing:
        final end = v.trialEndsAt;
        if (end == null || end.difference(now) > const Duration(days: 3)) {
          return null;
        }
        return SubscriptionAlert(
          'O teste grátis termina ${_when(end, now)} (${formatBusinessDate(end)}). '
          'Escolha um plano em Assinatura.',
          urgent: false,
        );
      case DisplayStatus.expiring:
        final end = v.currentPeriodEnd;
        if (end == null) return null;
        return SubscriptionAlert(
          v.cancelAtPeriodEnd
              ? 'A assinatura termina ${_when(end, now)} (${formatBusinessDate(end)}).'
              : 'A assinatura vence ${_when(end, now)} (${formatBusinessDate(end)}). '
                    'Renove em Assinatura.',
          urgent: false,
        );
      case DisplayStatus.grace:
        return SubscriptionAlert(
          cutoff == null
              ? 'Assinatura vencida. Regularize em Assinatura.'
              : 'Assinatura vencida: acesso total até ${formatBusinessDate(cutoff)}. '
                    'Regularize em Assinatura.',
          urgent: true,
        );
      case DisplayStatus.suspended:
        return const SubscriptionAlert(
          'Assinatura suspensa: o app está somente leitura. Regularize em Assinatura.',
          urgent: true,
        );
      case DisplayStatus.canceled:
        return const SubscriptionAlert(
          'Assinatura cancelada. Fale com o suporte para reativar.',
          urgent: true,
        );
      case DisplayStatus.active:
        return null;
    }
  }

  static SubscriptionAlert? _neutral(NeutralSubscriptionView v) {
    if (v.accessMode == AccessMode.readOnly) {
      return const SubscriptionAlert(
        'O app está somente leitura por uma pendência na assinatura. Avise um admin da empresa.',
        urgent: true,
      );
    }
    if (!v.attentionRequired) return null;
    return const SubscriptionAlert(
      'Há uma pendência na assinatura da empresa. Avise um admin.',
      urgent: true,
    );
  }

  static String _when(DateTime end, DateTime now) {
    final hours = end.difference(now).inHours;
    if (hours <= 24) return 'amanhã';
    return 'em ${(hours / 24).ceil()} dias';
  }
}
