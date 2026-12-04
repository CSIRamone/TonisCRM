import 'api_exception.dart';

/// Mensagem em pt-BR para uma falha da API, pelo código estável do problema.
///
/// O `title` do servidor não é exibido: o texto da tela é responsabilidade do app.
String problemMessage(Object error) => switch (error) {
  ApiProblem(code: final code) => switch (code) {
    'unauthenticated' => 'Sua sessão terminou. Entre novamente.',
    'step-up-required' =>
      'Confirme sua identidade com o código MFA para continuar.',
    'forbidden-role' => 'Seu papel não permite esta ação.',
    'seat-limit-reached' =>
      'Todas as vagas do plano estão em uso. Revogue um convite, remova alguém ou troque de plano.',
    'already-member' => 'Este e-mail já é de alguém da equipe.',
    'invite-pending' => 'Já existe um convite pendente para este e-mail.',
    'owner-protected' =>
      'O responsável pela conta não pode ser removido nem ter o papel alterado.',
    'last-admin' => 'A empresa precisa de pelo menos um administrador.',
    'subscription-read-only' =>
      'A assinatura está sem acesso de escrita. Regularize o pagamento para continuar.',
    'invalid-email' => 'E-mail inválido.',
    'invalid-role' => 'Papel inválido.',
    'member-not-found' => 'Este membro não está mais na equipe.',
    'invite-not-found' => 'Este convite não está mais pendente.',
    'idempotency-key-reused' =>
      'Esta operação já foi enviada com outros dados. Abra o formulário de novo.',
    _ => 'Não foi possível concluir. Tente de novo.',
  },
  NetworkFailure() => 'Sem conexão com o servidor. Tente de novo.',
  _ => 'Não foi possível concluir. Tente de novo.',
};
