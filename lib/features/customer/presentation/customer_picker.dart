import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/presentation/search_picker.dart';
import '../application/customer_providers.dart';
import '../data/customer_repository.dart';
import '../domain/customer_models.dart';

/// Escolhe um cliente ativo da carteira visível (vendedor: só os próprios).
Future<CustomerSummary?> pickCustomer(BuildContext context, WidgetRef ref) {
  final repo = ref.read(customerRepositoryProvider);
  return showDialog<CustomerSummary>(
    context: context,
    builder: (_) => SearchPickerDialog<CustomerSummary>(
      title: 'Escolher cliente',
      hint: 'Nome, CPF/CNPJ, telefone',
      search: (text) =>
          repo.list(CustomerQuery(search: text)).then((p) => p.items),
      label: (c) => c.name,
      subtitle: (c) => c.tradeName,
    ),
  );
}
