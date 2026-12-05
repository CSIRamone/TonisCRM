// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CustomerAddress _$CustomerAddressFromJson(Map<String, dynamic> json) =>
    _CustomerAddress(
      postalCode: json['postalCode'] as String?,
      street: json['street'] as String?,
      number: json['number'] as String?,
      complement: json['complement'] as String?,
      district: json['district'] as String?,
      city: json['city'] as String?,
      state: json['state'] as String?,
    );

Map<String, dynamic> _$CustomerAddressToJson(_CustomerAddress instance) =>
    <String, dynamic>{
      'postalCode': instance.postalCode,
      'street': instance.street,
      'number': instance.number,
      'complement': instance.complement,
      'district': instance.district,
      'city': instance.city,
      'state': instance.state,
    };

_CustomerContact _$CustomerContactFromJson(Map<String, dynamic> json) =>
    _CustomerContact(
      name: json['name'] as String,
      role: json['role'] as String?,
      email: json['email'] as String?,
      phone: json['phone'] as String?,
    );

Map<String, dynamic> _$CustomerContactToJson(_CustomerContact instance) =>
    <String, dynamic>{
      'name': instance.name,
      'role': instance.role,
      'email': instance.email,
      'phone': instance.phone,
    };

_Customer _$CustomerFromJson(Map<String, dynamic> json) => _Customer(
  customerId: json['customerId'] as String,
  kind: $enumDecode(
    _$CustomerKindEnumMap,
    json['kind'],
    unknownValue: CustomerKind.person,
  ),
  name: json['name'] as String,
  tradeName: json['tradeName'] as String?,
  document: json['document'] as String?,
  email: json['email'] as String?,
  phone: json['phone'] as String?,
  address: json['address'] == null
      ? const CustomerAddress()
      : CustomerAddress.fromJson(json['address'] as Map<String, dynamic>),
  tags:
      (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  notes: json['notes'] as String?,
  contacts:
      (json['contacts'] as List<dynamic>?)
          ?.map((e) => CustomerContact.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <CustomerContact>[],
  ownerId: json['ownerId'] as String,
  version: (json['version'] as num).toInt(),
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  archived: json['archived'] as bool,
  anonymized: json['anonymized'] as bool,
);

Map<String, dynamic> _$CustomerToJson(_Customer instance) => <String, dynamic>{
  'customerId': instance.customerId,
  'kind': _$CustomerKindEnumMap[instance.kind]!,
  'name': instance.name,
  'tradeName': instance.tradeName,
  'document': instance.document,
  'email': instance.email,
  'phone': instance.phone,
  'address': instance.address,
  'tags': instance.tags,
  'notes': instance.notes,
  'contacts': instance.contacts,
  'ownerId': instance.ownerId,
  'version': instance.version,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
  'archived': instance.archived,
  'anonymized': instance.anonymized,
};

const _$CustomerKindEnumMap = {
  CustomerKind.person: 'PERSON',
  CustomerKind.company: 'COMPANY',
};

_CustomerSummary _$CustomerSummaryFromJson(Map<String, dynamic> json) =>
    _CustomerSummary(
      customerId: json['customerId'] as String,
      kind: $enumDecode(
        _$CustomerKindEnumMap,
        json['kind'],
        unknownValue: CustomerKind.person,
      ),
      name: json['name'] as String,
      tradeName: json['tradeName'] as String?,
      document: json['document'] as String?,
      phone: json['phone'] as String?,
      city: json['city'] as String?,
      state: json['state'] as String?,
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const <String>[],
      ownerId: json['ownerId'] as String,
      archived: json['archived'] as bool,
    );

Map<String, dynamic> _$CustomerSummaryToJson(_CustomerSummary instance) =>
    <String, dynamic>{
      'customerId': instance.customerId,
      'kind': _$CustomerKindEnumMap[instance.kind]!,
      'name': instance.name,
      'tradeName': instance.tradeName,
      'document': instance.document,
      'phone': instance.phone,
      'city': instance.city,
      'state': instance.state,
      'tags': instance.tags,
      'ownerId': instance.ownerId,
      'archived': instance.archived,
    };
