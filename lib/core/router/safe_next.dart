/// Destino depois do login (`/login?next=`). Só caminho relativo de uma allowlist: nada de
/// `//host`, esquema, `\` ou rota desconhecida (open redirect).
String safeNext(String? next) {
  if (next == null || next.isEmpty) return '/';
  if (!next.startsWith('/') || next.startsWith('//') || next.contains('\\')) {
    return '/';
  }
  final uri = Uri.tryParse(next);
  if (uri == null || uri.hasScheme || uri.hasAuthority) return '/';
  final first = uri.pathSegments.isEmpty ? '' : uri.pathSegments.first;
  return kProtectedSections.contains(first) ? uri.path : '/';
}

/// Seções que exigem login (primeiro segmento do caminho).
const kProtectedSections = {
  '',
  'cobranca',
  'clientes',
  'funil',
  'pauta',
  'mensagens',
  'painel',
  'sincronizacao',
  'vendas',
  'produtos',
  'equipe',
  'comissoes',
  'configuracoes',
  'conta',
};

/// Rotas abertas sem login.
const kPublicPaths = {
  '/login',
  '/cadastro',
  '/primeiro-acesso',
  '/design',
  '/termos',
  '/privacidade',
};
