import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/money/money.dart';
import '../../../core/money/money_json.dart';
import '../../subscription/domain/plan_offer.dart';

part 'billing_models.freezed.dart';
part 'billing_models.g.dart';

/// Espelho de `InvoiceStatus` no contrato. Valor desconhecido vira [unknown].
enum InvoiceStatus {
  @JsonValue('PENDING_GATEWAY')
  pendingGateway,
  @JsonValue('AWAITING_PAYMENT')
  awaitingPayment,
  @JsonValue('PAID')
  paid,
  @JsonValue('EXPIRED')
  expired,
  @JsonValue('CANCELED')
  canceled,
  @JsonValue('REFUNDED')
  refunded,
  @JsonValue('CHARGED_BACK')
  chargedBack,
  @JsonValue('DIVERGENT')
  divergent,
  unknown;

  /// Ainda pode virar pago: a tela continua consultando.
  bool get isOpen => this == pendingGateway || this == awaitingPayment;

  /// Tem recibo (o pagamento aconteceu, mesmo que estornado depois).
  bool get hasReceipt =>
      this == paid || this == refunded || this == chargedBack;

  String get label => switch (this) {
    pendingGateway => 'Gerando Pix',
    awaitingPayment => 'Aguardando pagamento',
    paid => 'Paga',
    expired => 'Pix expirado',
    canceled => 'Cancelada',
    refunded => 'Estornada',
    chargedBack => 'Contestada',
    divergent => 'Em conferência',
    unknown => 'Em processamento',
  };
}

/// Espelho de `Quote`: o valor vem do servidor; o app nunca envia valor.
@freezed
abstract class Quote with _$Quote {
  const factory Quote({
    required String quoteId,
    required String planCode,
    required BillingCycle cycle,
    @MoneyJsonConverter() required Money amount,
    required DateTime expiresAt,
  }) = _Quote;

  factory Quote.fromJson(Map<String, dynamic> json) => _$QuoteFromJson(json);
}

/// Espelho de `PixData`: só existe enquanto a fatura aguarda pagamento.
@freezed
abstract class PixData with _$PixData {
  const factory PixData({
    String? qrCode,
    String? qrCodeBase64,
    String? ticketUrl,
  }) = _PixData;

  factory PixData.fromJson(Map<String, dynamic> json) =>
      _$PixDataFromJson(json);
}

/// Espelho de `Invoice`.
@freezed
abstract class Invoice with _$Invoice {
  const factory Invoice({
    required String invoiceId,
    required int number,
    @JsonKey(unknownEnumValue: InvoiceStatus.unknown)
    required InvoiceStatus status,
    required String planCode,
    required BillingCycle cycle,
    @MoneyJsonConverter() required Money amount,
    required DateTime createdAt,
    required DateTime expiresAt,
    DateTime? paidAt,
    DateTime? periodStart,
    DateTime? periodEnd,
    PixData? pix,
  }) = _Invoice;

  factory Invoice.fromJson(Map<String, dynamic> json) =>
      _$InvoiceFromJson(json);
}
