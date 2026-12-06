import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/auth/me.dart';
import '../../../core/network/network_providers.dart';
import '../../../core/session/session.dart';
import '../../team/domain/team_view.dart';
import '../data/sales_repository.dart';
import '../domain/sales_models.dart';

part 'sales_providers.g.dart';

@Riverpod(keepAlive: true)
SalesRepository salesRepository(Ref ref) =>
    SalesRepository(ref.watch(apiClientProvider));

/// Quem está vendo. Só para esconder ações que seriam negadas: o servidor decide.
final class SalesViewer {
  const SalesViewer({required this.memberId, required this.role});

  final String memberId;
  final MemberRole role;

  bool get canEditCatalog => role.isAdmin;

  /// Cancelar venda fechada (estorna a comissão): gerente e admin.
  bool canCancel(Sale sale) => switch (sale.status) {
    SaleStatus.draft => true,
    SaleStatus.closed => role != MemberRole.seller,
    SaleStatus.canceled => false,
  };
}

@riverpod
Future<SalesViewer> salesViewer(Ref ref) async {
  final me = await ref.watch(meProvider.future);
  return SalesViewer(memberId: me.memberId, role: me.role);
}

/// Catálogo: busca e arquivados.
final class ProductQuery {
  const ProductQuery({this.search = '', this.archived = false});

  final String search;
  final bool archived;

  @override
  bool operator ==(Object other) =>
      other is ProductQuery &&
      other.search == search &&
      other.archived == archived;

  @override
  int get hashCode => Object.hash(search, archived);
}

@riverpod
Future<ProductPage> productList(Ref ref, ProductQuery query) {
  ref.watch(sessionControllerProvider.select((Session? s) => s?.memberId));
  return ref
      .watch(salesRepositoryProvider)
      .products(search: query.search, archived: query.archived);
}

/// Filtro de situação da lista de vendas (`null`: todas).
@riverpod
class SaleStatusFilter extends _$SaleStatusFilter {
  @override
  SaleStatus? build() => null;

  void set(SaleStatus? status) => state = status;
}

final class SaleList {
  const SaleList({
    required this.items,
    required this.hasMore,
    this.loadingMore = false,
  });

  final List<SaleSummary> items;
  final bool hasMore;
  final bool loadingMore;
}

@riverpod
class SaleListController extends _$SaleListController {
  @override
  Future<SaleList> build() async {
    ref.watch(sessionControllerProvider.select((Session? s) => s?.memberId));
    final status = ref.watch(saleStatusFilterProvider);
    final page = await ref.watch(salesRepositoryProvider).sales(status: status);
    return SaleList(items: page.items, hasMore: page.hasMore);
  }

  Future<void> loadMore() async {
    final current = state.value;
    if (current == null || !current.hasMore || current.loadingMore) return;
    state = AsyncData(
      SaleList(items: current.items, hasMore: true, loadingMore: true),
    );
    try {
      final page = await ref
          .read(salesRepositoryProvider)
          .sales(
            status: ref.read(saleStatusFilterProvider),
            offset: current.items.length,
          );
      if (!ref.mounted) return;
      state = AsyncData(
        SaleList(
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
Future<Sale> saleDetail(Ref ref, String saleId) {
  ref.watch(sessionControllerProvider.select((Session? s) => s?.memberId));
  return ref.watch(salesRepositoryProvider).get(saleId);
}

/// Depois de uma escrita: relê a lista e (se houver) a venda.
void refreshSales(WidgetRef ref, {String? saleId}) {
  ref.invalidate(saleListControllerProvider);
  if (saleId != null) ref.invalidate(saleDetailProvider(saleId));
}
