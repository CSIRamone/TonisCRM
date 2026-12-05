import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/design_system/design_system.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/network/idempotency_key.dart';
import '../../../core/network/problem_messages.dart';
import '../application/customer_providers.dart';
import '../domain/customer_models.dart';

/// `/clientes/importar`: escolhe a planilha, valida (sem gravar) e importa tudo ou nada.
class ImportCustomersPage extends ConsumerStatefulWidget {
  const ImportCustomersPage({super.key});

  @override
  ConsumerState<ImportCustomersPage> createState() =>
      _ImportCustomersPageState();
}

class _ImportCustomersPageState extends ConsumerState<ImportCustomersPage> {
  PickedCsv? _file;
  ImportResult? _check;
  String? _key;
  bool _busy = false;
  String? _error;

  Future<void> _pick() async {
    setState(() => _error = null);
    final PickedCsv? file;
    try {
      file = await ref.read(csvPickerProvider)();
    } on Object {
      if (mounted) setState(() => _error = 'Não foi possível ler o arquivo.');
      return;
    }
    if (file == null || !mounted) return;
    setState(() {
      _file = file;
      _check = null;
      // Arquivo novo, intenção nova.
      _key = newIdempotencyKey();
      _busy = true;
    });
    try {
      final check = await ref
          .read(customerRepositoryProvider)
          .importCsv(file.text, dryRun: true);
      if (mounted) setState(() => _check = check);
    } on Object catch (e) {
      if (mounted) setState(() => _error = problemMessage(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _import() async {
    final file = _file;
    if (file == null) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final result = await ref
          .read(customerRepositoryProvider)
          .importCsv(file.text, dryRun: false, idempotencyKey: _key);
      if (!mounted) return;
      if (result.errors.isNotEmpty) {
        setState(() {
          _check = result;
          _busy = false;
        });
        return;
      }
      refreshCustomers(ref);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            result.created == 1
                ? '1 cliente importado.'
                : '${result.created} clientes importados.',
          ),
        ),
      );
      context.pop();
    } on Object catch (e) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = problemMessage(e);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final check = _check;
    return Scaffold(
      appBar: AppBar(title: const Text('Importar clientes')),
      body: ListView(
        padding: const EdgeInsets.all(ConcreteSpacing.md),
        children: [
          Text(
            'Salve a planilha como CSV. A primeira linha tem os nomes das colunas:',
            style: text.bodyMedium,
          ),
          const SizedBox(height: ConcreteSpacing.sm),
          const ConcreteBlock(
            child: SelectableText(
              'nome; tipo (PF/PJ); cpf/cnpj; nome fantasia; email; telefone; '
              'cep; logradouro; numero; complemento; bairro; cidade; uf; '
              'etiquetas; observacoes',
            ),
          ),
          const SizedBox(height: ConcreteSpacing.sm),
          Text(
            'Só "nome" é obrigatória. Etiquetas vão separadas por "|". '
            'Até 2.000 clientes por arquivo. Se houver qualquer erro, nada é importado: '
            'corrija as linhas indicadas e escolha o arquivo de novo.',
            style: text.bodySmall,
          ),
          const SizedBox(height: ConcreteSpacing.md),
          OutlinedButton.icon(
            onPressed: _busy ? null : _pick,
            icon: const Icon(Icons.upload_file),
            label: Text(_file == null ? 'Escolher arquivo' : 'Escolher outro'),
          ),
          if (_file != null) ...[
            const SizedBox(height: ConcreteSpacing.sm),
            Text(_file!.name, style: text.labelLarge),
          ],
          if (_busy) ...[
            const SizedBox(height: ConcreteSpacing.md),
            const Center(child: CircularProgressIndicator()),
          ],
          if (_error != null) ...[
            const SizedBox(height: ConcreteSpacing.md),
            ConcreteBlock(marked: true, child: Text(_error!)),
          ],
          if (check != null && !_busy) ...[
            const SizedBox(height: ConcreteSpacing.md),
            if (check.errors.isEmpty) ...[
              Text(
                check.valid == 1
                    ? '1 cliente pronto para importar.'
                    : '${check.valid} clientes prontos para importar.',
                style: text.titleMedium,
              ),
              const SizedBox(height: ConcreteSpacing.md),
              FilledButton(
                onPressed: check.valid == 0 ? null : _import,
                child: Text(
                  check.valid == 1
                      ? 'Importar 1 cliente'
                      : 'Importar ${check.valid} clientes',
                ),
              ),
            ] else ...[
              Text(
                'Corrija ${check.errors.length == 1 ? 'a linha abaixo' : 'as linhas abaixo'} '
                'e escolha o arquivo de novo.',
                style: text.titleMedium,
              ),
              const SizedBox(height: ConcreteSpacing.sm),
              for (final e in check.errors)
                Padding(
                  padding: const EdgeInsets.only(bottom: ConcreteSpacing.xs),
                  child: Text(
                    'Linha ${e.line}: ${problemMessage(ApiProblem(status: 422, code: e.code, title: ''))}',
                  ),
                ),
            ],
          ],
        ],
      ),
    );
  }
}
