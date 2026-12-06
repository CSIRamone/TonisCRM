import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/auth/me.dart';
import '../../../core/network/network_providers.dart';
import '../../../core/session/session.dart';
import '../../team/application/team_controller.dart';
import '../../team/domain/team_view.dart';
import '../../../core/sync/offline_access.dart';
import '../data/customer_repository.dart';
import '../data/offline_customer_repository.dart';
import '../domain/customer_models.dart';

part 'customer_providers.g.dart';

@Riverpod(keepAlive: true)
CustomerRepository customerRepository(Ref ref) {
  final api = ref.watch(apiClientProvider);
  final offline = ref.watch(offlineAccessProvider);
  return offline == null
      ? CustomerRepository(api)
      : OfflineCustomerRepository(api, offline);
}

/// Quem está vendo os clientes. Só para esconder ações que seriam negadas: o servidor decide.
final class CustomerViewer {
  const CustomerViewer({
    required this.memberId,
    required this.role,
    this.members = const [],
  });

  final String memberId;
  final MemberRole role;

  /// Equipe (só admins recebem): nomes dos responsáveis e destino de transferência.
  final List<Member> members;

  bool get seesAllPortfolios => role != MemberRole.seller;

  /// Trocar responsável e transferir carteira (precisa da lista da equipe, que só admin lê).
  bool get canReassign => role.isAdmin;

  /// Exportar e anonimizar (LGPD).
  bool get canHandleLgpd => role.isAdmin;

  String ownerName(String ownerId) {
    if (ownerId == memberId) return 'Você';
    return members
            .where((m) => m.memberId == ownerId)
            .firstOrNull
            ?.displayName ??
        'Outro vendedor';
  }
}

@riverpod
Future<CustomerViewer> customerViewer(Ref ref) async {
  final me = await ref.watch(meProvider.future);
  final members = me.role.isAdmin
      ? (await ref.watch(teamControllerProvider.future)).members
      : const <Member>[];
  return CustomerViewer(memberId: me.memberId, role: me.role, members: members);
}

/// Busca, etiqueta e arquivados.
@riverpod
class CustomerQueryController extends _$CustomerQueryController {
  @override
  CustomerQuery build() => const CustomerQuery();

  void search(String text) {
    if (text.trim() != state.search.trim()) {
      state = state.copyWith(search: text);
    }
  }

  void tag(String? tag) => state = state.copyWith(tag: () => tag);

  void archived({required bool value}) =>
      state = state.copyWith(archived: value);
}

final class CustomerList {
  const CustomerList({
    required this.items,
    required this.hasMore,
    this.loadingMore = false,
  });

  final List<CustomerSummary> items;
  final bool hasMore;
  final bool loadingMore;
}

/// Lista paginada; muda o filtro, recomeça da 1ª página.
@riverpod
class CustomerListController extends _$CustomerListController {
  @override
  Future<CustomerList> build() async {
    ref.watch(sessionControllerProvider.select((Session? s) => s?.memberId));
    final q = ref.watch(customerQueryControllerProvider);
    final page = await ref.watch(customerRepositoryProvider).list(q);
    return CustomerList(items: page.items, hasMore: page.hasMore);
  }

  Future<void> loadMore() async {
    final current = state.value;
    if (current == null || !current.hasMore || current.loadingMore) return;
    state = AsyncData(
      CustomerList(items: current.items, hasMore: true, loadingMore: true),
    );
    try {
      final page = await ref
          .read(customerRepositoryProvider)
          .list(
            ref.read(customerQueryControllerProvider),
            offset: current.items.length,
          );
      if (!ref.mounted) return;
      state = AsyncData(
        CustomerList(
          items: [...current.items, ...page.items],
          hasMore: page.hasMore,
        ),
      );
    } on Object {
      if (ref.mounted) state = AsyncData(current);
      rethrow;
    }
  }
}

@riverpod
Future<List<CustomerTag>> customerTags(Ref ref) {
  ref.watch(sessionControllerProvider.select((Session? s) => s?.memberId));
  return ref.watch(customerRepositoryProvider).tags();
}

@riverpod
Future<Customer> customerDetail(Ref ref, String customerId) {
  ref.watch(sessionControllerProvider.select((Session? s) => s?.memberId));
  return ref.watch(customerRepositoryProvider).get(customerId);
}

/// Depois de uma escrita: relê a lista, as etiquetas e (se houver) o cliente.
void refreshCustomers(WidgetRef ref, {String? customerId}) {
  ref.invalidate(customerListControllerProvider);
  ref.invalidate(customerTagsProvider);
  if (customerId != null) ref.invalidate(customerDetailProvider(customerId));
}

/// Planilha escolhida pelo usuário.
final class PickedCsv {
  const PickedCsv(this.name, this.text);

  final String name;
  final String text;
}

typedef CsvPicker = Future<PickedCsv?> Function();

/// Abre o seletor de arquivos. Trocável nos testes.
@Riverpod(keepAlive: true)
CsvPicker csvPicker(Ref ref) => () async {
  final result = await FilePicker.pickFiles(
    type: FileType.custom,
    allowedExtensions: const ['csv', 'txt'],
    withData: true,
  );
  final file = result?.files.singleOrNull;
  final bytes = file?.bytes;
  if (file == null || bytes == null) return null;
  return PickedCsv(file.name, decodeCsvBytes(bytes));
};

/// UTF-8 (com ou sem BOM); se não for, Windows-1252/Latin-1 (o "CSV" padrão do Excel no Brasil).
String decodeCsvBytes(List<int> bytes) {
  try {
    return utf8.decode(bytes);
  } on FormatException {
    return latin1.decode(bytes);
  }
}
