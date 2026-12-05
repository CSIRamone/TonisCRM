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
    'seats-exceed-plan' =>
      'Há mais usuários e convites do que este plano permite. Escolha um plano maior ou libere vagas.',
    'renewal-too-early' => 'A renovação abre 7 dias antes do vencimento.',
    'plan-change-unavailable' =>
      'A troca de plano ou ciclo com o período em andamento ainda não está disponível.',
    'subscription-canceled' =>
      'A assinatura está cancelada. Fale com o suporte para reativar.',
    'price-unavailable' => 'Este plano está sem preço no momento.',
    'plan-invalid' => 'Plano indisponível.',
    'method-unavailable' => 'Forma de pagamento indisponível.',
    'quote-expired' =>
      'O valor cotado expirou. Escolha o plano de novo para gerar um novo Pix.',
    'quote-not-found' => 'Cotação não encontrada. Escolha o plano de novo.',
    'open-charge-exists' => 'Já existe um Pix aguardando pagamento.',
    'payment-gateway-unavailable' =>
      'Não foi possível gerar o Pix agora. Tente de novo em instantes.',
    'invoice-not-found' => 'Fatura não encontrada.',
    'invoice-not-paid' => 'O recibo só fica disponível depois do pagamento.',
    'rate-invalid' => 'A comissão precisa ficar entre 0% e 100%.',
    'settings-invalid' => 'Preencha todas as configurações.',
    'rule-not-found' => 'Esta regra já foi removida.',
    'rule-scope-invalid' => 'Tipo de regra inválido.',
    'commission-not-found' => 'Comissão não encontrada.',
    'commission-already-decided' =>
      'Esta comissão já foi aprovada ou recusada.',
    'second-approver-must-differ' =>
      'A segunda aprovação precisa ser de outro administrador.',
    'second-approval-requires-admin' =>
      'Só um administrador dá a segunda aprovação.',
    'reason-required' => 'Escreva o motivo (5 a 500 caracteres).',
    'status-invalid' => 'Filtro inválido.',
    'invalid-credentials' => 'E-mail ou senha incorretos.',
    'no-active-membership' =>
      'Seu acesso a esta empresa foi encerrado. Fale com um administrador.',
    'mfa-invalid' => 'Código incorreto. Confira o app autenticador.',
    'challenge-expired' => 'O tempo para o código acabou. Entre de novo.',
    'code-invalid' =>
      'Código inválido ou vencido. Peça um novo código por e-mail.',
    'weak-password' => 'A senha precisa ter de 12 a 128 caracteres.',
    'too-many-attempts' => 'Muitas tentativas. Aguarde alguns minutos.',
    'session-expired' => 'Sua sessão terminou. Entre novamente.',
    'invalid-signup' => 'Confira o nome da empresa, o segmento e o seu nome.',
    'invalid-request' => 'Preencha todos os campos.',
    'auth-unavailable' => 'O login está indisponível agora. Tente mais tarde.',
    'server-busy' => 'Servidor ocupado. Tente de novo em instantes.',
    _ => 'Não foi possível concluir. Tente de novo.',
  },
  NetworkFailure() => 'Sem conexão com o servidor. Tente de novo.',
  _ => 'Não foi possível concluir. Tente de novo.',
};
