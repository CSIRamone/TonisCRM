/// Versão dos Termos de Uso e da Política de Privacidade exibida no app. O servidor recusa o
/// cadastro se ela não for a vigente (`terms-not-accepted`): mudou o texto, suba a versão aqui
/// e em `tonis.identity.terms-version`.
const kTermsVersion = 1;

/// Um documento legal: título e seções (título + parágrafos), só texto.
final class LegalDocument {
  const LegalDocument({
    required this.title,
    required this.updatedAt,
    required this.sections,
  });

  final String title;
  final String updatedAt;
  final List<(String, List<String>)> sections;
}

/// Aviso fixo no topo: os textos são minuta até a revisão jurídica.
const kLegalDraftNotice =
    'Minuta para revisão jurídica. Os dados de contato do encarregado e da empresa '
    'serão preenchidos antes do lançamento.';

const termsOfUse = LegalDocument(
  title: 'Termos de Uso',
  updatedAt: '06/12/2026 (versão $kTermsVersion)',
  sections: [
    (
      '1. O serviço',
      [
        'O Toni\'s CRM é um sistema de gestão de vendas para empresas: clientes, funil, '
            'pauta, vendas, comissões e metas, no aplicativo Android, iOS e no navegador.',
        'A empresa que contrata (titular) é responsável pelos usuários que convida e pelos '
            'dados que cadastra.',
      ],
    ),
    (
      '2. Conta e segurança',
      [
        'O acesso exige e-mail, senha e um segundo fator (código do aplicativo autenticador). '
            'Guarde os códigos de recuperação em lugar seguro.',
        'Cada usuário é pessoal e intransferível. Avise a empresa se suspeitar de uso indevido.',
      ],
    ),
    (
      '3. Planos, pagamento e cancelamento',
      [
        'Os planos diferem apenas pelo número de usuários. O teste grátis dura 14 dias.',
        'O titular pode cancelar a qualquer momento; o acesso segue até o fim do período pago. '
            'Sem pagamento, há carência e depois acesso somente leitura, conforme informado no app.',
        'Pedidos de reembolso seguem o direito de arrependimento previsto no Código de Defesa do '
            'Consumidor, quando aplicável.',
      ],
    ),
    (
      '4. Uso aceitável',
      [
        'É proibido usar o serviço para enviar mensagens não solicitadas em massa, armazenar dados '
            'obtidos ilegalmente ou tentar acessar dados de outras empresas.',
        'Mensagens por WhatsApp são enviadas pelo seu próprio aplicativo; você é responsável pelo '
            'conteúdo e pelo consentimento dos destinatários.',
      ],
    ),
    (
      '5. Assistente de IA',
      [
        'O assistente é opcional e só funciona se a empresa ligar. Ele sugere; nada é executado '
            'sem a sua confirmação. Confira as sugestões antes de agir.',
      ],
    ),
    (
      '6. Exclusão de conta',
      [
        'Você pode excluir a sua conta pelo app, em Minha conta. Se você for o titular, excluir a '
            'conta encerra a empresa e o acesso de toda a equipe.',
      ],
    ),
    (
      '7. Alterações',
      [
        'Mudanças relevantes nestes termos serão avisadas no app e por e-mail com antecedência.',
      ],
    ),
  ],
);

const privacyPolicy = LegalDocument(
  title: 'Política de Privacidade',
  updatedAt: '06/12/2026 (versão $kTermsVersion)',
  sections: [
    (
      '1. Quem trata os dados',
      [
        'Dados dos clientes cadastrados pela sua empresa: a empresa é a controladora e o Toni\'s '
            'CRM é o operador, tratando os dados apenas para prestar o serviço.',
        'Dados de cadastro dos usuários e de cobrança: o Toni\'s CRM é o controlador.',
      ],
    ),
    (
      '2. Dados que coletamos',
      [
        'Usuários: nome, e-mail, papel na empresa, registros de acesso e de segurança.',
        'Cobrança: dados de faturamento da empresa (razão social, CPF/CNPJ, endereço). Dados de '
            'cartão não passam pelos nossos servidores.',
        'Check-in de visita: a localização só é lida quando você toca em "Fazer check-in".',
      ],
    ),
    (
      '3. Para que usamos',
      [
        'Prestar o serviço, proteger as contas (segundo fator, alertas), cobrar a assinatura e '
            'cumprir obrigações legais. Não vendemos dados nem usamos para publicidade.',
      ],
    ),
    (
      '4. Assistente de IA',
      [
        'Quando ligado pela empresa e com o seu consentimento, um resumo do cliente é enviado ao '
            'provedor escolhido sem nome, CPF/CNPJ, e-mail, telefone ou endereço. Guardamos só '
            'quem pediu e quando, nunca o conteúdo.',
      ],
    ),
    (
      '5. Compartilhamento',
      [
        'Com provedores necessários ao serviço: hospedagem no Brasil, envio de e-mails, meio de '
            'pagamento (Mercado Pago) e, se usado, o provedor de IA.',
      ],
    ),
    (
      '6. Guarda e exclusão',
      [
        'No celular, uma cópia cifrada da carteira e da pauta fica no aparelho por até 72 horas '
            'sem sincronizar e é apagada ao sair da conta.',
        'Ao excluir a conta, os seus dados de acesso são anonimizados na hora. Os dados de uma '
            'empresa encerrada ficam guardados por 60 dias e depois são apagados.',
      ],
    ),
    (
      '7. Seus direitos',
      [
        'Você pode pedir acesso, correção, portabilidade e exclusão dos seus dados. Clientes da '
            'sua empresa devem falar com a própria empresa, que é a controladora.',
        'Encarregado (DPO): contato a definir antes do lançamento.',
      ],
    ),
  ],
);
