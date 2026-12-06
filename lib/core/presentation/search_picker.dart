import 'dart:async';

import 'package:flutter/material.dart';

import '../network/problem_messages.dart';
import 'async_states.dart';

/// Diálogo de escolha com busca (espera a digitação). Devolve o item tocado, ou `null`.
class SearchPickerDialog<T> extends StatefulWidget {
  const SearchPickerDialog({
    super.key,
    required this.title,
    required this.hint,
    required this.search,
    required this.label,
    this.subtitle,
  });

  final String title;
  final String hint;
  final Future<List<T>> Function(String text) search;
  final String Function(T item) label;
  final String? Function(T item)? subtitle;

  @override
  State<SearchPickerDialog<T>> createState() => _SearchPickerDialogState<T>();
}

class _SearchPickerDialogState<T> extends State<SearchPickerDialog<T>> {
  late Future<List<T>> _future = widget.search('');
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  void _onChanged(String text) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), () {
      if (mounted) setState(() => _future = widget.search(text.trim()));
    });
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(widget.title),
    content: SizedBox(
      width: 400,
      height: 420,
      child: Column(
        children: [
          TextField(
            autofocus: true,
            onChanged: _onChanged,
            decoration: InputDecoration(
              labelText: 'Buscar',
              hintText: widget.hint,
              prefixIcon: const Icon(Icons.search),
            ),
          ),
          Expanded(
            child: FutureBuilder<List<T>>(
              future: _future,
              builder: (context, snap) {
                if (snap.hasError) {
                  return Center(child: Text(problemMessage(snap.error!)));
                }
                final items = snap.data;
                if (items == null) return const LoadingView();
                if (items.isEmpty) {
                  return const Center(child: Text('Nada encontrado.'));
                }
                return ListView(
                  children: [
                    for (final item in items)
                      ListTile(
                        title: Text(widget.label(item)),
                        subtitle: switch (widget.subtitle?.call(item)) {
                          final String s => Text(s),
                          null => null,
                        },
                        onTap: () => Navigator.pop(context, item),
                      ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Voltar'),
      ),
    ],
  );
}
