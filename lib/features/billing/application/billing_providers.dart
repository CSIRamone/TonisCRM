import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/meta/application/client_config_refresh.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/network/network_providers.dart';
import '../../subscription/domain/plan_offer.dart';
import '../data/billing_repository.dart';
import '../domain/billing_models.dart';

part 'billing_providers.g.dart';

@Riverpod(keepAlive: true)
BillingRepository billingRepository(Ref ref) =>
    BillingRepository(ref.watch(apiClientProvider));

/// Últimas faturas da empresa (só admins; o servidor confere o papel).
@riverpod
Future<List<Invoice>> invoices(Ref ref) =>
    ref.watch(billingRepositoryProvider).invoices();

/// Dados de faturamento da empresa (só admins).
@riverpod
Future<BillingProfile> billingProfile(Ref ref) =>
    ref.watch(billingRepositoryProvider).profile();

/// Grava os dados de faturamento e atualiza a leitura.
@riverpod
class BillingProfileSaver extends _$BillingProfileSaver {
  @override
  bool build() => false;

  Future<BillingProfile> save(BillingProfileInput input) async {
    state = true;
    try {
      final saved = await ref
          .read(billingRepositoryProvider)
          .saveProfile(input);
      ref.invalidate(billingProfileProvider);
      return saved;
    } finally {
      if (ref.mounted) state = false;
    }
  }
}

/// Intervalo do polling do Pix: 3 s no primeiro minuto, depois 10 s.
Duration pixPollInterval(Duration elapsed) =>
    elapsed < const Duration(minutes: 1)
    ? const Duration(seconds: 3)
    : const Duration(seconds: 10);

/// Para de consultar quando o Pix venceu há mais que isto (o servidor marca EXPIRED depois).
const kPixPollGraceAfterExpiry = Duration(minutes: 5);

/// Acompanha uma fatura até ela sair dos estados abertos.
///
/// O servidor reconsulta o Mercado Pago no máximo a cada 15 s, então o polling é barato.
/// O app nunca decide que pagou: só mostra o estado que o servidor conferiu.
@riverpod
class InvoiceWatch extends _$InvoiceWatch {
  Timer? _timer;
  late DateTime _startedAt;

  @override
  Future<Invoice> build(String invoiceId) async {
    ref.onDispose(() => _timer?.cancel());
    _startedAt = ref.read(nowProvider)();
    final invoice = await ref
        .read(billingRepositoryProvider)
        .invoice(invoiceId);
    _schedule(invoice);
    return invoice;
  }

  void _schedule(Invoice invoice) {
    _timer?.cancel();
    final now = ref.read(nowProvider)();
    if (!invoice.status.isOpen ||
        now.isAfter(invoice.expiresAt.add(kPixPollGraceAfterExpiry))) {
      return;
    }
    _timer = Timer(pixPollInterval(now.difference(_startedAt)), _poll);
  }

  Future<void> _poll() async {
    try {
      final invoice = await ref
          .read(billingRepositoryProvider)
          .invoice(invoiceId);
      if (!ref.mounted) return;
      state = AsyncData(invoice);
      _schedule(invoice);
    } on Object {
      // Falha passageira (rede): mantém o último estado e tenta de novo.
      if (!ref.mounted) return;
      final last = state.value;
      if (last != null) _schedule(last);
    }
  }
}

/// Resultado de iniciar o pagamento: cotação a confirmar ou cobrança já aberta.
sealed class CheckoutStep {
  const CheckoutStep();
}

final class ConfirmQuote extends CheckoutStep {
  const ConfirmQuote(this.quote);
  final Quote quote;
}

final class OpenCharge extends CheckoutStep {
  const OpenCharge(this.invoice);
  final Invoice invoice;
}

/// Fluxo de pagamento: cotar (valor do servidor), confirmar e gerar o Pix.
@riverpod
class PixCheckout extends _$PixCheckout {
  @override
  bool build() => false; // true enquanto há uma chamada em andamento.

  Future<T> _busy<T>(Future<T> Function() action) async {
    state = true;
    try {
      return await action();
    } finally {
      if (ref.mounted) state = false;
    }
  }

  /// Cota o plano. Se já existe um Pix aberto, devolve-o para o usuário continuar nele.
  Future<CheckoutStep> start({
    required String planCode,
    required BillingCycle cycle,
  }) => _busy(() async {
    final repo = ref.read(billingRepositoryProvider);
    final open = await _openCharge(repo);
    if (open != null) return OpenCharge(open);
    return ConfirmQuote(await repo.quote(planCode: planCode, cycle: cycle));
  });

  /// Gera o Pix da cotação confirmada. Repetir com a mesma cotação é seguro (mesma fatura).
  Future<Invoice> pay(Quote quote) => _busy(() async {
    final repo = ref.read(billingRepositoryProvider);
    try {
      final invoice = await repo.createPixCharge(quote.quoteId);
      ref.invalidate(invoicesProvider);
      return invoice;
    } on ApiProblem catch (e) {
      if (e.code == 'open-charge-exists') {
        final open = await _openCharge(repo);
        if (open != null) return open;
      }
      rethrow;
    }
  });

  Future<Invoice?> _openCharge(BillingRepository repo) async {
    final now = ref.read(nowProvider)();
    for (final invoice in await repo.invoices()) {
      if (invoice.status == InvoiceStatus.awaitingPayment &&
          invoice.expiresAt.isAfter(now)) {
        return invoice;
      }
    }
    return null;
  }
}
