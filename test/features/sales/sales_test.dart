import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:tonis_crm/core/auth/auth_controller.dart';
import 'package:tonis_crm/core/auth/me.dart';
import 'package:tonis_crm/core/money/money.dart';
import 'package:tonis_crm/core/network/api_exception.dart';
import 'package:tonis_crm/core/session/session.dart';
import 'package:tonis_crm/core/theme/concrete_theme.dart';
import 'package:tonis_crm/features/customer/application/customer_providers.dart';
import 'package:tonis_crm/features/sales/application/sales_providers.dart';
import 'package:tonis_crm/features/sales/data/sales_repository.dart';
import 'package:tonis_crm/features/sales/domain/sales_models.dart';
import 'package:tonis_crm/features/sales/presentation/products_page.dart';
import 'package:tonis_crm/features/sales/presentation/sale_detail_page.dart';
import 'package:tonis_crm/features/sales/presentation/sale_form_page.dart';
import 'package:tonis_crm/features/sales/presentation/sales_page.dart';
import 'package:tonis_crm/features/team/domain/team_view.dart';

import '../customer/customer_fakes.dart';
import '../fakes.dart';

Product product(String id, String name, int cents, {String unit = 'UN'}) =>
    Product(
      productId: id,
      name: name,
      unit: unit,
      price: Money.cents(cents),
      taxBps: 0,
      version: 1,
      archived: false,
    );

/// Vendas em memória. Os totais aqui são só o necessário para a tela; quem calcula é o servidor.
class FakeSalesRepository implements SalesRepository {
  FakeSalesRepository(this.catalog);

  final List<Product> catalog;
  final Map<String, Sale> store = {};
  final List<String> calls = [];
  final List<Map<String, dynamic>> bodies = [];
  final List<Object> failNext = [];

  void _maybeFail() {
    if (failNext.isNotEmpty) throw failNext.removeAt(0);
  }

  Sale _priced(String id, int number, SaleDraft d, int version) {
    final items = [
      for (final l in d.lines)
        () {
          final p = catalog.firstWhere(
            (p) => p.productId == l.product.productId,
          );
          final q = SalesInput.quantity(l.quantity)!;
          return SaleItem(
            productId: p.productId,
            productName: p.name,
            unit: p.unit,
            quantity: q,
            unitPrice: p.price,
            taxBps: 0,
            gross: Money.cents((p.price.cents * q).round()),
          );
        }(),
    ];
    final gross = items.fold(0, (s, i) => s + i.gross.cents);
    final discount = Money.cents(gross).prorate(d.discountBps, 10000).cents;
    final total = gross - discount + d.freightCents;
    return Sale(
      saleId: id,
      number: number,
      customerId: d.customerId,
      customerName: 'Padaria São João',
      sellerId: 'me',
      status: SaleStatus.draft,
      items: items,
      discountBps: d.discountBps,
      itemsGross: Money.cents(gross),
      discount: Money.cents(discount),
      freight: Money.cents(d.freightCents),
      taxes: Money.zero,
      total: Money.cents(total),
      notes: d.notes,
      version: version,
      closeRequiresStepUp: total >= 5000000,
      createdAt: DateTime.utc(2026, 12, 4, 13),
    );
  }

  @override
  Future<ProductPage> products({
    String search = '',
    bool archived = false,
    int offset = 0,
  }) async => ProductPage(
    items: catalog
        .where((p) => p.archived == archived)
        .where((p) => p.name.toLowerCase().contains(search.toLowerCase()))
        .toList(),
    hasMore: false,
  );

  @override
  Future<Product> createProduct(
    ProductDraft draft, {
    required String idempotencyKey,
  }) async {
    _maybeFail();
    bodies.add(draft.toJson());
    calls.add('createProduct');
    final p = product('p${catalog.length + 1}', draft.name, draft.priceCents);
    catalog.add(p);
    return p;
  }

  @override
  Future<Product> updateProduct(
    String id,
    ProductDraft draft,
    int version,
  ) async {
    _maybeFail();
    bodies.add(draft.toJson(version: version));
    calls.add('updateProduct $id');
    return catalog.firstWhere((p) => p.productId == id);
  }

  @override
  Future<Product> setProductArchived(String id, {required bool archived}) {
    throw UnimplementedError();
  }

  @override
  Future<SalePage> sales({SaleStatus? status, int offset = 0}) async =>
      SalePage(
        items: [
          for (final s in store.values.where(
            (s) => status == null || s.status == status,
          ))
            SaleSummary(
              saleId: s.saleId,
              number: s.number,
              customerId: s.customerId,
              customerName: s.customerName,
              sellerId: s.sellerId,
              status: s.status,
              total: s.total,
              createdAt: s.createdAt,
            ),
        ],
        hasMore: false,
      );

  @override
  Future<Sale> get(String id) async =>
      store[id] ??
      (throw const ApiProblem(status: 404, code: 'sale-not-found', title: ''));

  @override
  Future<Sale> create(SaleDraft draft, {required String idempotencyKey}) async {
    _maybeFail();
    bodies.add(draft.toJson());
    calls.add('create');
    final id = 's${store.length + 1}';
    return store[id] = _priced(id, store.length + 1, draft, 1);
  }

  @override
  Future<Sale> update(String id, SaleDraft draft, int version) async {
    _maybeFail();
    bodies.add(draft.toJson(version: version));
    calls.add('update $id');
    final s = store[id]!;
    return store[id] = _priced(id, s.number, draft, version + 1);
  }

  @override
  Future<Sale> close(String id) async {
    calls.add('close $id');
    _maybeFail();
    return store[id] = store[id]!.copyWith(
      status: SaleStatus.closed,
      closedAt: DateTime.utc(2026, 12, 4, 14),
      commissionId: 'k1',
    );
  }

  @override
  Future<Sale> cancel(String id, String reason) async {
    calls.add('cancel $id $reason');
    _maybeFail();
    return store[id] = store[id]!.copyWith(
      status: SaleStatus.canceled,
      canceledAt: DateTime.utc(2026, 12, 4, 15),
      cancelReason: reason,
    );
  }
}

void main() {
  setUpAll(() => initializeDateFormatting('pt_BR'));

  group('SalesInput', () {
    test('quantidade com vírgula e até 3 casas', () {
      expect(SalesInput.quantity('2'), 2);
      expect(SalesInput.quantity('1,5'), 1.5);
      expect(SalesInput.quantity(' 0,125 '), 0.125);
      expect(SalesInput.quantity('0,0001'), isNull);
      expect(SalesInput.quantity('0'), isNull);
      expect(SalesInput.quantity('1.5'), isNull);
      expect(SalesInput.quantity('-1'), isNull);
      expect(SalesInput.formatQuantity(1.5), '1,5');
    });

    test('reais e porcentagem no formato brasileiro', () {
      expect(SalesInput.cents('1.234,56'), 123456);
      expect(SalesInput.cents('12,5'), 1250);
      expect(SalesInput.cents(r'R$ 7'), 700);
      expect(SalesInput.cents(''), 0);
      expect(SalesInput.cents('12,345'), isNull);
      expect(SalesInput.cents('abc'), isNull);
      expect(SalesInput.formatCents(123456), '1.234,56');
      expect(SalesInput.bps('5,5'), 550);
      expect(SalesInput.bps('100'), 10000);
      expect(SalesInput.bps('100,01'), isNull);
      expect(SalesInput.formatBps(550), '5,5%');
    });

    test('o rascunho nunca leva preço nem total', () {
      final json = SaleDraft(
        customerId: 'c1',
        lines: [
          SaleLineDraft(product: product('p1', 'Água', 1000), quantity: '1,5'),
        ],
        discountBps: 500,
        freightCents: 2000,
      ).toJson(version: 3);
      expect(json, {
        'customerId': 'c1',
        'items': [
          {'productId': 'p1', 'quantity': 1.5},
        ],
        'discountBps': 500,
        'freightCents': 2000,
        'version': 3,
      });
    });

    test('lê a venda do contrato, com quantidade decimal', () {
      final sale = Sale.fromJson({
        'saleId': 's1',
        'number': 7,
        'customerId': 'c1',
        'customerName': 'Padaria',
        'sellerId': 'me',
        'status': 'CLOSED',
        'items': [
          {
            'productId': 'p1',
            'productName': 'Arroz',
            'unit': 'KG',
            'quantity': 1.5,
            'unitPrice': {'amountCents': 799, 'currency': 'BRL'},
            'taxBps': 0,
            'gross': {'amountCents': 1199, 'currency': 'BRL'},
          },
        ],
        'discountBps': 0,
        'itemsGross': {'amountCents': 1199, 'currency': 'BRL'},
        'discount': {'amountCents': 0, 'currency': 'BRL'},
        'freight': {'amountCents': 0, 'currency': 'BRL'},
        'taxes': {'amountCents': 0, 'currency': 'BRL'},
        'total': {'amountCents': 1199, 'currency': 'BRL'},
        'version': 2,
        'closeRequiresStepUp': false,
        'createdAt': '2026-12-04T13:00:00Z',
        'closedAt': '2026-12-04T14:00:00Z',
        'commissionId': 'k1',
      });
      expect(sale.status, SaleStatus.closed);
      expect(sale.items.single.quantity, 1.5);
      expect(sale.total, const Money.cents(1199));
    });
  });

  group('telas', () {
    late FakeSalesRepository repo;
    late FakeAuthController auth;

    setUp(() {
      repo = FakeSalesRepository([
        product('p1', 'Água 500 ml', 1000),
        product('p2', 'Arroz', 799, unit: 'KG'),
      ]);
      auth = FakeAuthController();
    });

    Future<GoRouter> pump(
      WidgetTester tester, {
      required String location,
      MemberRole role = MemberRole.owner,
    }) async {
      tester.view.physicalSize = const Size(900, 2200);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final router = GoRouter(
        initialLocation: location,
        routes: [
          GoRoute(
            path: '/vendas',
            builder: (_, _) => const SalesPage(),
            routes: [
              GoRoute(path: 'nova', builder: (_, _) => const SaleFormPage()),
              GoRoute(
                path: ':id',
                builder: (_, s) =>
                    SaleDetailPage(saleId: s.pathParameters['id']!),
                routes: [
                  GoRoute(
                    path: 'editar',
                    builder: (_, s) =>
                        SaleEditPage(saleId: s.pathParameters['id']!),
                  ),
                ],
              ),
            ],
          ),
          GoRoute(path: '/produtos', builder: (_, _) => const ProductsPage()),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(
        ProviderScope(
          retry: (_, _) => null,
          overrides: [
            salesRepositoryProvider.overrideWithValue(repo),
            customerRepositoryProvider.overrideWithValue(
              FakeCustomerRepository([customer('c1', 'Padaria São João')]),
            ),
            sessionControllerProvider.overrideWith(() => SignedIn('me')),
            meProvider.overrideWith((ref) async => fakeMe('me', role)),
            authControllerProvider.overrideWith(() => auth),
          ],
          child: MaterialApp.router(
            theme: ConcreteTheme.light(),
            routerConfig: router,
          ),
        ),
      );
      await tester.pumpAndSettle();
      return router;
    }

    Future<void> draft(int total, {int number = 1}) async {
      await repo.create(
        SaleDraft(
          customerId: 'c1',
          lines: [
            SaleLineDraft(product: product('p1', 'Água', 1000), quantity: '1'),
          ],
        ),
        idempotencyKey: 'k',
      );
      final s = repo.store['s$number']!;
      repo.store['s$number'] = s.copyWith(
        total: Money.cents(total),
        closeRequiresStepUp: total >= 5000000,
      );
      repo.calls.clear();
      repo.bodies.clear();
    }

    testWidgets('monta a venda e mostra os totais devolvidos pelo servidor', (
      tester,
    ) async {
      await pump(tester, location: '/vendas/nova');
      await tester.tap(find.text('Salvar rascunho'));
      await tester.pumpAndSettle();
      expect(find.text('Escolha o cliente.'), findsOneWidget);

      await tester.tap(find.text('Escolher cliente'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Padaria São João'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Adicionar produto'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Arroz'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const ValueKey('qty-0')), '1,5');
      await tester.enterText(find.widgetWithText(TextField, 'Desconto'), '10');
      await tester.enterText(find.widgetWithText(TextField, 'Frete'), '5');
      await tester.tap(find.text('Salvar rascunho'));
      await tester.pumpAndSettle();

      expect(repo.bodies.single, {
        'customerId': 'c1',
        'items': [
          {'productId': 'p2', 'quantity': 1.5},
        ],
        'discountBps': 1000,
        'freightCents': 500,
      });
      expect(find.text('Venda nº 1'), findsOneWidget);
      expect(find.text('Fechar venda'), findsOneWidget);
    });

    testWidgets('quantidade inválida não chega ao servidor', (tester) async {
      await draft(1000);
      await pump(tester, location: '/vendas/s1/editar');
      await tester.enterText(find.byKey(const ValueKey('qty-0')), '0,0001');
      await tester.tap(find.text('Salvar rascunho'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Quantidade inválida'), findsOneWidget);
      expect(repo.calls, isEmpty);
    });

    testWidgets('fechar venda grande pede MFA e repete', (tester) async {
      await draft(6000000);
      repo.failNext.add(
        const ApiProblem(status: 401, code: 'step-up-required', title: ''),
      );
      await pump(tester, location: '/vendas/s1');
      expect(find.textContaining('vai pedir o código'), findsOneWidget);
      await tester.tap(find.widgetWithText(FilledButton, 'Fechar venda'));
      await tester.pumpAndSettle();
      await tester.tap(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.widgetWithText(FilledButton, 'Fechar venda'),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Confirme sua identidade'), findsOneWidget);
      await tester.enterText(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.byType(TextField),
        ),
        '123456',
      );
      await tester.tap(find.text('Confirmar'));
      await tester.pumpAndSettle();
      expect(auth.stepUps, ['123456']);
      expect(repo.calls, ['close s1', 'close s1']);
      expect(find.text('Venda fechada.'), findsOneWidget);
      expect(find.textContaining('comissão lançada'), findsOneWidget);
    });

    testWidgets('vendedor não vê cancelar venda fechada', (tester) async {
      await draft(1000);
      await repo.close('s1');
      repo.calls.clear();
      await pump(tester, location: '/vendas/s1', role: MemberRole.seller);
      expect(find.text('Cancelar venda'), findsNothing);
    });

    testWidgets('gerente cancela venda fechada com motivo', (tester) async {
      await draft(1000);
      await repo.close('s1');
      repo.calls.clear();
      await pump(tester, location: '/vendas/s1', role: MemberRole.manager);
      await tester.tap(find.text('Cancelar venda'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.byType(TextField),
        ),
        'não',
      );
      await tester.tap(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.widgetWithText(FilledButton, 'Cancelar venda'),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.textContaining('pelo menos 5'), findsOneWidget);
      await tester.enterText(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.byType(TextField),
        ),
        'Devolução total',
      );
      await tester.tap(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.widgetWithText(FilledButton, 'Cancelar venda'),
        ),
      );
      await tester.pumpAndSettle();
      expect(repo.calls, ['cancel s1 Devolução total']);
      expect(
        find.text('Venda cancelada e comissão estornada.'),
        findsOneWidget,
      );
      expect(find.text('Motivo: Devolução total'), findsOneWidget);
    });

    testWidgets('lista filtra por situação', (tester) async {
      await draft(1000);
      await draft(2000, number: 2);
      await repo.close('s2');
      await pump(tester, location: '/vendas');
      expect(find.textContaining('Venda nº'), findsNWidgets(2));
      await tester.tap(find.text('Fechadas'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Venda nº'), findsOneWidget);
      expect(find.text(const Money.cents(2000).format()), findsOneWidget);
    });

    testWidgets('só admin cadastra produto; o preço vai em centavos', (
      tester,
    ) async {
      await pump(tester, location: '/produtos', role: MemberRole.seller);
      expect(find.text('Novo produto'), findsNothing);
      expect(find.text('Arroz'), findsOneWidget);
    });

    testWidgets('admin cadastra produto', (tester) async {
      await pump(tester, location: '/produtos');
      await tester.tap(find.text('Novo produto'));
      await tester.pumpAndSettle();
      await tester.enterText(find.widgetWithText(TextField, 'Nome'), 'Feijão');
      await tester.enterText(find.widgetWithText(TextField, 'Preço'), '9,90');
      await tester.enterText(
        find.widgetWithText(TextField, 'Imposto (opcional)'),
        '12',
      );
      await tester.tap(find.text('Salvar'));
      await tester.pumpAndSettle();
      expect(repo.bodies.single, {
        'name': 'Feijão',
        'unit': 'UN',
        'priceCents': 990,
        'taxBps': 1200,
      });
      expect(find.text('Feijão'), findsOneWidget);
    });
  });
}
