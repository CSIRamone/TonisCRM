import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/design_system/design_system.dart';

/// Início provisório: atalhos para as telas prontas. O painel real vem com vendas.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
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
      appBar: AppBar(title: const Text("TONI'S CRM")),
      body: ListView(
        padding: const EdgeInsets.all(ConcreteSpacing.md),
        children: [
          entry('Assinatura', 'Estado, prazos e vagas', '/cobranca'),
          entry('Equipe', 'Membros, convites e papéis', '/equipe'),
          entry('Comissões', 'Lançamentos e aprovação', '/comissoes'),
          entry(
            'Configurações',
            'Segmento, comissão e metas',
            '/configuracoes',
          ),
          entry('Design system', 'Componentes do tema Concreto', '/design'),
        ],
      ),
    );
  }
}
