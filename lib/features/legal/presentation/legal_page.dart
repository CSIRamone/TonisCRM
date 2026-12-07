import 'package:flutter/material.dart';

import '../../../core/design_system/design_system.dart';
import '../domain/legal_texts.dart';

/// `/termos` e `/privacidade`: abertas sem login (o cadastro e as lojas apontam para elas).
class LegalPage extends StatelessWidget {
  const LegalPage({super.key, required this.document});

  final LegalDocument document;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: Text(document.title)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            padding: const EdgeInsets.all(ConcreteSpacing.md),
            children: [
              Text(
                'Atualizado em ${document.updatedAt}',
                style: text.bodySmall,
              ),
              const SizedBox(height: ConcreteSpacing.sm),
              ConcreteBlock(
                child: Text(kLegalDraftNotice, style: text.bodySmall),
              ),
              for (final (title, paragraphs) in document.sections) ...[
                const SizedBox(height: ConcreteSpacing.md),
                Text(title, style: text.titleMedium),
                for (final p in paragraphs)
                  Padding(
                    padding: const EdgeInsets.only(top: ConcreteSpacing.xs),
                    child: Text(p, style: text.bodyMedium),
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
