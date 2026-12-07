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
    'plan-change-unavailable' || 'plan-change-at-renewal' =>
      'Plano menor ou troca de ciclo só na renovação, a partir de 7 dias antes do vencimento.',
    'renewal-already-paid' =>
      'A renovação já está paga. Trocas valem a partir do novo período.',
    'quote-stale' =>
      'A assinatura mudou depois da cotação. Escolha o plano de novo.',
    'subscription-purged' =>
      'A conta foi encerrada e os dados já foram apagados.',
    'subscription-canceled' => 'A assinatura já está cancelada.',
    'no-cancellation-scheduled' =>
      'Não há cancelamento agendado para desfazer.',
    'reason-invalid' => 'Escolha um motivo.',
    'legal-name-invalid' =>
      'Informe o nome ou a razão social (2 a 200 caracteres).',
    'field-too-long' => 'Algum campo do endereço está longo demais.',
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
    'confirmation-mismatch' => 'O texto de confirmação não confere.',
    'terms-not-accepted' =>
      'Aceite os Termos de Uso e a Política de Privacidade vigentes. Atualize o app se precisar.',
    'ai-disabled' => 'O assistente de IA está desligado na empresa.',
    'ai-provider-not-allowed' =>
      'Esta opção de IA não está liberada na empresa.',
    'ai-consent-required' =>
      'Aceite o uso desta opção de IA antes de continuar.',
    'ai-credits-exhausted' =>
      'Os créditos de IA acabaram neste mês. O app continua funcionando.',
    'ai-provider-unavailable' =>
      'A IA não respondeu agora. Tente de novo em instantes.',
    'ai-refused' => 'A IA não quis responder a este pedido.',
    'ai-output-invalid' =>
      'A IA respondeu fora do formato esperado. Tente de novo.',
    'provider-invalid' => 'Opção de IA inválida.',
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
    'customer-not-found' => 'Cliente não encontrado (ou de outra carteira).',
    'document-already-registered' => 'Já existe um cliente com este CPF/CNPJ.',
    'document-invalid' => 'CPF/CNPJ inválido.',
    'version-conflict' =>
      'Outra pessoa alterou este registro. Recarregue e faça a edição de novo.',
    'version-required' => 'Recarregue a tela e tente de novo.',
    'customer-anonymized' => 'Cliente anonimizado não pode ser alterado.',
    'kind-invalid' => 'Escolha pessoa física ou jurídica.',
    'name-invalid' => 'Informe o nome (2 a 200 caracteres).',
    'trade-name-invalid' => 'Nome fantasia inválido.',
    'email-invalid' => 'E-mail inválido.',
    'phone-invalid' => 'Telefone inválido. Use DDD + número.',
    'postal-code-invalid' => 'CEP inválido.',
    'state-invalid' => 'UF inválida.',
    'address-invalid' => 'Endereço inválido ou longo demais.',
    'tags-invalid' => 'No máximo 10 etiquetas, de até 30 caracteres.',
    'notes-invalid' => 'Observações longas demais (máx. 2.000).',
    'contacts-invalid' => 'Confira os contatos (nome obrigatório, até 20).',
    'owner-invalid' => 'O responsável precisa ser membro ativo da equipe.',
    'transfer-invalid' => 'Escolha origem e destino diferentes.',
    'import-empty' => 'O arquivo está vazio.',
    'import-too-large' => 'Arquivo grande demais (até 1 MB e 2.000 clientes).',
    'import-header-invalid' =>
      'A primeira linha precisa ter os nomes das colunas, com "nome".',
    'page-invalid' || 'search-invalid' => 'Busca inválida.',
    'opportunity-not-found' => 'Oportunidade não encontrada.',
    'opportunity-closed' =>
      'Esta oportunidade já foi ganha ou perdida. Reabra para mexer.',
    'stage-in-use' =>
      'Uma etapa removida ainda tem oportunidades em aberto. Mova-as antes.',
    'stages-invalid' => 'Cada etapa precisa de um nome diferente (até 12).',
    'stage-invalid' => 'Etapa inválida. Recarregue o funil.',
    'title-invalid' => 'Informe o título (2 a 200 caracteres).',
    'estimate-invalid' => 'Valor estimado inválido.',
    'date-invalid' => 'Data de previsão inválida.',
    'lost-reason-invalid' => 'Escolha o motivo da perda.',
    'lost-note-invalid' => 'Explique o motivo (até 500 caracteres).',
    'activity-kind-invalid' => 'Tipo de atividade inválido.',
    'activity-invalid' => 'Descreva a atividade (até 2.000 caracteres).',
    'product-not-found' => 'Produto não encontrado.',
    'sku-already-registered' => 'Já existe um produto com este código.',
    'sku-invalid' => 'Código inválido (até 40 caracteres).',
    'unit-invalid' => 'Unidade inválida: até 6 letras maiúsculas ou números.',
    'price-invalid' => 'Preço inválido.',
    'tax-invalid' => 'Imposto entre 0 e 100%.',
    'sale-not-found' => 'Venda não encontrada.',
    'sale-not-draft' => 'Esta venda já foi fechada ou cancelada.',
    'sale-empty' => 'Adicione ao menos um produto antes de fechar.',
    'customer-invalid' => 'Escolha um cliente ativo da sua carteira.',
    'seller-invalid' => 'O vendedor precisa ser membro ativo da equipe.',
    'seller-inactive' =>
      'O vendedor desta venda saiu da empresa. Troque o vendedor antes de fechar.',
    'product-invalid' => 'Produto inválido.',
    'product-archived' => 'Um dos produtos foi arquivado. Remova-o da venda.',
    'quantity-invalid' => 'Quantidade inválida (maior que zero, até 3 casas).',
    'items-invalid' => 'No máximo 200 itens por venda.',
    'discount-invalid' => 'Desconto entre 0 e 100%.',
    'discount-over-limit' =>
      'Desconto acima do seu limite. Peça a um gerente para aplicar.',
    'freight-invalid' => 'Frete inválido.',
    'goals-disabled' =>
      'Metas desligadas. Um admin pode ligar em Configurações.',
    'month-invalid' => 'Mês inválido.',
    'month-closed' => 'Metas de meses passados não mudam.',
    'target-invalid' => 'Meta inválida (maior que zero).',
    'member-invalid' => 'Escolha um membro ativo da equipe.',
    'offline-expired' =>
      'Dados offline expiraram (72 h sem sincronizar). Conecte-se para atualizar.',
    'pending-sync' =>
      'Aguardando sincronizar. Tente de novo quando a conexão voltar.',
    'agenda-item-not-found' => 'Compromisso não encontrado.',
    'agenda-not-open' => 'Este compromisso não está em aberto.',
    'agenda-canceled' => 'Este compromisso foi cancelado.',
    'agenda-checked-in' =>
      'Já tem check-in: a data e o tipo não podem mais mudar.',
    'checkin-not-allowed' =>
      'Check-in só em visitas, por quem é o responsável.',
    'already-checked-in' => 'O check-in desta visita já foi feito.',
    'checkin-out-of-window' => 'Check-in só perto do horário da visita.',
    'location-invalid' => 'Localização inválida. Tente de novo.',
    'duration-invalid' => 'Duração inválida.',
    'reminder-invalid' => 'Lembrete inválido.',
    'recurrence-invalid' => 'Repetição inválida (2 a 52 vezes).',
    'opportunity-invalid' => 'Oportunidade inválida ou fechada.',
    'outcome-invalid' => 'Resultado muito longo (até 2000 caracteres).',
    'range-invalid' => 'Período inválido.',
    'template-name-taken' => 'Já existe um modelo com esse nome.',
    'template-limit-reached' => 'Limite de 50 modelos ativos. Arquive algum.',
    'template-not-found' => 'Modelo não encontrado (pode ter sido arquivado).',
    'template-body-invalid' => 'Texto do modelo: 1 a 1.000 caracteres.',
    'template-invalid' => 'Modelo inexistente.',
    'channel-invalid' => 'Canal inválido.',
    'commission-already-approved' =>
      'A comissão desta venda já foi aprovada. Fale com o administrador.',
    _ => 'Não foi possível concluir. Tente de novo.',
  },
  NetworkFailure() => 'Sem conexão com o servidor. Tente de novo.',
  _ => 'Não foi possível concluir. Tente de novo.',
};
