import 'package:flutter_test/flutter_test.dart';
import 'package:tonis_crm/features/team/application/team_controller.dart';
import 'package:tonis_crm/features/team/domain/team_view.dart';

Member _m(String id, MemberRole role) =>
    Member(memberId: id, email: '$id@e.test', displayName: id, role: role);

void main() {
  final owner = _m('owner', MemberRole.owner);
  final admin = _m('admin', MemberRole.admin);
  final admin2 = _m('admin2', MemberRole.admin);
  final manager = _m('manager', MemberRole.manager);
  final seller = _m('seller', MemberRole.seller);

  test('ninguém mexe no responsável pela conta', () {
    for (final actor in [owner, admin]) {
      expect(TeamRules.canManage(actor, owner), isFalse);
    }
  });

  test('admin não mexe em outro admin, mas pode sair ou se rebaixar', () {
    expect(TeamRules.canManage(admin, admin2), isFalse);
    expect(TeamRules.canManage(owner, admin2), isTrue);
    expect(TeamRules.assignableRoles(admin, admin), [
      MemberRole.manager,
      MemberRole.seller,
    ]);
  });

  test('só o responsável promove a admin', () {
    expect(TeamRules.assignableRoles(admin, seller), [MemberRole.manager]);
    expect(TeamRules.assignableRoles(owner, seller), [
      MemberRole.admin,
      MemberRole.manager,
    ]);
    expect(TeamRules.invitableRoles(admin), isNot(contains(MemberRole.admin)));
    expect(TeamRules.invitableRoles(owner), contains(MemberRole.admin));
  });

  test('não-admin não gerencia ninguém', () {
    expect(TeamRules.canManage(manager, seller), isFalse);
    expect(TeamRules.assignableRoles(seller, seller), isEmpty);
  });
}
