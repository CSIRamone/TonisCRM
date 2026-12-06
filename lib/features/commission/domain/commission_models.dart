import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/money/money.dart';
import '../../../core/money/money_json.dart';

part 'commission_models.freezed.dart';
part 'commission_models.g.dart';

enum Segment {
  @JsonValue('B2B')
  b2b('B2B', 'Vende para empresas'),
  @JsonValue('B2C')
  b2c('B2C', 'Vende para pessoas'),
  @JsonValue('BOTH')
  both('Ambos', 'Empresas e pessoas');

  const Segment(this.label, this.detail);

  final String label;
  final String detail;

  String get wire => switch (this) {
    b2b => 'B2B',
    b2c => 'B2C',
    both => 'BOTH',
  };
}

enum CommissionBase {
  @JsonValue('GROSS')
  gross('Valor bruto dos itens', 'O desconto não reduz a comissão.'),
  @JsonValue('NET_OF_DISCOUNT')
  netOfDiscount('Valor com desconto', 'Itens menos o desconto da venda.');

  const CommissionBase(this.label, this.detail);

  final String label;
  final String detail;

  String get wire => switch (this) {
    gross => 'GROSS',
    netOfDiscount => 'NET_OF_DISCOUNT',
  };
}

/// Configuração vigente da empresa. Cada alteração cria uma versão nova no servidor.
@freezed
abstract class OrgSettings with _$OrgSettings {
  const factory OrgSettings({
    required int version,
    @JsonKey(unknownEnumValue: Segment.both) required Segment segment,
    @JsonKey(unknownEnumValue: CommissionBase.gross)
    required CommissionBase commissionBase,
    required int defaultCommissionBps,
    required bool goalsEnabled,
    DateTime? updatedAt,
  }) = _OrgSettings;

  factory OrgSettings.fromJson(Map<String, dynamic> json) =>
      _$OrgSettingsFromJson(json);
}

enum RuleScope {
  @JsonValue('SELLER')
  seller,
  @JsonValue('CUSTOMER')
  customer;

  /// Segmento do caminho em `/v1/commission-rules/{scope}/{id}`.
  String get path => switch (this) {
    seller => 'seller',
    customer => 'customer',
  };
}

@freezed
abstract class CommissionRule with _$CommissionRule {
  const factory CommissionRule({
    required RuleScope scope,
    required String targetId,
    required int rateBps,
    required DateTime since,
  }) = _CommissionRule;

  factory CommissionRule.fromJson(Map<String, dynamic> json) =>
      _$CommissionRuleFromJson(json);
}

enum CommissionStatus {
  @JsonValue('PENDING')
  pending('PENDENTE', 'Pendentes'),
  @JsonValue('AWAITING_SECOND_APPROVAL')
  awaitingSecondApproval('AGUARDA 2ª APROVAÇÃO', 'Aguardando 2ª aprovação'),
  @JsonValue('APPROVED')
  approved('APROVADA', 'Aprovadas'),
  @JsonValue('REJECTED')
  rejected('RECUSADA', 'Recusadas'),
  @JsonValue('CANCELED')
  canceled('ESTORNADA', 'Estornadas');

  const CommissionStatus(this.label, this.filterLabel);

  final String label;
  final String filterLabel;

  String get wire => switch (this) {
    pending => 'PENDING',
    awaitingSecondApproval => 'AWAITING_SECOND_APPROVAL',
    approved => 'APPROVED',
    rejected => 'REJECTED',
    canceled => 'CANCELED',
  };
}

enum RuleSource {
  @JsonValue('CUSTOMER')
  customer('regra do cliente'),
  @JsonValue('SELLER')
  seller('regra do vendedor'),
  @JsonValue('DEFAULT')
  standard('padrão da empresa');

  const RuleSource(this.label);

  final String label;
}

/// Comissão lançada no fechamento da venda. Os valores são o snapshot do servidor.
@freezed
abstract class CommissionEntry with _$CommissionEntry {
  const factory CommissionEntry({
    required String commissionId,
    required String saleId,
    required String sellerId,
    String? customerId,
    required DateTime closedAt,
    @MoneyJsonConverter() required Money itemsGross,
    @MoneyJsonConverter() required Money discount,
    @MoneyJsonConverter() required Money freight,
    @MoneyJsonConverter() required Money taxes,
    @JsonKey(unknownEnumValue: CommissionBase.gross)
    required CommissionBase commissionBase,
    @MoneyJsonConverter() required Money base,
    @JsonKey(unknownEnumValue: RuleSource.standard)
    required RuleSource ruleSource,
    required int rateBps,
    @MoneyJsonConverter() required Money commission,
    // Estado desconhecido não oferece ação nenhuma.
    @JsonKey(unknownEnumValue: CommissionStatus.approved)
    required CommissionStatus status,
    required bool selfApproval,
    String? firstApprovedBy,
    String? approvedBy,
    DateTime? approvedAt,
    String? rejectedBy,
    String? rejectReason,
  }) = _CommissionEntry;

  factory CommissionEntry.fromJson(Map<String, dynamic> json) =>
      _$CommissionEntryFromJson(json);
}

/// Taxas em pontos-base (1% = 100), sem `double`.
abstract final class Bps {
  static const max = 10000;

  /// `525` → `5,25%`; `500` → `5%`; `550` → `5,5%`.
  static String format(int bps) {
    final whole = bps ~/ 100;
    final frac = bps % 100;
    if (frac == 0) return '$whole%';
    final digits = frac.toString().padLeft(2, '0');
    return '$whole,${digits.endsWith('0') ? digits[0] : digits}%';
  }

  /// Texto do campo (`5`, `5,25`, `5.5`) em pontos-base; `null` se inválido ou acima de 100%.
  static int? parse(String input) {
    final match = RegExp(
      r'^(\d{1,3})(?:[.,](\d{1,2}))?$',
    ).firstMatch(input.trim().replaceAll('%', '').trim());
    if (match == null) return null;
    final whole = int.parse(match.group(1)!);
    final frac = int.parse((match.group(2) ?? '0').padRight(2, '0'));
    final bps = whole * 100 + frac;
    return bps > max ? null : bps;
  }

  /// Valor inicial do campo: `525` → `5,25`.
  static String toInput(int bps) => format(bps).replaceAll('%', '');
}
