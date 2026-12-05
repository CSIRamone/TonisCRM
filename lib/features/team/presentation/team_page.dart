import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/design_system/design_system.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/network/problem_messages.dart';
import '../../../core/presentation/async_states.dart';
import '../../../core/session/session.dart';
import '../../../core/time/business_date.dart';
import '../../subscription/application/subscription_providers.dart';
import '../../subscription/domain/subscription_view.dart';
import '../../auth/presentation/step_up.dart';
import '../application/team_controller.dart';
import '../domain/team_view.dart';
import 'invite_dialog.dart';

/// `/equipe`: vagas, membros e convites. Só admins chegam aqui com dados (403 nos demais).
class TeamPage extends ConsumerWidget {
  const TeamPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionControllerProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Equipe')),
      body: session == null
          ? const SignedOutView()
          : switch (ref.watch(teamControllerProvider)) {
              AsyncData(value: final team) => _TeamContent(
                team: team,
                myMemberId: session.memberId,
              ),
              AsyncError(:final error) => switch (error) {
                ApiProblem(code: 'unauthenticated') => const SignedOutView(),
                ApiProblem(code: 'forbidden-role') => const MessageView(
                  title: 'Só administradores gerenciam a equipe',
                  detail:
                      'Peça a um administrador para convidar ou remover pessoas.',
                ),
                _ => ErrorView(
                  error: error,
                  onRetry: () => ref.invalidate(teamControllerProvider),
                ),
              },
              _ => const LoadingView(),
            },
    );
  }
}

class _TeamContent extends ConsumerWidget {
  const _TeamContent({required this.team, required this.myMemberId});

  final TeamView team;
  final String myMemberId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = Theme.of(context).textTheme;
    final me = team.members.where((m) => m.memberId == myMemberId).firstOrNull;
    // Sem a assinatura carregada, não bloqueia: o servidor recusa se precisar.
    final writable = switch (ref.watch(subscriptionViewProvider).value) {
      AdminSubscriptionView(:final accessMode) ||
      NeutralSubscriptionView(
        :final accessMode,
      ) => accessMode == AccessMode.full,
      null => true,
    };
    final canInvite = writable && !team.seats.full;

    return RefreshIndicator(
      onRefresh: () => ref.refresh(teamControllerProvider.future),
      child: ListView(
        padding: const EdgeInsets.all(ConcreteSpacing.md),
        children: [
          if (!writable) ...[
            ConcreteBlock(
              marked: true,
              child: Text(
                'A assinatura está sem acesso de escrita. Dá para remover pessoas, '
                'mas não convidar nem mudar papéis.',
                style: text.bodyMedium,
              ),
            ),
            const SizedBox(height: ConcreteSpacing.md),
          ],
          MetricTile(
            label: 'Vagas em uso',
            value: '${team.seats.used}/${team.seats.limit}',
            note: team.seats.full
                ? 'Sem vagas livres. Revogue um convite, remova alguém ou troque de plano.'
                : '${team.seats.limit - team.seats.used} livres. Convites pendentes ocupam vaga.',
            marked: team.seats.full,
          ),
          const SizedBox(height: ConcreteSpacing.sm),
          Align(
            alignment: Alignment.centerLeft,
            child: FilledButton(
              onPressed: canInvite ? () => _openInvite(context, ref, me) : null,
              child: const Text('Convidar'),
            ),
          ),
          const SizedBox(height: ConcreteSpacing.lg),
          Text('Membros (${team.members.length})', style: text.titleLarge),
          const SizedBox(height: ConcreteSpacing.sm),
          for (final m in team.members)
            _MemberTile(
              member: m,
              isMe: m.memberId == myMemberId,
              actions: me == null
                  ? const []
                  : _memberActions(context, ref, me, m, writable),
            ),
          if (team.invites.isNotEmpty) ...[
            const SizedBox(height: ConcreteSpacing.lg),
            Text(
              'Convites pendentes (${team.invites.length})',
              style: text.titleLarge,
            ),
            const SizedBox(height: ConcreteSpacing.sm),
            for (final i in team.invites)
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(i.email),
                subtitle: Text(
                  '${i.role.label} · expira em ${formatBusinessDate(i.expiresAt)}',
                ),
                trailing: TextButton(
                  onPressed: () => _revoke(context, ref, i),
                  child: const Text('Revogar'),
                ),
              ),
          ],
        ],
      ),
    );
  }

  List<_MemberAction> _memberActions(
    BuildContext context,
    WidgetRef ref,
    Member me,
    Member target,
    bool writable,
  ) {
    if (!TeamRules.canManage(me, target)) return const [];
    final roles = TeamRules.assignableRoles(me, target);
    final isMe = me.memberId == target.memberId;
    return [
      if (writable && roles.isNotEmpty)
        _MemberAction(
          'Alterar papel',
          () => _changeRole(context, ref, target, roles),
        ),
      _MemberAction(
        isMe ? 'Sair da equipe' : 'Remover',
        () => _remove(context, ref, target, isMe),
      ),
    ];
  }

  Future<void> _openInvite(
    BuildContext context,
    WidgetRef ref,
    Member? me,
  ) async {
    final email = await showDialog<String>(
      context: context,
      builder: (_) => InviteDialog(
        roles: TeamRules.invitableRoles(me),
        onSubmit: (email, role, key) async {
          try {
            await withStepUp(
              context,
              ref,
              () => ref
                  .read(teamControllerProvider.notifier)
                  .invite(email: email, role: role, idempotencyKey: key),
            );
            return null;
          } on Object catch (e) {
            return problemMessage(e);
          }
        },
      ),
    );
    if (email != null && context.mounted) {
      _snack(context, 'Convite enviado para $email.');
    }
  }

  Future<void> _revoke(BuildContext context, WidgetRef ref, Invite i) async {
    final ok = await _confirm(
      context,
      title: 'Revogar convite?',
      body: 'O convite para ${i.email} deixa de valer e a vaga fica livre.',
      action: 'Revogar',
    );
    if (!ok || !context.mounted) return;
    await _run(
      context,
      ref,
      () => ref.read(teamControllerProvider.notifier).revokeInvite(i.inviteId),
      'Convite revogado.',
    );
  }

  Future<void> _changeRole(
    BuildContext context,
    WidgetRef ref,
    Member target,
    List<MemberRole> roles,
  ) async {
    final role = await showDialog<MemberRole>(
      context: context,
      builder: (context) => SimpleDialog(
        title: Text('Papel de ${target.displayName}'),
        children: [
          for (final r in roles)
            SimpleDialogOption(
              onPressed: () => Navigator.of(context).pop(r),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: ConcreteSpacing.sm,
                ),
                child: Text(r.label),
              ),
            ),
        ],
      ),
    );
    if (role == null || !context.mounted) return;
    await _run(
      context,
      ref,
      () => ref
          .read(teamControllerProvider.notifier)
          .changeRole(target.memberId, role),
      'Papel alterado para ${role.label}.',
    );
  }

  Future<void> _remove(
    BuildContext context,
    WidgetRef ref,
    Member target,
    bool isMe,
  ) async {
    final ok = await _confirm(
      context,
      title: isMe ? 'Sair da equipe?' : 'Remover ${target.displayName}?',
      body: isMe
          ? 'Você perde o acesso à empresa.'
          : 'A pessoa perde o acesso na hora e a vaga fica livre.',
      action: isMe ? 'Sair' : 'Remover',
    );
    if (!ok || !context.mounted) return;
    await _run(
      context,
      ref,
      () => ref.read(teamControllerProvider.notifier).remove(target.memberId),
      isMe ? 'Você saiu da equipe.' : 'Membro removido.',
    );
  }

  static Future<void> _run(
    BuildContext context,
    WidgetRef ref,
    Future<void> Function() action,
    String success,
  ) async {
    try {
      await withStepUp(context, ref, action);
      if (context.mounted) _snack(context, success);
    } on Object catch (e) {
      if (context.mounted) _snack(context, problemMessage(e));
    }
  }

  static void _snack(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  static Future<bool> _confirm(
    BuildContext context, {
    required String title,
    required String body,
    required String action,
  }) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(body),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(action),
          ),
        ],
      ),
    );
    return ok ?? false;
  }
}

class _MemberAction {
  const _MemberAction(this.label, this.onSelected);

  final String label;
  final VoidCallback onSelected;
}

class _MemberTile extends StatelessWidget {
  const _MemberTile({
    required this.member,
    required this.isMe,
    required this.actions,
  });

  final Member member;
  final bool isMe;
  final List<_MemberAction> actions;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(isMe ? '${member.displayName} (você)' : member.displayName),
      subtitle: Text('${member.role.label} · ${member.email}'),
      trailing: actions.isEmpty
          ? null
          : PopupMenuButton<int>(
              tooltip: 'Ações para ${member.displayName}',
              onSelected: (i) => actions[i].onSelected(),
              itemBuilder: (_) => [
                for (var i = 0; i < actions.length; i++)
                  PopupMenuItem(value: i, child: Text(actions[i].label)),
              ],
            ),
    );
  }
}
