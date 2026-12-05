import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/billing/billing_surface.dart';
import '../../../core/design_system/design_system.dart';
import '../../../core/presentation/async_states.dart';
import '../../../core/session/session.dart';
import '../../../core/time/business_date.dart';
import '../../subscription/application/subscription_providers.dart';
import '../../subscription/domain/plan_offer.dart';
import '../application/billing_providers.dart';
import '../domain/billing_models.dart';

/// `/cobranca/pix/:invoiceId`. Fora da build com UI de cobrança, a rota não mostra nada
/// de pagamento (o conteúdo some na compilação, como o resto da cobrança no iOS).
class PixCheckoutPage extends ConsumerWidget {
  const PixCheckoutPage({super.key, required this.invoiceId});

  final String invoiceId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pagamento')),
      body: !kBillingUiCompiled
          ? const MessageView(title: 'Indisponível nesta versão do app.')
          : ref.watch(sessionControllerProvider) == null
          ? const SignedOutView()
          : PixCheckoutView(invoiceId: invoiceId),
    );
  }
}

/// Conteúdo do checkout Pix: QR, copia e cola e o estado conferido pelo servidor.
class PixCheckoutView extends ConsumerWidget {
  const PixCheckoutView({super.key, required this.invoiceId});

  final String invoiceId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final watch = invoiceWatchProvider(invoiceId);
    // Pago: a assinatura e a lista de faturas mudaram no servidor.
    ref.listen(watch, (previous, next) {
      final was = previous?.value?.status;
      final now = next.value?.status;
      if (now == InvoiceStatus.paid && was != InvoiceStatus.paid) {
        ref.invalidate(subscriptionViewProvider);
        ref.invalidate(invoicesProvider);
      }
    });
    return switch (ref.watch(watch)) {
      AsyncData(value: final invoice) => ListView(
        padding: const EdgeInsets.all(ConcreteSpacing.md),
        children: [_content(context, invoice)],
      ),
      AsyncError(:final error) => ErrorView(
        error: error,
        onRetry: () => ref.invalidate(watch),
      ),
      _ => const LoadingView(),
    };
  }

  Widget _content(BuildContext context, Invoice invoice) {
    return switch (invoice.status) {
      InvoiceStatus.awaitingPayment ||
      InvoiceStatus.pendingGateway => _AwaitingPix(invoice: invoice),
      InvoiceStatus.paid => _Outcome(
        title: 'Pagamento confirmado',
        lines: [
          '${planLabel(invoice.planCode)} · ${invoice.amount.format()}',
          if (invoice.periodEnd != null)
            'Assinatura ativa até ${formatBusinessDate(invoice.periodEnd!)}.',
          'O recibo fica disponível na tela de assinatura.',
        ],
      ),
      InvoiceStatus.expired || InvoiceStatus.canceled => const _Outcome(
        title: 'Este Pix expirou',
        lines: [
          'Nada foi cobrado. Escolha o plano de novo para gerar outro Pix.',
        ],
        marked: true,
      ),
      InvoiceStatus.divergent => const _Outcome(
        title: 'Pagamento em conferência',
        lines: [
          'Recebemos uma confirmação que não bate com esta cobrança.',
          'Nossa equipe já foi avisada e vai resolver. Não pague de novo.',
        ],
        marked: true,
      ),
      InvoiceStatus.refunded ||
      InvoiceStatus.chargedBack ||
      InvoiceStatus.unknown => _Outcome(
        title: invoice.status.label,
        lines: const ['Em caso de dúvida, fale com o suporte.'],
      ),
    };
  }
}

class _AwaitingPix extends StatelessWidget {
  const _AwaitingPix({required this.invoice});

  final Invoice invoice;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final pix = invoice.pix;
    final qrImage = _decodeQr(pix?.qrCodeBase64);
    final code = pix?.qrCode;
    return ConcreteBlock(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Pague com Pix', style: text.headlineSmall),
          const SizedBox(height: ConcreteSpacing.xs),
          Text(
            '${planLabel(invoice.planCode)} · '
            '${invoice.cycle == BillingCycle.annual ? 'anual' : 'mensal'}',
            style: text.bodyMedium,
          ),
          const SizedBox(height: ConcreteSpacing.sm),
          MoneyText(invoice.amount, style: text.headlineMedium),
          const SizedBox(height: ConcreteSpacing.md),
          if (qrImage != null)
            Center(
              child: Semantics(
                label: 'QR code do Pix',
                image: true,
                child: Container(
                  color: Colors.white,
                  padding: const EdgeInsets.all(ConcreteSpacing.sm),
                  child: Image.memory(
                    qrImage,
                    width: 240,
                    height: 240,
                    filterQuality: FilterQuality.none,
                    gaplessPlayback: true,
                  ),
                ),
              ),
            ),
          if (code != null) ...[
            const SizedBox(height: ConcreteSpacing.md),
            Text('Pix copia e cola', style: text.titleSmall),
            const SizedBox(height: ConcreteSpacing.xs),
            SelectableText(code, style: text.bodySmall),
            const SizedBox(height: ConcreteSpacing.sm),
            FilledButton.icon(
              onPressed: () async {
                await Clipboard.setData(ClipboardData(text: code));
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Código copiado.')),
                  );
                }
              },
              icon: const Icon(Icons.copy),
              label: const Text('Copiar código'),
            ),
          ],
          if (code == null && qrImage == null)
            Text('Gerando o Pix…', style: text.bodyMedium),
          const SizedBox(height: ConcreteSpacing.md),
          Text(
            'Válido até ${formatBusinessTime(invoice.expiresAt)} de '
            '${formatBusinessDate(invoice.expiresAt)} (horário de Brasília).',
            style: text.bodySmall,
          ),
          const SizedBox(height: ConcreteSpacing.sm),
          Row(
            children: [
              const SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
              const SizedBox(width: ConcreteSpacing.sm),
              Expanded(
                child: Text(
                  'Aguardando a confirmação do Mercado Pago. Esta tela atualiza sozinha.',
                  style: text.bodySmall,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  static Uint8List? _decodeQr(String? base64) {
    if (base64 == null || base64.isEmpty) return null;
    try {
      return base64Decode(base64);
    } on FormatException {
      return null;
    }
  }
}

class _Outcome extends StatelessWidget {
  const _Outcome({
    required this.title,
    required this.lines,
    this.marked = false,
  });

  final String title;
  final List<String> lines;
  final bool marked;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return ConcreteBlock(
      marked: marked,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: text.headlineSmall),
          const SizedBox(height: ConcreteSpacing.sm),
          for (final line in lines) ...[
            Text(line, style: text.bodyMedium),
            const SizedBox(height: ConcreteSpacing.xs),
          ],
          const SizedBox(height: ConcreteSpacing.sm),
          OutlinedButton(
            onPressed: () => context.go('/cobranca'),
            child: const Text('Voltar para a assinatura'),
          ),
        ],
      ),
    );
  }
}
