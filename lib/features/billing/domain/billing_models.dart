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

/// `ChargeKind`: período inteiro (primeiro pagamento, renovação, reativação) ou
/// diferença pro-rata de um upgrade até o fim do período.
enum ChargeKind {
  @JsonValue('PERIOD')
  period,
  @JsonValue('UPGRADE')
  upgrade,
}

/// Cálculo do upgrade, feito no servidor (só para mostrar).
@freezed
abstract class Proration with _$Proration {
  const factory Proration({
    required int remainingDays,
    required int periodDays,
    required DateTime periodEnd,
  }) = _Proration;

  factory Proration.fromJson(Map<String, dynamic> json) =>
      _$ProrationFromJson(json);
}

/// Espelho de `Quote`: o valor vem do servidor; o app nunca envia valor.
@freezed
abstract class Quote with _$Quote {
  const factory Quote({
    required String quoteId,
    @JsonKey(unknownEnumValue: ChargeKind.period)
    @Default(ChargeKind.period)
    ChargeKind kind,
    required String planCode,
    required BillingCycle cycle,
    @MoneyJsonConverter() required Money amount,
    required DateTime expiresAt,
    Proration? proration,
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
    @JsonKey(unknownEnumValue: ChargeKind.period)
    @Default(ChargeKind.period)
    ChargeKind kind,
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

/// Espelho de `BillingProfile`: dados de faturamento (saem no recibo). `version` 0 = vazio.
@freezed
abstract class BillingProfile with _$BillingProfile {
  const BillingProfile._();

  const factory BillingProfile({
    String? legalName,
    String? documentType,
    String? document,
    String? email,
    String? postalCode,
    String? street,
    String? streetNumber,
    String? complement,
    String? district,
    String? city,
    String? state,
    @Default(0) int version,
    DateTime? updatedAt,
  }) = _BillingProfile;

  factory BillingProfile.fromJson(Map<String, dynamic> json) =>
      _$BillingProfileFromJson(json);

  bool get isEmpty => version == 0;
}

/// Corpo de `SaveBillingProfileRequest`. O servidor normaliza e valida (CPF/CNPJ, CEP, UF).
final class BillingProfileInput {
  const BillingProfileInput({
    required this.legalName,
    required this.document,
    required this.version,
    this.email,
    this.postalCode,
    this.street,
    this.streetNumber,
    this.complement,
    this.district,
    this.city,
    this.state,
  });

  final String legalName;
  final String document;
  final int version;
  final String? email;
  final String? postalCode;
  final String? street;
  final String? streetNumber;
  final String? complement;
  final String? district;
  final String? city;
  final String? state;

  Map<String, dynamic> toJson() {
    String? blank(String? s) => s == null || s.trim().isEmpty ? null : s.trim();
    return {
      'legalName': legalName.trim(),
      'document': document.trim(),
      'email': blank(email),
      'postalCode': blank(postalCode),
      'street': blank(street),
      'streetNumber': blank(streetNumber),
      'complement': blank(complement),
      'district': blank(district),
      'city': blank(city),
      'state': blank(state),
      'version': version,
    };
  }
}
