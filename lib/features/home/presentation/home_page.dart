import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/auth/auth_controller.dart';
import '../../../core/auth/me.dart';
import '../../../core/design_system/design_system.dart';
import '../../onboarding/presentation/onboarding_checklist.dart';
import '../../subscription/presentation/subscription_alert_banner.dart';

/// Início provisório: atalhos para as telas prontas. O painel real vem com vendas.
class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(meProvider).value;
    final text = Theme.of(context).textTheme;
    Widget entry(String title, String detail, String path) => Padding(
      padding: const EdgeInsets.only(bottom: ConcreteSpacing.sm),
      child: InkWell(
        onTap: () => context.push(path),
        child: ConcreteBlock(
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: text.titleMedium),
                    Text(detail, style: text.bodySmall),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text("TONI'S CRM"),
        actions: [
          IconButton(
            tooltip: 'Minha conta',
            icon: const Icon(Icons.account_circle_outlined),
            onPressed: () => context.push('/conta'),
          ),
          TextButton(
            onPressed: () => ref.read(authControllerProvider.notifier).logout(),
            child: const Text('Sair'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(ConcreteSpacing.md),
        children: [
          if (me != null) ...[
            Text(me.displayName, style: text.titleLarge),
            Text(
              '${me.organizationName} · ${me.role.label}',
              style: text.bodySmall,
            ),
            const SizedBox(height: ConcreteSpacing.md),
          ],
          const SubscriptionAlertBanner(),
          const OnboardingChecklist(),
          entry(
            'Painel',
            'Vendas, funil, comissão, metas e ranking',
            '/painel',
          ),
          entry('Clientes', 'Carteira, busca e importação', '/clientes'),
          entry('Pauta', 'Visitas, ligações e tarefas do dia', '/pauta'),
          entry(
            'Mensagens',
            'Modelos de WhatsApp e modo sequência',
            '/mensagens',
          ),
          entry('Funil', 'Oportunidades, etapas e atividades', '/funil'),
          entry('Vendas', 'Pedidos, fechamento e cancelamento', '/vendas'),
          entry('Produtos', 'Catálogo e preços', '/produtos'),
          entry('Assinatura', 'Estado, prazos e vagas', '/cobranca'),
          entry('Equipe', 'Membros, convites e papéis', '/equipe'),
          entry('Comissões', 'Lançamentos e aprovação', '/comissoes'),
          entry(
            'Configurações',
            'Segmento, comissão e metas',
            '/configuracoes',
          ),
          entry(
            'Assistente de IA',
            'Resumo do cliente, créditos e consentimentos',
            '/configuracoes/ia',
          ),
          entry(
            'Minha conta',
            'Dados, termos, sair e excluir a conta',
            '/conta',
          ),
          entry('Design system', 'Componentes do tema Concreto', '/design'),
        ],
      ),
    );
  }
}
