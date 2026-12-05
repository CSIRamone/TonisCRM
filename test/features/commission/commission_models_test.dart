import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:tonis_crm/core/money/money.dart';
import 'package:tonis_crm/core/network/api_client.dart';
import 'package:tonis_crm/features/commission/application/commission_providers.dart';
import 'package:tonis_crm/features/commission/data/commission_repository.dart';
import 'package:tonis_crm/features/commission/domain/commission_models.dart';
import 'package:tonis_crm/features/team/domain/team_view.dart';

import '../fakes.dart';

void main() {
  group('Bps', () {
    test('formata sem casas inúteis', () {
      expect(Bps.format(500), '5%');
      expect(Bps.format(525), '5,25%');
      expect(Bps.format(550), '5,5%');
      expect(Bps.format(5), '0,05%');
      expect(Bps.format(10000), '100%');
    });

    test('lê vírgula ou ponto, sem double', () {
      expect(Bps.parse('5'), 500);
      expect(Bps.parse('5,25'), 525);
      expect(Bps.parse('2.5'), 250);
      expect(Bps.parse(' 7 % '), 700);
      expect(Bps.parse('0'), 0);
      expect(Bps.parse('100'), 10000);
      expect(Bps.parse('100,01'), isNull);
      expect(Bps.parse('5,255'), isNull);
      expect(Bps.parse('-1'), isNull);
      expect(Bps.parse('abc'), isNull);
      expect(Bps.toInput(525), '5,25');
    });
  });

  group('contrato', () {
    late List<http.Request> requests;
    CommissionRepository repo(Object body) {
      requests = [];
      return CommissionRepository(
        ApiClient(
          baseUrl: Uri.parse('http://api.test'),
          httpClient: MockClient((r) async {
            requests.add(r);
            return http.Response.bytes(
              utf8.encode(jsonEncode(body)),
              200,
              headers: {'content-type': 'application/json'},
            );
          }),
        ),
      );
    }

    test('configurações', () async {
      final s = await repo({
        'version': 2,
        'segment': 'BOTH',
        'commissionBase': 'NET_OF_DISCOUNT',
        'defaultCommissionBps': 250,
        'goalsEnabled': true,
        'updatedAt': '2026-12-05T13:00:00Z',
      }).settings();
      expect(s.segment, Segment.both);
      expect(s.commissionBase, CommissionBase.netOfDiscount);
      expect(s.defaultCommissionBps, 250);
    });

    test('comissão com Money e campos nulos', () async {
      final list = await repo([
        {
          'commissionId': 'c1',
          'saleId': 's1',
          'sellerId': 'm1',
          'customerId': null,
          'closedAt': '2026-12-04T15:00:00Z',
          'itemsGross': {'amountCents': 100000, 'currency': 'BRL'},
          'discount': {'amountCents': 10000, 'currency': 'BRL'},
          'freight': {'amountCents': 5000, 'currency': 'BRL'},
          'taxes': {'amountCents': 7000, 'currency': 'BRL'},
          'commissionBase': 'NET_OF_DISCOUNT',
          'base': {'amountCents': 90000, 'currency': 'BRL'},
          'ruleSource': 'DEFAULT',
          'rateBps': 500,
          'commission': {'amountCents': 4500, 'currency': 'BRL'},
          'status': 'AWAITING_SECOND_APPROVAL',
          'selfApproval': true,
          'firstApprovedBy': 'm1',
          'approvedBy': null,
          'approvedAt': null,
          'rejectedBy': null,
          'rejectReason': null,
        },
      ]).commissions(status: CommissionStatus.awaitingSecondApproval);
      expect(requests.single.url.queryParameters, {
        'status': 'AWAITING_SECOND_APPROVAL',
      });
      final e = list.single;
      expect(e.commission, const Money.cents(4500));
      expect(e.ruleSource, RuleSource.standard);
      expect(e.status, CommissionStatus.awaitingSecondApproval);
      expect(e.customerId, isNull);
    });

    test('regra vai pelo caminho e só envia a taxa', () async {
      await repo({
        'scope': 'SELLER',
        'targetId': 'm1',
        'rateBps': 700,
        'since': '2026-12-05T13:00:00Z',
      }).setRule(RuleScope.seller, 'm1', 700);
      expect(requests.single.method, 'PUT');
      expect(requests.single.url.path, '/v1/commission-rules/seller/m1');
      expect(jsonDecode(requests.single.body), {'rateBps': 700});
    });
  });

  group('ApprovalRules (espelho do servidor)', () {
    const admin = CommissionViewer(memberId: 'a1', role: MemberRole.admin);
    const otherAdmin = CommissionViewer(memberId: 'a2', role: MemberRole.owner);
    const manager = CommissionViewer(memberId: 'g1', role: MemberRole.manager);
    const seller = CommissionViewer(memberId: 's1', role: MemberRole.seller);

    test('vendedor não aprova nem recusa', () {
      final e = commissionEntry('c', seller: 's1');
      expect(ApprovalRules.canApprove(seller, e), isFalse);
      expect(ApprovalRules.canReject(seller, e), isFalse);
    });

    test('pendente: gerente e admin aprovam, inclusive a própria', () {
      expect(
        ApprovalRules.canApprove(manager, commissionEntry('c', seller: 's1')),
        isTrue,
      );
      final own = commissionEntry('c', seller: 'a1');
      expect(ApprovalRules.canApprove(admin, own), isTrue);
      expect(ApprovalRules.isSelf(admin, own), isTrue);
    });

    test('2ª aprovação: só outro admin', () {
      final e = commissionEntry(
        'c',
        seller: 'a1',
        status: CommissionStatus.awaitingSecondApproval,
        firstApprovedBy: 'a1',
      );
      expect(ApprovalRules.canApprove(admin, e), isFalse);
      expect(ApprovalRules.canApprove(manager, e), isFalse);
      expect(ApprovalRules.canApprove(otherAdmin, e), isTrue);
      expect(ApprovalRules.canReject(manager, e), isTrue);
    });

    test('decidida não tem ação', () {
      for (final s in [CommissionStatus.approved, CommissionStatus.rejected]) {
        final e = commissionEntry('c', seller: 's1', status: s);
        expect(ApprovalRules.canApprove(otherAdmin, e), isFalse);
        expect(ApprovalRules.canReject(otherAdmin, e), isFalse);
      }
    });

    test('motivo de 5 a 500 caracteres', () {
      expect(ApprovalRules.validReason('  ok  '), isFalse);
      expect(ApprovalRules.validReason('Venda cancelada'), isTrue);
      expect(ApprovalRules.validReason('x' * 501), isFalse);
    });
  });
}
