import 'package:freezed_annotation/freezed_annotation.dart';

part 'customer_models.freezed.dart';
part 'customer_models.g.dart';

enum CustomerKind {
  @JsonValue('PERSON')
  person('Pessoa física', 'CPF'),
  @JsonValue('COMPANY')
  company('Pessoa jurídica', 'CNPJ');

  const CustomerKind(this.label, this.documentLabel);

  final String label;
  final String documentLabel;

  String get wire => switch (this) {
    person => 'PERSON',
    company => 'COMPANY',
  };
}

@freezed
abstract class CustomerAddress with _$CustomerAddress {
  const factory CustomerAddress({
    String? postalCode,
    String? street,
    String? number,
    String? complement,
    String? district,
    String? city,
    String? state,
  }) = _CustomerAddress;

  factory CustomerAddress.fromJson(Map<String, dynamic> json) =>
      _$CustomerAddressFromJson(json);
}

@freezed
abstract class CustomerContact with _$CustomerContact {
  const factory CustomerContact({
    required String name,
    String? role,
    String? email,
    String? phone,
  }) = _CustomerContact;

  factory CustomerContact.fromJson(Map<String, dynamic> json) =>
      _$CustomerContactFromJson(json);
}

/// Cliente completo (`GET /v1/customers/{id}`).
@freezed
abstract class Customer with _$Customer {
  const factory Customer({
    required String customerId,
    @JsonKey(unknownEnumValue: CustomerKind.person) required CustomerKind kind,
    required String name,
    String? tradeName,
    String? document,
    String? email,
    String? phone,
    @Default(CustomerAddress()) CustomerAddress address,
    @Default(<String>[]) List<String> tags,
    String? notes,
    @Default(<CustomerContact>[]) List<CustomerContact> contacts,
    required String ownerId,
    required int version,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool archived,
    required bool anonymized,
  }) = _Customer;

  factory Customer.fromJson(Map<String, dynamic> json) =>
      _$CustomerFromJson(json);
}

/// Linha da lista de clientes.
@freezed
abstract class CustomerSummary with _$CustomerSummary {
  const factory CustomerSummary({
    required String customerId,
    @JsonKey(unknownEnumValue: CustomerKind.person) required CustomerKind kind,
    required String name,
    String? tradeName,
    String? document,
    String? phone,
    String? city,
    String? state,
    @Default(<String>[]) List<String> tags,
    required String ownerId,
    required bool archived,
  }) = _CustomerSummary;

  factory CustomerSummary.fromJson(Map<String, dynamic> json) =>
      _$CustomerSummaryFromJson(json);
}

final class CustomerPage {
  const CustomerPage({required this.items, required this.hasMore});

  factory CustomerPage.fromJson(Map<String, dynamic> json) => CustomerPage(
    items: [
      for (final i in json['items'] as List<dynamic>)
        CustomerSummary.fromJson(i as Map<String, dynamic>),
    ],
    hasMore: json['hasMore'] as bool,
  );

  final List<CustomerSummary> items;
  final bool hasMore;
}

final class CustomerTag {
  const CustomerTag(this.tag, this.count);

  factory CustomerTag.fromJson(Map<String, dynamic> json) =>
      CustomerTag(json['tag'] as String, json['count'] as int);

  final String tag;
  final int count;
}

final class ImportError {
  const ImportError(this.line, this.code);

  final int line;
  final String code;
}

final class ImportResult {
  const ImportResult({
    required this.dryRun,
    required this.valid,
    required this.created,
    required this.errors,
  });

  factory ImportResult.fromJson(Map<String, dynamic> json) => ImportResult(
    dryRun: json['dryRun'] as bool,
    valid: json['valid'] as int,
    created: json['created'] as int,
    errors: [
      for (final e in json['errors'] as List<dynamic>)
        ImportError(
          (e as Map<String, dynamic>)['line'] as int,
          e['code'] as String,
        ),
    ],
  );

  final bool dryRun;
  final int valid;
  final int created;
  final List<ImportError> errors;
}

/// O que o formulário envia (criar ou editar). O servidor normaliza e valida de novo.
final class CustomerDraft {
  const CustomerDraft({
    required this.kind,
    required this.name,
    this.tradeName,
    this.document,
    this.email,
    this.phone,
    this.address = const CustomerAddress(),
    this.tags = const [],
    this.notes,
    this.contacts = const [],
  });

  factory CustomerDraft.of(Customer c) => CustomerDraft(
    kind: c.kind,
    name: c.name,
    tradeName: c.tradeName,
    document: c.document,
    email: c.email,
    phone: c.phone,
    address: c.address,
    tags: c.tags,
    notes: c.notes,
    contacts: c.contacts,
  );

  final CustomerKind kind;
  final String name;
  final String? tradeName;
  final String? document;
  final String? email;
  final String? phone;
  final CustomerAddress address;
  final List<String> tags;
  final String? notes;
  final List<CustomerContact> contacts;

  Map<String, dynamic> toJson({String? ownerId, int? version}) => {
    'kind': kind.wire,
    'name': name,
    'tradeName': ?tradeName,
    'document': ?document,
    'email': ?email,
    'phone': ?phone,
    'address': address.toJson(),
    'tags': tags,
    'notes': ?notes,
    'contacts': [for (final c in contacts) c.toJson()],
    'ownerId': ?ownerId,
    'version': ?version,
  };
}
