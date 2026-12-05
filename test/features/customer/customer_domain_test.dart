import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:tonis_crm/features/customer/application/customer_providers.dart';
import 'package:tonis_crm/features/customer/domain/customer_models.dart';
import 'package:tonis_crm/features/customer/domain/documents.dart';

void main() {
  test('CPF e CNPJ (espelho do servidor), inclusive o alfanumérico', () {
    expect(Documents.isCpf(Documents.normalize('529.982.247-25')), isTrue);
    expect(Documents.isCpf('52998224724'), isFalse);
    expect(Documents.isCpf('11111111111'), isFalse);
    expect(Documents.isCnpj(Documents.normalize('11.222.333/0001-81')), isTrue);
    expect(Documents.isCnpj('11222333000180'), isFalse);
    expect(Documents.normalize('12.abc.345/01de-35'), '12ABC34501DE35');
    expect(Documents.isCnpj('12ABC34501DE35'), isTrue);
    expect(Documents.isCnpj('12ABC34501DE36'), isFalse);
  });

  test('formata documento e telefone para exibir', () {
    expect(Documents.format('52998224725'), '529.982.247-25');
    expect(Documents.format('12ABC34501DE35'), '12.ABC.345/01DE-35');
    expect(formatPhone('5511987654321'), '(11) 98765-4321');
    expect(formatPhone('551133334444'), '(11) 3333-4444');
    expect(formatPhone('351912345678'), '+351912345678');
  });

  test('planilha em UTF-8 ou Latin-1 (Excel)', () {
    expect(decodeCsvBytes(utf8.encode('nome\nSão João')), 'nome\nSão João');
    expect(decodeCsvBytes(latin1.encode('nome\nSão João')), 'nome\nSão João');
  });

  test('contrato: cliente completo e rascunho sem campos vazios', () {
    final c = Customer.fromJson({
      'customerId': 'c1',
      'kind': 'COMPANY',
      'name': 'Padaria',
      'tradeName': null,
      'document': '11222333000181',
      'address': {'city': 'São Paulo', 'state': 'SP'},
      'tags': ['vip'],
      'contacts': [
        {'name': 'Maria', 'role': 'Compras'},
      ],
      'ownerId': 'm1',
      'version': 3,
      'createdAt': '2026-12-05T10:00:00Z',
      'updatedAt': '2026-12-05T10:00:00Z',
      'archived': false,
      'anonymized': false,
      'novoCampo': 'ignorado',
    });
    expect(c.kind, CustomerKind.company);
    expect(c.address.city, 'São Paulo');
    expect(c.contacts.single.role, 'Compras');

    final json = CustomerDraft.of(c).toJson(version: c.version);
    expect(json['version'], 3);
    expect(json.containsKey('tradeName'), isFalse);
    expect(json.containsKey('ownerId'), isFalse);
    expect(json['contacts'], [
      {'name': 'Maria', 'role': 'Compras', 'email': null, 'phone': null},
    ]);
    expect(json['kind'], 'COMPANY');
  });
}
