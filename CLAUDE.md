# Toni'sCRM: plano de handoff

Idioma: UI e comunicação em pt-BR; identificadores em inglês.
Data do plano: 04/12/2026. Estado (07/12/2026): **iterações 0 a 5, 7 e 8, login (L), clientes (C1), vendas (C3), funil (C2), pauta (C4), WhatsApp (C5), sync/offline (C6), painel/metas (C7), IA (C8) e lançamento (C9) concluídas; 10 (hardening) em andamento, parte local feita; ~90% do MVP** (ver seções 8 e 11). Pendências de decisão 1 a 8 resolvidas em 04/12/2026 (ver seção 9).

## 1. Produto
CRM de vendas para vendedores e gerentes (Brasil). Android, iOS e painel web.
- Perfis: ORG_ADMIN (pode haver vários, cada um conta como usuário do plano), MANAGER, SELLER.
- Comissão sobre venda fechada. Regra por precedência: cliente > vendedor > padrão.
  - Base (bruto ou líquido de desconto) é configuração da empresa (`GROSS | NET_OF_DISCOUNT`).
  - Frete e impostos ficam fora da base.
  - O gerente/admin aprova a própria comissão com MFA recente e log (sinalizado como autoaprovação).
  - Com 2 ou mais admins, a autoaprovação é proibida: exige 2ª aprovação de outro admin. Com 1 admin só, vale a autoaprovação com MFA recente e log sinalizado.
  - Metas são opcionais (`goals_enabled`).
- Segmento configurável: B2B, B2C ou BOTH.
- WhatsApp: só `wa.me` com o WhatsApp do próprio usuário. Sem API oficial. Registro "Você enviou?" com 1 toque e modo sequência.
- Mini-agente "Pauta": regras determinísticas no cliente. Só propõe ações (allowlist), nunca executa sozinho, com histórico e desfazer.
- IA: o usuário escolhe o provedor numa lista.
  - Opções: BYOK (chave própria, chamada direta do aparelho), IA no aparelho (fase 2), copiar e abrir outro app.
  - Quando a cota acaba, mostrar "créditos de IA acabaram", sem bloquear o app.
  - Consentimento por provedor. O admin da empresa habilita ou desabilita provedores (BYOK desligado por padrão).
- Login: e-mail + senha + MFA TOTP obrigatório.
- Offline: só no app mobile, com indicador claro de offline. Web é online-only no MVP.
- Todos os recursos em todos os planos; muda apenas o nº de usuários (3, 5, 10, 15, 20).

## 2. Stack
- **App:** Flutter (Dart 3), Riverpod com codegen (`@riverpod`), freezed + json_serializable, go_router.
  - Camadas por feature: presentation / application / domain / data.
  - Sem `StateProvider` nem `ChangeNotifier` em código novo. Sem lógica de negócio em widgets.
  - Offline: Drift + SQLite3MultipleCiphers. `sqlcipher_flutter_libs` está descontinuado.
- **Backend:** repositório separado `tonis-crm-api`. Java 17, Spring Boot 4.x, PostgreSQL, Flyway, monólito modular.
  - Pacotes: identity, organization, catalog, subscription, billing, fiscal, notification, backoffice, platformauth, audit.
  - ArchUnit: `backoffice` não acessa módulos de CRM.
  - Spike de compatibilidade concluído em 04/12/2026: Spring Boot 4.2.0 + Java 17 compila, testa e sobe sem ajustes.
- **Sem Firebase nem Supabase.**
  - Notificações locais e e-mail, sem push remoto no MVP.
  - Observabilidade: Sentry ou GlitchTip, sem PII.
- **Hospedagem:** Lightsail SP ou Magalu Cloud, com Postgres privado.
- **Regra de dinheiro:** valores em centavos (`bigint`), HALF_UP, `Clock` injetável, fuso `America/Sao_Paulo`.

## 3. Assinatura e cobrança
- Planos: 3, 5, 10, 15 e 20 usuários, mensal ou anual (anual = 10× mensal, editável).
- **Preços são dados editáveis, nunca constantes no código.** Valores ilustrativos iniciais (a validar):

| Plano | Mensal | Anual |
|---|---|---|
| 3 usuários | R$ 149,70 | R$ 1.497,00 |
| 5 usuários | R$ 249,50 | R$ 2.495,00 |
| 10 usuários | R$ 499,00 | R$ 4.990,00 |
| 15 usuários | R$ 748,50 | R$ 7.485,00 |
| 20 usuários | R$ 998,00 | R$ 9.980,00 |

- Política de preço: `preço = max(1,35 × custo completo, piso de mercado)`.
  - A regra literal "custo + 35%" dá margem negativa, porque o suporte custa de 10 a 25 vezes o markup.
  - Custo fixo da plataforma: cerca de R$ 764/mês na fase 1 e R$ 1.360 com 200 tenants.
  - Taxas do Mercado Pago: Pix 0,99%; cartão de crédito 3,98% a 4,98%.
  - Imposto assumido (Simples): validar com contador.
- Estados: TRIALING (14 d, limite de 5 usuários; ao vencer sem pagamento, GRACE de 3 d e depois SUSPENDED) → ACTIVE → "a vencer" (D-7, derivado, não persistido) → GRACE (D0 a D+5, acesso total) → SUSPENDED (somente leitura, 30 d) → CANCELED (retenção de 60 d) → PURGED.
  - O estado vive no nosso banco; o Mercado Pago é só meio de pagamento.
  - Jobs com trava (ShedLock). Idempotência por `subscription_event(type, period_key)`.
- Mercado Pago:
  - Pix: `POST /v1/payments` com `X-Idempotency-Key` (ou Orders API; fazer um spike de 1 dia). QR renderizado no portal.
  - Cartão recorrente: preapproval **sem plano**, pelo checkout hospedado (`init_point`). Nenhum dado de cartão toca nosso app ou backend (PCI SAQ A [V]).
  - Débito: avulso, só se a API suportar [V]; senão cortar do MVP.
  - Webhook `POST /v1/webhooks/mercadopago`:
    1. Validar `x-signature` (HMAC com `ts`, `v1`, `x-request-id`, `data.id`).
    2. Gravar na inbox (UNIQUE) e responder 200 em menos de 22 s.
    3. Processar de forma assíncrona. Sempre reconsultar o recurso na API, sem confiar no corpo.
    4. Conferir valor, moeda e `external_reference`. Divergência gera alerta e não ativa.
    5. Aplicar o snapshot atual do pagamento, não a ordem dos eventos.
  - Reconciliação: horária para pendentes, diária completa.
  - O retorno do checkout (`back_url`) nunca concede acesso. Consulta o nosso backend.
- O cliente nunca envia valor. Envia `planId`, `cycle` e `method`; o servidor devolve uma cotação (`quote`) válida por 15 min.
- Upgrade: cobra a diferença pro-rata imediatamente. Exemplo: 3 → 5 usuários, 12 dias restantes de 30 = R$ 39,92.
- Downgrade: só na renovação, sem reembolso, e **bloqueado** se os usuários ativos excederem o novo limite.
- Troca mensal ↔ anual: só na renovação.
- Cancelar: exige step-up; o acesso segue até o fim do período pago.
- Reembolso: só no arrependimento de 7 dias (validar com o jurídico).
- Vagas = usuários ativos + convites pendentes. A contagem usa lock (`FOR UPDATE` em `org_entitlement`).
- O último admin não pode se remover nem se rebaixar. Testar a concorrência (write-skew).
- Superfície por plataforma, flag `billing.surface`:
  - Android: `checkoutLink` (abre o navegador do sistema). O app Android **não vai para a Google Play**: distribuição direta de APK assinado, então a política de billing do Play não se aplica. Liberar assim que o fluxo for validado no sandbox do Mercado Pago. Consequência: precisa de canal próprio de atualização (verificar versão mínima na API e baixar APK por HTTPS, com assinatura conferida).
  - iOS: `infoOnly` (só estado e data, sem preço, botão ou link).
  - **iOS: excluir a UI de pagamento em tempo de compilação**, não só por flag (Apple 2.5.19).
  - Fail-closed: valor desconhecido = `infoOnly`.

## 4. Portal web de cobrança (ORG_ADMIN)
- Rota `/cobranca` no app Flutter Web. Vendedor e gerente veem só uma visão neutra ("há pendência, avise o admin", com a data de corte).
- Telas: visão geral, escolha de plano/ciclo (mostra a economia anual), checkout Pix (QR, copia e cola, expiração, polling 3 s e depois 10 s), cartão (com consentimento de renovação), faturas e recibos, usuários vs limite, dados de faturamento (CNPJ/CPF).
- Links de e-mail apontam para rotas fixas, sem token. Sem sessão, vai para `/login?next=` (apenas caminho relativo da allowlist).
- Todos os admins veem e pagam; registrar quem pagou.

## 5. Backoffice da plataforma (dono do SaaS)
**Pedido do usuário:** "opção na URL para entrar como admin e ajustar preços e planos".
**Interpretação segura (obrigatória):** host dedicado `admin.<domínio>` com login próprio. **Nunca** `?admin=true`, `?role=` ou token na URL (qualquer parâmetro que conceda privilégio é vulnerabilidade crítica).
- Identidade: tabela `platform_user` separada, com `iss`/`aud` de JWT distintos e MFA obrigatório (WebAuthn ideal; TOTP no mínimo).
  - Sessão curta: ociosa 15 min, absoluta 8 h.
  - Cookies `__Host-`, HttpOnly, SameSite=Strict, e CSRF.
  - CSP estrita e `noindex`. Sem "confiar neste aparelho". Sem links por e-mail.
  - Rota fora de papel responde 404. A API pública não contém rotas `/backoffice`.
- Papéis: PLATFORM_OWNER e PLATFORM_SUPPORT no MVP. PLATFORM_FINANCE fica fora do MVP.
- Funções:
  - **Preços:** `plan_price` append-only e versionado (`valid_from` futuro). Grandfathering é o padrão (a assinatura guarda `price_version_id`), com congelamento máximo de 12 meses após o reajuste. Depois disso, migração com aviso de 30 dias ou mais [V jurídico].
  - **Empresas:** mudar plano, estender trial (até 14 d) e carência (até 7 d), suspender, reativar, cortesia.
  - **Operação:** pagamentos, webhooks (com replay), inadimplência, auditoria.
  - **Relatórios:** MRR, churn, conversão trial→pago e métodos de pagamento.
  - Flags (`billing.surface`) e fila de NFS-e (manual no início).
- Cada escrita exige step-up (MFA com no máximo 5 min), motivo e `audit_log` com antes/depois.
- 4-eyes na mudança de preço: obrigatório se a equipe tiver 2 ou mais pessoas. **No lançamento a equipe é de 1 pessoa**, então vale: vigência de 24 h ou mais, teto de variação (±30%) e e-mail de diff. O 4-eyes fica pronto para ligar quando entrar a 2ª pessoa.
- Host `admin.` aberto na internet, sem allowlist de IP. Compensar com MFA forte (WebAuthn preferido), rate limit, bloqueio progressivo e alerta por e-mail a cada login.
- O backoffice não acessa clientes finais, vendas nem comissões (e-mails e CNPJ mascarados; revelar exige motivo e auditoria). Sem impersonação.
- **Decidido:** backoffice server-rendered (Spring MVC + Thymeleaf) dentro do `tonis-crm-api`, servido só no host `admin.`. Nenhum código de backoffice no app Flutter.

## 6. Segurança (bloqueantes: congelar antes de codar o módulo)
1. **Multi-tenant:** `organization_id` vem só do token. RLS do Postgres **desde o MVP** nas tabelas sensíveis (`SET LOCAL app.org_id`, role sem BYPASSRLS). FK composta `(org_id, id)` e lint de migração. Respostas 404 para recursos de outro tenant.
2. **Papéis:** criar `ORG_OWNER` (contratante, 1 por empresa), que remove admins, altera pagamento, cancela e exclui a empresa. Definir o escopo do MANAGER (equipe, hierarquia).
3. **Tokens:**
   - JWT assimétrico (EdDSA/ES256) com `kid`. Claims `sub`, `org`, `sid`. Conferir o papel no banco em ações sensíveis.
   - Refresh opaco e rotativo com famílias e detecção de reuso.
   - Argon2id com ~250 a 500 ms de calibração e semáforo de concorrência.
   - Segredo TOTP cifrado com KMS (AES-GCM). Anti-reuso do último time-step. 10 códigos de recuperação com hash.
   - Web: access token só em memória; refresh em cookie `__Host-`.
4. **Recuperação de admin único:** delay de 72 h, notificação a todos os contatos, prova fora de banda. CNPJ público não é prova.
5. **Webhook e billing:** produto do Mercado Pago definido; inbox idempotente; ledger por fatura; preço imutável; política de chargeback.
6. **Offline:** janela de 72 h (decidido), wipe no próximo sync, tombstone de visibilidade. O servidor ignora `org_id`, `seller_id` e comissão enviados pelo cliente.
7. **Auditoria:** `audit_log` sem PII (IDs pseudonimizados), com âncora diária do hash fora do banco.
8. **IA:** política por organização; mascarar CPF/CNPJ/e-mail/telefone; saída em JSON com schema estrito; prompt injection tratado como risco (sem links ou imagens automáticos).
9. **LGPD:**
   - Empresa = controladora; Toni's = operador (dados de clientes finais) e controlador (cadastro e cobrança).
   - DPA, política de retenção com ledger de exclusão em backups, runbook de incidente, encarregado, política de privacidade e termos, exclusão de conta no app.
10. **Segredos:** nunca em `dart-define`. Usar Secrets Manager/SSM, OIDC no CI e actions pinadas por SHA.
11. **Conta demo das lojas:** sem bypass de MFA (org `is_demo` com dados sintéticos).
12. **Gates de CI:**
    - Matriz cross-tenant e role × rota.
    - Lint de schema (`org_id` e RLS).
    - Rate limit.
    - Webhook forjado e replay.
    - Divergência de valor.
    - Contrato `aud`/`iss` entre API e backoffice.
    - Concorrência (último admin, vagas).
    - SAST, secrets e dependências.
    - Pentest externo antes do lançamento.

## 7. UX
Direção **decidida: "Concreto"** (42/50). Alternativa descartada: "Caderneta" (40/50). Opções avaliadas (5 dashboards): 1 Caderneta, 2 Paquímetro, 3 Atlas, 4 Concreto, 5 Rotativa.
- Concreto: preto e osso, blocos com contorno de 2 dp, números tabulares, amarelo-canário só como marcador, status por forma e texto (não só cor).
- Estados da assinatura: ○ TRIAL, ● ATIVA, ▲ A VENCER, ◆ CARÊNCIA, ■ SUSPENSA, ✕ CANCELADA.
- Banner de offline claro. Acessibilidade e contraste desde o início. Self-host de fontes e CanvasKit no web.
- Protótipos HTML dos 5 dashboards **não foram gerados** (opcional).

## 8. Plano de implementação
Tamanhos: P ≤ 3 dias; M ≈ 1 a 2 semanas; G ≥ 2 semanas.

| It. | Entrega | Tam. |
|---|---|---|
| 0 | Fundações: contrato OpenAPI primeiro, módulos e ArchUnit, Flyway, `audit_log`, idempotência, step-up, outbox de e-mails, flags. Flutter: tema Concreto, design system, CI | M |
| 1 | Catálogo, assinatura, estados, jobs, vagas e multi-admin. Preços como seed de dados | G |
| 2 | Backoffice mínimo (Spring MVC + Thymeleaf): login+MFA, versão de preço, auditoria, flag `billing.surface`. Antes de qualquer cobrança real | M |
| 3 | Pix: spike Payments × Orders, webhook, polling, recibo PDF, reconciliação | G |
| 4 | Configurações da empresa e comissão (`org_settings_version`, snapshot no fechamento, testes T1 a T10). Independente | M |
| 5 | E-mails e lembretes (D-7, D-3, D-1, carência, suspensão). **Concluída** | M |
| 6 | Cartão recorrente (preapproval hospedado) e débito, se suportado | G |
| 7 | Troca de plano e ciclo, cancelar, reativar, faturamento, pro-rata. **Concluída** | M |
| 8 | Backoffice operações: empresas, trial/carência, cortesia, webhooks, inadimplência. **Concluída** | M |
| 9 | Relatórios, exports, fila NFS-e, 4-eyes (**pós-lançamento**) | M |
| 10 | Hardening, pentest, runbooks, alertas, E2E no sandbox | M |

Núcleo do CRM (detalhado em 05/12/2026):

| It. | Entrega | Tam. |
|---|---|---|
| L | Login: e-mail + senha + TOTP obrigatório, JWT ES256 com `kid`, refresh opaco rotativo com detecção de reuso, cadastro da empresa, primeiro acesso por convite, step-up no app. **Concluída** | M |
| C1 | Clientes: PF/PJ (CPF/CNPJ validados), contatos, endereço, carteira por vendedor (vendedor vê só a sua), busca, tags, importação CSV, FK de `commission_entry.customer_id`, LGPD (exportar e anonimizar). **Concluída** | M |
| C2 | Funil: etapas configuráveis por empresa, oportunidades (valor estimado, previsão), kanban, atividades e histórico, motivo de perda. **Concluída** | M |
| C3 | Vendas: catálogo simples de produtos, pedido com itens, desconto, frete e impostos **calculados no servidor**, fechamento (`POST /v1/sales/{id}/close`, step-up acima de limite) ligado ao `CommissionRecorder`, cancelamento com estorno da comissão pendente. **Concluída** | G |
| C4 | Pauta: agenda do vendedor (visitas, ligações, tarefas), recorrência, lembretes por push/e-mail, check-in opcional. **Concluída** (lembrete só por e-mail; push no lançamento) | M |
| C5 | WhatsApp por link `wa.me` com modelos de mensagem e registro do contato na timeline (sem API oficial no MVP). **Concluída** | P |
| C6 | Sync/offline no mobile: Drift, leitura local da carteira e da pauta, fila de escritas idempotente (Idempotency-Key), cursor de mudanças por organização, conflito "servidor vence" com aviso. **Concluída** (offline só carteira e pauta; check-in exige rede) | G |
| C7 | Dashboards e metas: painel do mês (vendas, funil, comissão), metas por vendedor (liga `goals_enabled`), ranking; agregações no servidor. **Concluída** (meta só por valor vendido, mensal) | M |
| C8 | IA: resumo do cliente e sugestão de próxima ação, opt-in por empresa, sem PII além do necessário, limite de custo por plano, log sem conteúdo. **Concluída** (BYOK só Anthropic; IA no aparelho na fase 2) | M |
| C9 | Lançamento: builds de loja (Android/iOS sem UI de pagamento), onboarding, termos/privacidade, exclusão de conta pelo app. **Concluída** (termos em minuta; job de apagar dados vai para a 10) | M |

Ordem: 0 → 1 → (2 ∥ 3 ∥ 4) → L → C1 → C3 → C2 → (C4 ∥ C5) → C6 → C7 → 5 → 7 → 8 → 6 → C8 → C9 → 10 (a 7 veio antes da 6 em 06/12/2026; a 6 espera credenciais do sandbox). A 9 fica para depois do lançamento.

Percentual: pesos P = 2, M = 8, G = 15 dias. MVP = 0 a 8, 10, L e C1 a C9 = 189 dias. Concluídas: 0, 1, 2, 3, 4, 5, 7, 8, L, C1, C3, C2, C4, C5, C6, C7, C8 e C9 = 166 dias, mais a parte local da 10 (≈ 5 de 8) = 171 dias, **≈ 90%** (07/12/2026). Faltam ≈ 18 dias: a 6 (cartão recorrente, 15, depende do sandbox do Mercado Pago) e o resto da 10 (≈ 3: pentest externo, E2E no sandbox, Sentry/GlitchTip e monitor externo, que dependem de contas e serviços de fora).
Cortar do MVP:
- Cupom percentual (fica só a cortesia).
- PLATFORM_FINANCE.
- Role de banco separada para o backoffice.
- "Anual agora com crédito".
- Magic link.
- NFS-e automática.
- Web offline.

Definition of Done:
- Critérios de aceite cobertos por teste.
- Nenhum valor monetário vindo do cliente.
- Escritas sensíveis com step-up validado no servidor e auditoria.
- OpenAPI e cliente Flutter atualizados.
- Sem PII ou segredos em logs.
- `dart format .`, `flutter analyze`, `flutter test` e o build do backend verdes.

## 9. Pendências
**Decisões do usuário (resolvidas em 04/12/2026):**
1. Dashboard: **Concreto**.
2. Trial vencido: **carência de 3 d** (GRACE com acesso total e aviso forte), depois SUSPENDED.
3. Reajuste: **grandfathering padrão, congelamento máximo de 12 meses**; depois migra com aviso de 30 d ou mais.
4. Backoffice: **1 pessoa** no lançamento (sem 4-eyes; vigência ≥ 24 h, teto ±30%, e-mail de diff). Host `admin.` **aberto, sem allowlist de IP**, com MFA forte.
5. Android: **`checkoutLink`**. Fora da Google Play (APK direto). Liberar assim que validado no sandbox.
6. Janela offline: **72 h**.
7. Backoffice: **server-rendered** (Spring MVC + Thymeleaf).
8. Autoaprovação de comissão com 2 ou mais admins: **exige 2ª aprovação** de outro admin.

**A validar [V]:**
- Efeito do `PUT /preapproval` (valor e frequência) e se exige reautorização.
- Frequência anual no preapproval.
- Montagem do manifesto HMAC do webhook.
- Débito via API.
- Pix Automático.
- Política Apple 3.1.1 (Google Play fora do escopo: Android é APK direto).
- Distribuição do APK: canal de atualização, assinatura e instruções de instalação.
- Prazo de comunicação à ANPD (3 dias úteis?).
- Regras do CDC (arrependimento de 7 dias).
- Impostos (contador) e NFS-e por município.
- Versões: flutter_local_notifications e Drift no Flutter 3.35. Resolvidas em 04/12/2026: Spring Boot 4.2.0, Riverpod 3.1 + riverpod_generator 4.0, freezed 3.2, go_router 17. Em 06/12/2026 o Flutter local foi para **3.38.10 (Dart 3.10.9)**, o último que roda no macOS 13 desta máquina (3.50 exige macOS 14). Com ele: drift 2.35 só runtime (sem drift_dev: o gerador novo exige meta 1.18) e sqlite3 3.5.x (o 3.6 exige meta 1.19). Ao subir a máquina para macOS 14, atualizar Flutter, drift_dev e sqlite3.

## 10. Como continuar
Prompt sugerido para o Claude:
> Leia o CLAUDE.md. As pendências 1 a 8 já estão resolvidas. Inicie a **iteração 0**. Primeiro o contrato OpenAPI e o esqueleto do `tonis-crm-api` (Java 17, Spring Boot, Flyway, CI). Em paralelo, o projeto Flutter com o tema e o design system. Siga as convenções da seção 2. Antes de concluir, rode format, analyze e test. Respeite os bloqueantes da seção 6.

Papéis dos agentes do Copilot (em `.github/agents/`) a replicar como subagentes ou prompts no Claude: tech-lead, product-owner, arquiteto, ux-designer, dev-flutter, dev-java, qa, code-reviewer, seguranca. `dev-java` criado e `dev-flutter` atualizado em 04/12/2026.

## 11. Estado da iteração 0 (04/12/2026)
**Backend `../tonis-crm-api`:** pronto e verde (`./mvnw verify`: 67 testes).
- Contrato `api/openapi.yaml` (convenções, Problem, Money, `GET /v1/meta/client-config`) e teste que exige implementação de cada operação.
- Módulos com `api`/`internal` e ArchUnit (backoffice × CRM, platformauth × identity, shared isolado, `Clock` obrigatório, dinheiro sem `double`).
- Flyway V1: papel `tonis_app` sem BYPASSRLS, `app_current_org()`, `audit_log` com RLS e cadeia de hash, `idempotency_record`, `email_outbox`, `feature_flag` (Android começa `infoOnly` até validar o sandbox), `shedlock`.
- `TenantAwareTransactionManager` (`set_config('app.org_id')` por transação), JWT ES256 com `kid`/`iss`/`aud`/claims, `@RequiresStepUp` (claim `mfa_at`), `IdempotencyService`, `AuditLog` com bloqueio de PII, outbox com ShedLock e backoff, problem+json.
- Gates de CI já ativos: lint de RLS, isolamento entre tenants, papel da app sem BYPASSRLS, contrato, `aud`/`iss`.
- CI em `.github/workflows/ci.yml` (actions pinadas por SHA). Local com Colima: exportar `DOCKER_HOST` e `TESTCONTAINERS_DOCKER_SOCKET_OVERRIDE` (ver README do backend).

**App (este diretório):** pronto e verde (format, analyze e 30 testes).
- Tema Concreto (claro/escuro), tokens, IBM Plex local, componentes (`ConcreteBlock`, `MetricTile`, `MoneyText`, `StatusBadge` com formas vetoriais, `OfflineBanner`), galeria em `/`.
- `Money` com HALF_UP igual ao backend, `ClientConfig` (freezed) espelhando o contrato, `kBillingUiCompiled` (exclusão da UI de pagamento no iOS em tempo de compilação), router via `@riverpod`.
- Teste de contraste WCAG AA da paleta. Build web sem CDN (`--no-web-resources-cdn`).
- CI em `.github/workflows/flutter.yml`.

**Pasta renomeada para `TonisCRM` (04/12/2026):** o apóstrofo em `Toni'sCRM` quebrava o `flutter test` (bug do Flutter com o caminho). Evitar apóstrofo e espaços em caminhos de projeto.

**Cliente HTTP (04/12/2026):** `ApiClient` escrito à mão sobre `package:http` (problem+json → `ApiProblem`, rede → `NetworkFailure`, 401 sem corpo → `unauthenticated`), URL por `TONIS_API_BASE_URL` (release exige HTTPS), `ClientConfigRepository`, providers e `UpdateGateScope` (tela de atualização obrigatória; link de APK só HTTPS e só Android; offline não bloqueia). Teste ponta a ponta em `test/live` (`TONIS_LIVE_API`). Backend ganhou CORS por lista explícita (`TONIS_WEB_ALLOWED_ORIGINS`, sem curinga). App: 51 testes; backend: 71.

**Reconsulta ao voltar ao app (04/12/2026):** `ClientConfigRefresher` reconsulta o `client-config` na volta do segundo plano se o último sucesso tiver 5 min ou mais, ou se a última tentativa falhou; o valor anterior segue valendo durante a consulta. App: 58 testes.

**Repositórios git:** criados na branch `main` nas duas pastas, sem remoto.

**Gates de segurança (04/12/2026):** nos dois repositórios, no CI e em `scripts/security-check.sh`.
- Backend: SpotBugs + FindSecBugs no `verify` (exceções justificadas em `config/spotbugs/exclude.xml`), SBOM CycloneDX + OSV-Scanner (169 pacotes), gitleaks com regras do Mercado Pago, zizmor.
- App: OSV-Scanner no `pubspec.lock`, gitleaks, zizmor; análise estrita do Dart como SAST.
- Dependabot com 7 dias de espera. Imagens dos gates pinadas por digest (atualização manual).
- Cada gate foi testado contra uma falha plantada (segredo, SQL injection, log4j 2.14.1).
- Pendente da seção 6.12: rate limit, webhook forjado/replay e divergência de valor (entram com as iterações de login e Pix); pentest externo antes do lançamento.

**Iteração 1, backend (04/12/2026):** verde (`./mvnw verify`: 110 testes + todos os gates).
- Flyway V2:
  - `plan`/`plan_price`: preços do seed na V2, append-only por trigger, anual = 10× o mensal (valores ilustrativos, a validar).
  - `organization`, `member` (um ORG_OWNER ativo por empresa; e-mail ativo único), `invite`.
  - `subscription` (+ `subscription_event` idempotente), `org_entitlement`.
  - Tudo com RLS forçado.
- Ciclo de vida puro em `SubscriptionLifecycle`:
  - Trial: 14 dias, 5 vagas, 3 dias de carência e então SUSPENDED.
  - Plano pago: 5 dias de carência, 30 dias suspenso, 60 dias de retenção e então PURGED.
- Job a cada 15 min com ShedLock. Ele alcança atrasos aplicando as transições em ordem, com o horário da fronteira, e audita cada uma.
- Endpoints novos: `GET /v1/catalog/plans` (público), `GET /v1/subscription` (visão admin × neutra), `GET /v1/team`, `POST/DELETE /v1/invites`, `PATCH/DELETE /v1/members/{id}`.
  - Escritas com step-up; convite também com idempotência.
- Regras de equipe testadas pela API:
  - Vagas sob lock (teste de concorrência: 2 convites para 1 vaga, só 1 passa).
  - Só o owner mexe em admins. O owner é protegido.
  - Assinatura sem escrita: só remover.
  - Membro removido perde o acesso mesmo com token válido; outra empresa recebe 404.
- Novo gate no contrato: acesso anônimo de cada rota bate com o `security` do contrato (rota pública esquecida ou aberta por engano quebra o build).
- Limitação conhecida: como sempre existe exatamente um ORG_OWNER, a trava de "último admin" hoje não é alcançável pela API. Ela fica como defesa para a futura transferência de titularidade.
- O aceite de convite existe só no serviço. O endpoint entra com o login (identity).

**Iteração 1, app (04/12/2026):** verde (96 testes, análise e gates).
- Rotas: `/` (início provisório), `/cobranca` (assinatura), `/equipe`, `/design` (galeria).
- `ApiClient` agora:
  - Manda `Authorization: Bearer` lido da sessão a cada requisição.
  - Faz POST/PATCH/DELETE e envia `Idempotency-Key`.
  - Devolve `null` em 204.
- Sessão (`SessionController`) só em memória e vazia até o login. Sem sessão, as telas pedem login.
- `/cobranca`:
  - Admin vê selo de estado, plano, prazos e vagas. Os prazos usam o fuso de São Paulo, não o do aparelho.
  - Os demais veem só a visão neutra ("há pendência, avise o admin" e a data de corte).
  - Os planos com preço ficam dentro de `if (kBillingUiCompiled)` e exigem superfície ≠ infoOnly. Mostram a economia anual e marcam o plano que não cabe nas vagas em uso.
  - Ainda sem botão de pagar (checkout na iteração 3).
- `/equipe`: vagas, membros (marca "você"), convites, convidar, revogar, alterar papel e remover. Tudo com confirmação.
  - `TeamRules` espelha as regras do servidor só para esconder ações; quem decide é o servidor.
  - Mensagens em pt-BR pelo código do problema (`problemMessage`).
  - A chave de idempotência do convite se repete na nova tentativa com os mesmos dados e muda se o e-mail ou o papel mudar.
- Retry automático do Riverpod só para falha de rede (até 3 vezes); 403/409 aparecem na hora.
- `scripts/check-billing-exclusion.sh` (no CI) compila o web com e sem `TONIS_BILLING_UI` e confere que os textos de preço somem sem a flag.
  - Usa a sonda `tool/billing_probe/main.dart`, que preenche a sessão em tempo de execução. Sem login, o dart2js prova que a sessão é sempre nula e remove as telas logadas inteiras, o que faria qualquer check passar sem provar nada.
  - O check também falha se os marcadores não aparecerem nem com a flag.
- Testes ao vivo (`test/live`) cobrem o catálogo do seed e o 401 de assinatura e equipe sem token.
- Pendências para o login:
  - Fluxo de MFA ao receber `step-up-required`. Hoje só aparece a mensagem.
  - Tela de aceite de convite.
  - Guardar o token em armazenamento seguro.
  - Testar as telas manualmente contra a API real. Sem login não há token, e o plano proíbe token por dart-define.

**Iteração 2, backoffice mínimo (05/12/2026):** verde (`./mvnw verify`: 142 testes + todos os gates).
- Spring MVC + Thymeleaf em `/bo`, com `SecurityFilterChain` própria (sessão). Desligado por padrão (`TONIS_BACKOFFICE_ENABLED`).
  - `/bo` só existe no host dedicado; o host admin só serve `/bo`. Rota fora do papel → 404; CSRF inválido → 403.
- MFA escolhido: passkey (WebAuthn, Yubico `webauthn-server-core`, UV obrigatório) + TOTP de reserva + 10 códigos de recuperação (HMAC).
  - Senha em Argon2id (BouncyCastle), com hash falso para tempo constante. Segredo TOTP em AES-256-GCM (AAD = id do usuário).
  - TOTP com ±1 passo e anti-reuso.
  - Bloqueio progressivo no banco (5 erros → 15 min, dobrando até 24 h) e limite por IP. Alerta por e-mail a cada login.
- Sessão de 15 min ociosa e 8 h absoluta. Cookie `__Host-tonis-bo`. CSP estrita sem JS inline, `noindex`.
- Toda escrita: step-up ≤ 5 min, motivo e auditoria.
- Preços (V3):
  - Nova versão em `plan_price` (a app ganhou só INSERT), com início ≥ 24 h e variação ≤ ±30%. E-mail de diff aos donos.
  - Revogação de versão futura em `plan_price_revocation` (append-only). `currentPrice` ignora revogadas.
  - Concorrência por advisory lock, pois `FOR UPDATE` exigiria UPDATE.
- Flags: `billing.surface` Android/web e versão mínima/atual/URL do APK. Sem chave de iOS.
- Auditoria da plataforma lida pela função `platform_audit_entries` (RLS esconde linhas sem org).
- Primeiro dono: `--tonis.backoffice.bootstrap-owner-email=...`, com senha digitada no console. Recusa se já existir usuário.
- Limitações conhecidas:
  - O caminho de sucesso do bootstrap não tem teste automatizado (só a recusa).
  - Limite por IP e sessões ficam em memória (uma instância). Para várias instâncias: Spring Session JDBC e limite no banco/Redis.
  - E-mail ainda no provedor `log`.
  - Equipe de 1 pessoa: sem 4-olhos (iteração 9). Congelamento de 12 meses do grandfathering só na iteração 7.
  - Ainda não testado num navegador real (os testes usam um autenticador WebAuthn simulado).

**Iteração 3, cobrança Pix (05/12/2026):** backend verde (`./mvnw verify`: 167 testes + gates); app verde (108 testes, análise, gates, check de exclusão).
- Spike: **Orders API** do Mercado Pago (`/v1/orders`), não Payments. Assinatura do webhook conferida no código do SDK Java oficial (`WebhookSignatureValidator`).
- Fluxo:
  - Cotação no servidor (15 min, grandfathering da versão de preço).
  - Pix idempotente pela cotação, em três passos (fatura → pedido fora da transação → QR); se o gateway cair, retoma a mesma fatura.
  - Webhook assinado → inbox → job que reconsulta o pedido.
  - Divergência vira `DIVERGENT` + alerta e não ativa.
  - Polling (servidor consulta o gateway no máximo a cada 15 s).
  - Reconciliação horária (abertas) e diária (estorno/chargeback).
  - Recibo PDF (PDFBox).
- Regras de cobrança:
  - Só admins.
  - Uma cobrança aberta por empresa.
  - Com período em andamento: só renovar o mesmo plano/ciclo, a partir de D-7, emendando no fim do período.
  - Plano precisa caber nas vagas em uso.
  - Cancelada não aceita pagamento (reativação na iteração 7).
- App:
  - Portal web: "Pagar com Pix" (confirma o valor cotado), tela `/cobranca/pix/:id` com QR, copia e cola e polling (3 s e depois 10 s), faturas e download do recibo (Blob, sem token na URL).
  - Android (`checkoutLink`): "Pagar no navegador", que abre `TONIS_WEB_PORTAL_URL/cobranca`.
  - Tudo dentro de `kBillingUiCompiled` (o check prova 0 marcadores sem a flag).
- Gitleaks: exceção pelo valor exato da chave de teste do backoffice. Ela foi commitada na iteração 2 e só aparecia no scan do histórico git.
- Limitações conhecidas:
  - **Não validado no sandbox real** do Mercado Pago (sem credenciais aqui); os testes usam um Mercado Pago falso. Pendências [V]:
    - campos exatos da resposta Orders (`qr_code_base64` vem vazio no exemplo de sandbox da doc);
    - unidade do `ts` do `x-signature` (por isso não há janela de tempo; o replay é inofensivo);
    - se `payer.email` precisa de CPF.
  - Estorno/chargeback só alertam; política de corte de acesso manual.
  - Sem cancelar um Pix aberto (vence em 30 min).
  - Pagamento em assinatura cancelada vira `DIVERGENT` para estorno manual.
  - Vagas podem passar do limite se aumentarem entre a cotação e a confirmação do pagamento (o plano passa a valer mesmo assim).
  - Recibo só no web; e-mail de "pagamento confirmado" usa o provedor `log`.
  - O portal web ainda não tem login, então o fluxo completo depende da iteração de login.

**Iteração 4, configurações e comissão (05/12/2026):** backend verde (`./mvnw verify`: 196 testes + gates); app verde (131 testes, análise, gates, check de exclusão).
- Configurações versionadas (`org_settings_version`, append-only):
  - Campos: segmento, base da comissão (`GROSS` ou `NET_OF_DISCOUNT`), taxa padrão em pontos-base e metas.
  - Todos leem; só admin altera, com step-up. Empresa nova nasce na versão 1.
- Regras por vendedor ou cliente:
  - Trocar encerra a regra atual e cria outra.
  - Precedência: cliente > vendedor > padrão.
- Fechamento:
  - Porta `CommissionRecorder.recordClosedSale`, idempotente por venda. **Ainda não há módulo de vendas nem endpoint público de fechamento.**
  - Snapshot imutável (trigger): valores, versão da configuração, base, regra e taxa.
  - Frete e impostos fora da base; HALF_UP em centavos.
- Aprovação:
  - Vendedor não aprova; gerente ou admin aprova, com step-up.
  - Autoaprovação recebe a flag `SELF_APPROVAL`. Com 2 ou mais admins, fica aguardando outro admin (decisão 8).
  - Recusa exige motivo de 5 a 500 caracteres (fora da auditoria).
- T1 a T10 não estavam definidos no plano; foram definidos assim:
  - T1: padrão.
  - T2: vendedor.
  - T3: cliente.
  - T4: GROSS.
  - T5: NET_OF_DISCOUNT.
  - T6: frete e impostos fora.
  - T7: HALF_UP.
  - T8: snapshot imune a mudanças posteriores.
  - T9: autoaprovação com 1 admin.
  - T10: 2ª aprovação com 2 ou mais admins.
- App:
  - `/configuracoes`: formulário (admin) e regras por vendedor.
  - `/comissoes`: filtro por estado, aprovar e recusar.
  - As ações escondidas espelham a regra do servidor. O papel é deduzido pelo 403 da equipe (só admin) e das regras (só gerente e admin).
- Correção de teste: o `EmailOutboxTest` dependia do relógio do contêiner (a VM do Colima estava adiantada); agora usa o horário da JVM.
- Limitações conhecidas:
  - `customer_id` sem FK (o módulo de clientes vem depois). Regras de cliente só são criadas pela API; o app lista e remove.
  - Sem hierarquia de gerentes: qualquer gerente aprova a de qualquer vendedor.
  - ~~Sem tela de step-up/MFA no app~~ (resolvido no login: `withStepUp`).
  - Gerentes e vendedores veem "Vendedor" em vez do nome (a equipe só responde a admins). O papel agora vem de `GET /v1/me`.
  - ~~Metas: só o interruptor `goals_enabled`; as metas em si ainda não existem~~ (resolvido na C7).

**Iteração L, login (05/12/2026):** backend verde (`./mvnw verify`: 208 testes + gates, commit b884c59); app verde (152 testes, análise, gates, check de exclusão, commit bd2ab0a).
- Backend (módulo `identity`, sem `organization_id` nem RLS; só conhece `organization.api.MemberIdentity`):
  - `POST /v1/auth/signup` e `/password-setup` sempre 202 (sem enumeração); código de 6 dígitos por e-mail (HMAC, 15 min, 3 por hora).
  - `/verify-email`: cria a empresa (cadastro) ou aceita o convite mais recente (primeiro acesso), ou troca a senha e revoga as sessões.
  - `/login` → desafio; `/mfa` cadastra ou confere o TOTP (AES-GCM, anti-reuso do passo) e devolve 10 códigos de recuperação no cadastro.
  - Argon2id com semáforo (503 `server-busy` se lotar). Bloqueio após 5 falhas: 15 min dobrando até 24 h. Rate limit por IP e por sessão.
  - JWT ES256 com `kid` (10 min; `sub` = membro, `org`, `sid`, `mfa_at`). Refresh opaco rotativo por família; reuso revoga a sessão e audita `auth.refresh.reuse`.
  - Web: refresh no cookie `__Host-tonis-rt` (HttpOnly, Secure, SameSite=Strict), lido só com `X-Tonis-Client: web`. Mobile: no corpo.
  - `GET /v1/me`; e-mails pelo outbox (SMTP; Mailpit no `compose.yaml`).
- App:
  - `/login`, `/cadastro`, `/primeiro-acesso`, `/entrando`; rota protegida sem sessão vai a `/login?next=` (só caminho relativo de seção conhecida).
  - Refresh no Keychain/Keystore (`flutter_secure_storage`); no web, só o cookie (token de acesso em memória).
  - `ApiClient` renova num 401 e repete uma vez; refreshes simultâneos compartilham a troca.
  - `withStepUp` nas escritas sensíveis (configurações, regras, aprovação, equipe).
- Limitações conhecidas:
  - O access token vale até 10 min depois de revogar a sessão.
  - Rate limit em memória (por instância). Atrás de proxy, configurar forward-headers para o IP real.
  - Recuperação do único admin sem MFA (72 h) não feita: hoje só pelos códigos de recuperação.
  - Com vários convites pendentes para o mesmo e-mail, aceita o mais recente.
  - E-mails em texto puro. macOS/iOS precisam do entitlement de Keychain na build de loja (C9).

**Iteração C1, clientes (05/12/2026):** backend verde (`./mvnw verify`: 237 testes + gates, commit 208ca76); app verde (169 testes, análise, gates, check de exclusão, commit 0e30c4c).
- Backend (módulo `customer`, RLS em `customer` e `customer_contact`, sem DELETE para a app):
  - PF/PJ, CPF/CNPJ pelo dígito verificador (inclusive o CNPJ alfanumérico), único por empresa. Telefone em dígitos com o código do país.
  - Carteira: vendedor vê, cria e edita só os seus (os outros respondem 404). Gerente e admin veem todos, trocam o responsável e transferem carteiras (step-up).
  - Edição com versão otimista (409 `version-conflict`); contatos substituídos em bloco; arquivar e desarquivar.
  - Busca sem acento (`search_key`), etiquetas (`text[]` com GIN), paginação `limit`/`offset`.
  - Importação CSV (`;` ou `,`, cabeçalho em português, até 2.000 linhas): tudo ou nada, `dryRun`, erros só com linha e código.
  - LGPD: exportar e anonimizar, só admin com step-up, flag `LGPD` na auditoria; anonimizar é definitivo (trigger) e mantém o registro.
  - Auditoria só com nomes de campos. `commission_entry.customer_id` com FK; regra de comissão por cliente exige cliente existente (`customer.api.CustomerDirectory`).
- App: `/clientes` (lista, busca, etiquetas, arquivados, transferir), `/clientes/novo`, `/clientes/:id`, `/clientes/:id/editar`, `/clientes/importar` (file_picker; UTF-8 ou Latin-1).
- Limitações conhecidas:
  - Busca com `LIKE` (sem `pg_trgm`); o termo vai na URL (não logar query string sem mascarar `q`).
  - Trocar responsável e transferir só aparecem para admin no app (o gerente pode pela API, mas não lê a equipe). Não dá para escolher, no app, um membro já removido como origem da transferência.
  - Planilha em Windows-1252 com aspas tipográficas ou € é lida como Latin-1 e pode falhar na validação.
  - Sem endereço por CEP (consulta automática) e sem duplicidade por nome/telefone; sem offline (C6).
  - Regras de comissão por cliente ainda só pela API (falta a tela).

**Iteração C3, vendas (05/12/2026):** backend verde (`./mvnw verify`: 251 testes + gates, commit 0b413f1); app verde (181 testes, análise, gates, check de exclusão, commit 9043317).
- Backend (módulo `sales`, V8 com RLS em `product`, `sale`, `sale_item`, `sale_counter`, sem DELETE para a app):
  - Catálogo: todos consultam; só admin cadastra, edita, arquiva. SKU único por empresa, unidade, preço em centavos, imposto em bps. Troca de preço auditada (antes/depois).
  - Venda: o cliente manda ids, quantidade (até 3 casas), desconto em bps e frete; preço, impostos e totais calculados no servidor (`SaleCalculator`, HALF_UP). Número sequencial por empresa.
  - Vendedor vende só para a própria carteira, em nome próprio, com desconto até `tonis.sales.seller-max-discount-bps` (10%); vê só as próprias vendas.
  - Fechar grava a comissão (`CommissionRecorder`) na mesma transação e congela a venda (trigger). Acima de `tonis.sales.step-up-threshold-cents` (R$ 50.000) exige MFA recente (`shared.stepup.RecentMfaGuard`). Fechar de novo é idempotente.
  - Cancelar exige motivo; venda fechada só gerente/admin com step-up, e a comissão pendente vira `CANCELED` (estornada). Comissão aprovada bloqueia (409 `commission-already-approved`). Motivo e observações fora da auditoria.
- App: `/vendas` (filtro por situação), `/vendas/nova`, `/vendas/:id` (fechar com `withStepUp`, cancelar com motivo), `/vendas/:id/editar`, `/produtos` (edição só admin). Comissão ganha o filtro "Estornadas".
- Limitações conhecidas:
  - `commission_entry.sale_id` ainda sem FK (lançamentos antigos de teste).
  - O preço é copiado quando o rascunho é salvo; fechar usa o que está salvo (salvar de novo pega o preço atual).
  - Comissão aprovada impede cancelar a venda: precisa de ajuste manual (fluxo de estorno de aprovada fica para depois).
  - Limite de desconto e valor do step-up são configuração do servidor, não por empresa.
  - O frete é digitado pelo vendedor (valor negociado). Sem devolução parcial: cancelar é total.
  - O app não escolhe o vendedor (o servidor usa o responsável pelo cliente) e só mostra os totais depois de salvar o rascunho.

**Iteração C2, funil (05/12/2026):** backend verde (`./mvnw verify`: 259 testes + gates, commit 17c7d40); app verde (191 testes, análise, gates, check de exclusão, commit ed70f55).
- Backend (módulo `pipeline`, V9 com RLS em `pipeline_stage`, `opportunity`, `opportunity_activity`, sem DELETE para a app):
  - Etapas só "em aberto" (ganho/perda são situação). Padrão na criação da empresa (`OrganizationCreated`) ou no primeiro acesso; admin troca a lista inteira (até 12); etapa com oportunidade aberta não sai (409 `stage-in-use`); removida fica arquivada.
  - Oportunidade: cliente, responsável, etapa, título, valor estimado (previsão, não cobrado nem comissão), data prevista. Vendedor só na própria carteira e sempre responsável; gerente/admin veem todas e trocam o responsável. Edição com versão; mover sem versão.
  - Ganhar, perder (motivo fixo + nota; "outro" exige nota), reabrir. Quadro `GET /v1/pipeline/board` com contagem e soma por etapa (até 500).
  - Histórico só cresce (trigger); atividades manuais (ligação, visita, e-mail, reunião, anotação). LGPD: `CustomerAnonymized` (novo evento em `customer.api`) apaga título, nota de perda e textos na mesma transação; o histórico fica.
  - `MemberDirectory.displayNames` para mostrar quem fez cada ação. Auditoria só com ids, etapas, motivo e nomes de campos.
- App: `/funil` (quadro com arrastar e menu "Mover para", ganhas, perdidas), `/funil/nova`, `/funil/:id` (etapa, ganhou, perdeu, reabrir, atividade, histórico), `/funil/:id/editar`, `/funil/etapas` (admin). Seletor com busca compartilhado (`SearchPickerDialog`, `pickCustomer`).
- Limitações conhecidas:
  - Ganhar não cria nem vincula a venda (segue em `/vendas`).
  - Quadro sem paginação por coluna (até 500 abertas) e sem ordem manual dentro da coluna (vai pela data prevista).
  - No app, trocar o responsável ainda não tem tela (só pela API, gerente/admin); vendedor não filtra por outro responsável no quadro.
  - A exportação LGPD do cliente não inclui as oportunidades; observações de venda fechada não são apagadas na anonimização.
  - Sem lembrete de atividade futura (fica para a pauta, C4).

**Iteração C4, pauta (06/12/2026):** backend verde (`./mvnw verify`: 269 testes + gates, commit 82ed3bf); app verde (198 testes, análise, gates, check de exclusão, commit 32d157d).
- Backend (módulo `agenda`, V10 com RLS em `agenda_series` e `agenda_item`, sem DELETE para a app):
  - Compromissos (visita, ligação, reunião, tarefa) com cliente e/ou oportunidade opcionais; vendedor só para si e na própria carteira; gerente/admin veem todos e agendam para outros. Ligado a oportunidade, herda o cliente dela.
  - Período até 62 dias e atrasados (90 dias). Recorrência diária/semanal/mensal (2 a 52 vezes) materializada de uma vez no fuso `tonis.agenda.zone`; editar mexe só no item; cancelar "este" ou "este e os próximos".
  - Concluir (resultado opcional) e desfazer; concluído com oportunidade entra no histórico dela pela porta `pipeline.api.OpportunityDirectory`.
  - Lembrete por e-mail (job por minuto com ShedLock, função SECURITY DEFINER só com ids, outbox no contexto de cada empresa); o texto leva só tipo, data e hora e aponta para `/pauta`, sem token.
  - Check-in opcional: só visita, só o responsável, uma vez, dentro de 12 h do horário; posição com 5 casas, fora da auditoria, imutável (trigger). LGPD: `CustomerAnonymized` apaga título, observações e resultado.
- App: `/pauta` (dia com anterior/próximo/Hoje, atrasados de dias anteriores no topo), `/pauta/nova` (tipo, título, data/hora, duração, lembrete, cliente, repetição, observações; recebe dia ou `AgendaPrefill` via `extra`), `/pauta/:id` (concluir com resultado, desfazer, cancelar este/série, check-in com `geolocator` só no toque), `/pauta/:id/editar`. Botão "Agendar compromisso" na oportunidade. Permissões de localização "quando em uso" (Android/iOS).
- Limitações conhecidas:
  - Sem push (precisa de FCM/APNs; fica para o lançamento): lembrete só por e-mail, e o e-mail não traz título nem cliente.
  - Sem editar "toda a série"; sem convidar outra pessoa; fuso único para todas as empresas.
  - No app: gerente/admin ainda não filtram a pauta por pessoa nem agendam para outro (só pela API); sem visão de semana/mês; check-in não mostra mapa.

**Iteração C5, WhatsApp por link (06/12/2026):** backend verde (`./mvnw verify`: 275 testes + gates, commit ea95a73); app verde (205 testes, análise, gates, check de exclusão, commit e665c8e).
- Backend (módulo `messaging`, V11 com RLS em `message_template` e `contact_log`, sem DELETE para a app):
  - Modelos da empresa: todos leem; gerente/admin criam, alteram (versão) e arquivam (até 50 ativos, nome único entre os ativos). Auditoria só com nomes de campos.
  - Registro de contato (`POST /v1/contact-log`, idempotente): só cliente, oportunidade, modelo, quem e quando. **Texto e telefone não vão para o servidor.** Vendedor só na própria carteira. Com oportunidade, vira anotação "Mensagem por WhatsApp" no histórico dela. `contact_log` só cresce; cliente anonimizado não recebe novos registros.
- App: `/mensagens` (modelos; marcadores `{cliente}`, `{contato}`, `{vendedor}`, `{empresa}` preenchidos no aparelho), botão "WhatsApp" no cliente (escolhe o número se houver mais de um) e na oportunidade; abre `wa.me` no WhatsApp do próprio usuário e pergunta "Você enviou?" (1 toque registra; repetir após erro usa a mesma chave). `/mensagens/sequencia`: um modelo para a carteira ou uma etiqueta (até 200), um cliente por vez, com "Sim, enviei" / "Não, próximo" / "Pular"; sem telefone fica de fora. Seção "Mensagens por WhatsApp" no detalhe do cliente.
- Limitações conhecidas:
  - Sem API oficial nem confirmação de entrega: vale o que o vendedor marca.
  - Sem opt-out do cliente por canal; a exportação LGPD do cliente ainda não inclui os registros de contato.
  - No modo sequência, a mensagem é a do modelo (sem editar por cliente) e `{contato}` vira o nome do cliente; o "Você enviou?" é por toque, sem detectar a volta do WhatsApp.

**Iteração C6, sync/offline no mobile (06/12/2026):** backend verde (`./mvnw verify`: 282 testes + gates, commit 6e90c76); app verde (218 testes, análise, gates, check de exclusão, commit 73077ea).
- Backend (V12): coluna `change_xid xid8` (trigger com `pg_current_xact_id()`) em `customer` e `agenda_item`; `sync_tombstone` (RLS FORCE, sem DELETE) preenchida por trigger quando o responsável muda.
  - `GET /v1/customers/changes` e `GET /v1/agenda/changes`: carga completa paginada por id e depois rodadas de mudanças pelo `xmin` do snapshot da rodada anterior (transação aberta durante a leitura não perde linha; reenvio na sobreposição é inofensivo). Cursor opaco amarrado a pessoa e papel; inválido, de outra pessoa, com mais de 30 dias ou com mais de 5000 remoções pede recarga (`reset`).
  - Vendedor recebe só a própria carteira; arquivado, fora da carteira ou fora da janela da pauta (90 dias para trás e para frente) vira remoção. Organização sempre do token.
  - Edição de cliente e edição/concluir/reabrir/cancelar compromisso aceitam `Idempotency-Key` opcional (a fila do app manda a mesma chave a cada tentativa).
- App:
  - Banco local cifrado (drift + SQLite3MultipleCiphers, ChaCha20): chave aleatória de 32 bytes no Keychain/Keystore (só este aparelho); sem a cifra o banco não abre (falha fechado); ilegível, é apagado e recriado. Amarrado à pessoa: troca de pessoa ou saída apaga cópia, fila e avisos.
  - Sync ao entrar, a cada 2 min, ao voltar para o app e logo após uma escrita na fila: primeiro envia a fila (na ordem, mesma chave), depois puxa os feeds. Recusa definitiva (conflito de versão, regra, acesso): **servidor vence**, a cópia volta ao que está lá e vira aviso; falha temporária repete até 8 vezes e depois desiste com aviso.
  - Sem rede, carteira (lista, busca sem acento, etiquetas, detalhe) e pauta (dia, atrasados, detalhe) saem da cópia local; cadastrar/editar cliente e criar/editar/concluir/reabrir/cancelar compromisso entram na fila e aparecem na hora (itens novos com id provisório `pending:`). Passou de 72 h sem sincronizar: a cópia é apagada (a fila fica) e o app pede conexão.
  - Abrir o app sem rede: entra com a sessão guardada se houver cópia da mesma pessoa dentro das 72 h; ao voltar a rede, renova o token antes de sincronizar. `/v1/me` fica em cache local.
  - Faixa OFFLINE (com quantas alterações aguardam) e faixa de avisos no topo; tela `/sincronizacao` (estado, sincronizar agora, alterações não aplicadas).
  - Offline desligado no web e em `flutter test` (os testes do offline ligam por override).
- Limitações conhecidas:
  - Flutter fixado em 3.38.10 (macOS 13 nesta máquina); drift sem codegen (SQL escrito à mão). Build nativa Android/iOS com SQLite3MultipleCiphers ainda não validada em aparelho (só no `flutter test` da máquina).
  - Só carteira e pauta funcionam offline; funil, vendas, mensagens e ações sensíveis do cliente (responsável, arquivar, LGPD, importar) exigem rede. Check-in e "cancelar este e os próximos" exigem rede.
  - Compromisso recorrente criado offline mostra só a primeira ocorrência até sincronizar; item criado offline não pode ser alterado até sincronizar.
  - Sessão offline não pede MFA (vale a sessão já autenticada, dentro das 72 h).
  - `sync_tombstone` não é podada (job de limpeza fica para depois); avisos guardam o nome digitado, só no banco cifrado do aparelho.

**Iteração C7, painel e metas (06/12/2026):** backend verde (`./mvnw verify`: 286 testes + gates, commit 03f30fe); app verde (224 testes, análise, gates, check de exclusão, commit f19b827).
- Backend (módulo `dashboard`, V13 com `sales_goal` sob RLS FORCE, sem DELETE; índices de vendas fechadas e oportunidades encerradas):
  - `GET /v1/dashboard?month=AAAA-MM`: agregado no servidor, só leitura sobre vendas, funil e comissão. Valor vendido = itens menos desconto das vendas fechadas no mês (sem frete e impostos; cancelada sai), com o mês anterior; oportunidades ganhas/perdidas no mês e abertas hoje por etapa; comissão do mês (pendente, incluindo aguardando 2ª aprovação, e aprovada). Mês no fuso `tonis.dashboard.zone`.
  - Vendedor vê os próprios números (`SELF`); gerente e admin, a equipe (`ORG`). Ranking (membros ativos e quem vendeu no mês) visível a todos, só com quantidade, valor e % da meta: **a comissão dos outros nunca aparece**. Empate divide a posição.
  - Metas mensais por membro (`GET /v1/goals`, `PUT /v1/goals/{month}/{memberId}`): só com `goals_enabled`; gerente e admin definem ou tiram, do mês atual até 12 meses à frente; auditoria `goal.set` só com o nome do campo. Painel da equipe usa a soma das metas.
- App: `/painel` (vendido no mês com comparação, bloco de meta com barra e quanto falta, comissão, funil, ranking; mês anterior/próximo/atual; puxar para atualizar) e `/painel/metas` (lista por pessoa; gerente/admin tocam para definir em R$ ou tirar). Entrada "Painel" no início.
- Limitações conhecidas:
  - Meta só por valor vendido no mês (sem meta por quantidade, por equipe ou por região; sem meta trimestral/anual).
  - O módulo `dashboard` lê direto as tabelas de vendas, funil e comissão (consulta de relatório, só leitura); se esses esquemas mudarem, o painel muda junto.
  - Sem gráfico de evolução nem filtro por pessoa para o gerente; o painel não funciona offline (precisa de rede).
  - O ranking mostra valores de todos a todos os membros (decisão de produto a confirmar com clientes).

**Iteração 5, e-mails e lembretes de cobrança (06/12/2026):** backend verde (`./mvnw verify`: 293 testes + gates, commit fff2867); app verde (227 testes, análise, commit 6b2986b).
- Backend (V14 `subscription_notice`, idempotente por `(subscription_id, kind, period_key)`):
  - `NoticeJob` (15 min, ShedLock; função só com ids): renovação D-7/D-3/D-1 (ou "será encerrada" com cancelamento agendado), fim do trial D-3/D-1, véspera da suspensão. Só o marco mais próximo (job parado no D-2 manda o D-3). Regra em Java (`SubscriptionNotices`) e SQL, no mesmo teste.
  - Transições no `LifecycleService` avisam na mesma transação; job atrasado avisa só do estado final.
  - Para todos os admins ativos (owner e admin). `EmailLayout`: texto + HTML escapado, só links fixos para `/cobranca`, sem valores, nome da empresa, imagens ou token.
- App: `SubscriptionAlert` + banner no início com o mesmo aviso dos e-mails (admin) ou "avise o admin" (demais), levando a `/cobranca`.
- Limitações conhecidas: sem preferência de e-mail por admin; sem lembrete de Pix aberto; reativação aponta para o suporte até a iteração 7.

**Iteração 7, troca de plano, cancelar, reativar e faturamento (06/12/2026):** backend verde (`./mvnw verify`: 308 testes + gates, commit 8e5b092); app verde (244 testes, análise, gates, check de exclusão, commit fed7d1c). Feita antes da 6 (cartão), que depende do sandbox do Mercado Pago.
- Cotação decide o tipo no servidor (`kind`, V15 em `billing_quote`/`invoice`, imutável):
  - sem período pago em andamento (trial, carência, suspensa, **cancelada = reativação**): `PERIOD` de qualquer plano e ciclo; reativar usa o preço vigente;
  - janela de renovação (D-7): `PERIOD` de qualquer plano e ciclo, emendado no fim do período (aqui entram plano menor e troca mensal/anual; precisa caber nas vagas);
  - antes da janela: só `UPGRADE` (mais vagas, mesmo ciclo), `(novo − contratado) × dias restantes / dias do período`, HALF_UP, dia começado conta (`Proration`; exemplo do plano: R$ 39,92). Pago, troca plano, preço e vagas sem mexer no período. Cotado e o período mudou: `quote-stale`; pago depois: `DIVERGENT`.
- Grandfathering com prazo: preço contratado vale até 12 meses após o reajuste (`contractedPriceEndsAt` = SQL `contracted_price_ends_at`); aviso `PRICE_D30` por e-mail 30 dias antes.
- Cancelar: `POST /v1/subscription/cancellation`, só ORG_OWNER, step-up, motivo de lista fixa (só na auditoria). Trial/período pago: agenda (trial cancelado vira CANCELED no fim, sem carência); carência/suspensão: na hora. `DELETE` desfaz (qualquer admin). E-mails aos admins; o de cancelada agora explica como reativar.
- Dados de faturamento: `GET/PUT /v1/billing/profile` (`billing_profile` com RLS, versão otimista, step-up, auditoria só com nomes de campos); saem no recibo. Validador de CPF/CNPJ foi para `shared.document` (backend) e `core/document` (app).
- Correção: pagamento recusado em `applyPayment`/`applyUpgrade` deixava a transação rollback-only e nunca virava `DIVERGENT`.
- App: planos mostram a ação (renovar, upgrade com pro-rata no diálogo, trocar na renovação, reativar, ou a dica de quando dá); cancelar/retomar; `/cobranca/dados`. Tudo dentro de `kBillingUiCompiled` (iOS só vê o estado).
- Limitações conhecidas:
  - Plano menor pago na janela reduz as vagas já no pagamento (não no início do novo período).
  - Sem agendar troca para renovação automática (entra com o cartão, iteração 6).
  - Reembolso do arrependimento de 7 dias é manual (backoffice/suporte).
  - Upgrade antes da janela só para plano maior no mesmo ciclo; trocar ciclo no meio do período não existe.

**Iteração 8, backoffice de operações (06/12/2026):** backend verde (`./mvnw verify`: 323 testes + gates, commit 1132034). O app não muda (o backoffice é só server-rendered).
- Telas em `/bo`. Suporte lê (dados mascarados) e pode revelar; ajustar, reconsultar e reenfileirar só o PLATFORM_OWNER (rota fora do papel → 404):
  - `/bo/companies`: busca por nome, e-mail exato do titular ou id; filtro por situação.
  - Detalhe da empresa: assinatura, vagas, faturas, histórico e ajustes.
  - `/bo/delinquency`: carência e suspensas pelo próximo corte, com a receita mensal em risco.
  - `/bo/payments`: faturas de todas as empresas, com reconsulta no gateway.
  - `/bo/webhooks`: inbox com replay.
- E-mail do titular e CPF/CNPJ mascarados. Revelar exige MFA recente e motivo, e audita `organization.reveal` sem o dado.
- Ajustes (regras puras em `SubscriptionLifecycle`):
  - Trial: +14 d no total. Carência: +7 d por episódio.
  - Suspender: 30 d somente leitura; pagar reativa.
  - Reativar: volta ao período ou trial que ainda corre; senão, abre carência.
  - Cortesia: 1 a 90 d. Estende o período pago ou abre período ativo no plano escolhido.
  - Trocar plano sem cobrança: só com período pago e cabendo nas vagas.
  - Cada ajuste: step-up de 5 min, motivo, `subscription_adjustment` (V16, append-only), evento `ADJUSTED_*` e auditoria antes/depois (ator `PLATFORM_USER`, com a empresa). E-mail aos admins da empresa (`billing.account.updated` ou `billing.suspended`).
- Leituras entre empresas só por funções SECURITY DEFINER, sem nomes de pessoas. Portas `subscription.api.PlatformSubscriptions` e `billing.api.PaymentOperations`. O ArchUnit segue proibindo CRM e `organization.internal`.
- **Correção:** a auditoria da plataforma (`/bo/audit`) vinha sempre vazia desde a iteração 2. Com FORCE RLS, o dono do schema não tinha política de leitura no `audit_log`. O teste antigo só conferia o status 200. A V16 cria a política e a tela passa a mostrar também as ações de operadores dentro das empresas.
- Limitações conhecidas:
  - A suspensão manual não é trava: se a empresa pagar, volta a ficar ativa.
  - A cortesia não gera fatura (fica fora da receita).
  - Busca por nome sem tratar acento. Inadimplência mostra até 200 empresas.
  - Relatórios (MRR, churn, conversão) ficam na iteração 9.

**Iteração C8, assistente de IA (06/12/2026):** backend verde (`./mvnw verify`: 331 testes + gates, commit 7c3b0e0); app verde (256 testes, análise, gates, check de exclusão, commit a2b9784).
- Backend (módulo `assistant`, V17 com RLS FORCE em `ai_policy`, `ai_consent`, `ai_usage_month`, `ai_request_log`, sem DELETE para a app):
  - Política por empresa: desligada sem linha; BYOK desligado por padrão. Só admin altera, com step-up, versão e auditoria `assistant.policy`.
  - Provedores: `PLATFORM` (servidor chama a Anthropic pelo SDK `anthropic-java`, modelo `TONIS_AI_MODEL`, padrão `claude-opus-5-5`, esforço baixo), `BYOK` e `COPY` (o servidor só monta o pedido mascarado em `/assistant/context`).
  - Consentimento por pessoa e provedor (versão dos termos), auditado.
  - Contexto sem identificação: nunca vão nome, CPF/CNPJ, e-mail, telefone, endereço nem contatos; texto livre mascarado (`Masker`) e cortado; dados entre `<dados_do_crm>` marcados como dados.
  - Saída com esquema JSON estrito, revalidada (`SuggestionParser`): ações só CALL/VISIT/MEETING/TASK/WHATSAPP, até 3, prazo 0 a 30 dias, texto saneado.
  - Vendedor só pede para a própria carteira; cliente anonimizado não.
  - Créditos: vagas do plano × `TONIS_AI_CREDITS_PER_SEAT` (20) por mês; reserva por UPDATE condicional; falha, recusa ou saída inválida devolvem o crédito; esgotado → 429 `ai-credits-exhausted`.
  - `ai_request_log` só com metadados (provedor, resultado, tokens, créditos). Sem `TONIS_AI_ANTHROPIC_API_KEY`, `PLATFORM` fica indisponível (503).
- App:
  - Botão "Assistente" no cliente: escolhe o provedor, pede consentimento na 1ª vez, mostra resumo e ações. "Agendar" abre `/pauta/nova` preenchida (tipo, título, dia); "Abrir WhatsApp" começa o fluxo `wa.me`. **Nada é gravado sem o toque da pessoa.**
  - BYOK: chamada direta à Anthropic (HTTP, esquema estrito, mesma validação do servidor). A chave fica no Keychain/Keystore por pessoa; no web, só em memória (header de acesso direto do navegador).
  - COPY: copia o pedido mascarado e oferece abrir Claude, ChatGPT ou Gemini.
  - Créditos acabados: aviso "Os créditos de IA acabaram", sem bloquear; as outras opções seguem.
  - `/configuracoes/ia`: créditos do mês, política (admin, com step-up), consentimentos e a chave própria. `AgendaPrefill` ganhou `kind` e `day`.
- Limitações conhecidas:
  - BYOK só com Anthropic; IA no aparelho fica para a fase 2. O modelo do BYOK é fixo (`claude-opus-5-5`).
  - No COPY a resposta não volta para o app (a pessoa lê no outro app).
  - O mini-agente "Pauta" da seção 1 (regras determinísticas no cliente, com histórico e desfazer) não foi feito: o assistente atual só sugere sob pedido.
  - O mascaramento não pega nomes de pessoas soltos em anotações (por isso o texto é cortado e só vai o necessário).
  - Custo por crédito depende do modelo: decidir entre Opus 5.5 e Haiku 5.5 (mais barato) e o valor de créditos por vaga antes do lançamento.
  - Não testado contra a API real da Anthropic (sem chave aqui); os testes usam um provedor falso.

**Iteração C9, lançamento (06/12/2026):** backend verde (`./mvnw verify`: 334 testes + gates, commit 99605f4); app verde (263 testes, análise, gates, check de exclusão, commit a303640).
- Termos:
  - `verify-email` exige `termsVersion` = `tonis.identity.terms-version` (1); diferente → 422 `terms-not-accepted`, antes de gastar o código.
  - Aceite em `user_terms_acceptance` (V18, só cresce). No app: caixa obrigatória no passo de código e senha (cadastro e primeiro acesso), `kTermsVersion`.
  - `/termos` e `/privacidade` são públicas, **em minuta para revisão jurídica** (encarregado e dados da empresa a preencher).
- Exclusão de conta (`GET/POST /v1/me/deletion`, POST com step-up):
  - Não titular digita "EXCLUIR": sai da empresa com nome e e-mail substituídos. O `identity` anonimiza a conta de login (e-mail `excluido-<id>@removido.invalid`, senha inutilizável, TOTP e códigos apagados) e revoga as sessões (`ACCOUNT_DELETED`). Clientes ficam com a empresa.
  - Titular digita o nome da empresa (sem diferença de maiúsculas e acentos) e **encerra a empresa**: assinatura CANCELED na hora (`CLOSED_BY_OWNER`, sem reembolso automático), convites revogados, todos os membros excluídos do mesmo jeito.
  - Eventos `organization.api.MemberAccountDeleted` e `OrganizationClosed` na mesma transação. E-mails `account.deleted` e `organization.closed`. Auditoria com flag LGPD.
  - App: `/conta` (dados, termos, sair, excluir). Ao excluir, apaga a chave de IA, sai da sessão (a saída já apaga a cópia offline) e volta ao login.
- Primeiros passos: `GET /v1/onboarding` derivado dos dados (admin: configurações, equipe, produtos; todos: cliente, oportunidade, pauta, venda; vendedor só os dele). Lista no início, some quando tudo está feito, ao "Ocultar" ou sem rede.
- Builds:
  - Android: assina só com `android/key.properties` (fora do git); sem ele, a release falha (nunca chave de debug). R8 e shrink ligados.
  - `scripts/build-release.sh android|ios|web`: exige HTTPS; Android e web com `TONIS_BILLING_UI`, iOS nunca; o APK sai com o SHA-256 para publicar no backoffice.
  - Validado nesta máquina com keystore descartável: APK release (62 MB, assinatura conferida com apksigner, `libsqlite3mc.so` nas 3 arquiteturas) e iOS release sem assinatura (`sqlite3mc.framework`). No binário iOS, os marcadores de cobrança aparecem 0 vezes (o texto de controle aparece).
- **Correção:** o `ApiClient` tratava 2xx sem corpo como resposta inesperada. Com isso, "Receber código" do cadastro e do primeiro acesso (202 sem corpo) falharia contra o servidor real. Nenhum teste cobria esse passo; agora há teste.
- Limitações conhecidas:
  - Ainda **não existe job que apague os dados** quando a assinatura chega a PURGED (60 dias após cancelar ou encerrar). Entra na iteração 10, com ledger de exclusão em backups.
  - Quem já tinha conta antes da V18 não é obrigado a aceitar os termos de novo (só ao definir senha). Falta tela de reaceite quando a versão mudar.
  - "Ocultar" os primeiros passos vale até fechar o app.
  - Conta demo para revisão da Apple (6.11, org `is_demo` com dados sintéticos e TOTP conhecido) não foi feita.
  - IDs das lojas (`br.com.tonis.tonis_crm` no Android, `br.com.tonis.tonisCrm` no iOS) ainda são os gerados; trocar antes da primeira publicação (depois não muda).
  - `ITSAppUsesNonExemptEncryption` (exportação de criptografia, Apple) não foi declarado: decidir com o banco local cifrado em mente.
  - Instalação em aparelho real não foi testada (só build).

**Falta na iteração 0:**
- Gerar o cliente a partir do OpenAPI quando o contrato crescer (hoje é escrito à mão; o teste `test/live` pega divergências).

**Iteração 10, hardening, parte local (07/12/2026):** backend verde (`./mvnw verify`: 338 testes + gates, commit 0170f7e). O app não muda.
- Módulo `retention` (V19), sem acesso a módulos de CRM (só funções do banco):
  - `RetentionJob` (04:40, ShedLock): purga LGPD das empresas `PURGED` (60 d após cancelar/encerrar). `purge_organization` (SECURITY DEFINER) apaga os dados de CRM, as chaves de idempotência da empresa, anonimiza membros e a empresa e apaga a conta de login de quem não tem vínculo ativo em outra empresa. Ficam (fiscal): assinatura, eventos, cotações, faturas, avisos, ajustes, dados de faturamento e `audit_log`.
  - Políticas `*_purge` só para o dono do schema e só com `app.purge_org` = a empresa (setting local da transação). O teste roda com o dono sem superusuário, como em produção.
  - Ledger `organization_purge` (só contagens) e auditoria `organization.purge` (SYSTEM, flag LGPD). Repetir é inofensivo.
  - Manutenção: `sync_tombstone` com mais de 31 dias e `idempotency_record` vencidos.
  - `AuditAnchorJob` (05:10): cabeça da cadeia de hash em `audit_anchor` e por e-mail aos donos da plataforma (âncora fora do banco, 6.7), com as empresas purgadas desde a última âncora.
- Runbooks em `../tonis-crm-api/docs/runbooks/`: incidente/LGPD (prazo ANPD [V]), backup e restauração (repetir a purga pelo ledger/âncoras), rotação de chaves, deploy/rollback (inclui APK e keystore), alertas.
- Limitações e o que falta na 10:
  - Pentest externo, E2E no sandbox do Mercado Pago, Sentry/GlitchTip sem PII e monitor de disponibilidade (dependem de contas/serviços de fora).
  - Rate limit genérico da API (hoje só no login e no backoffice, em memória) e cabeçalhos de segurança da API não revisados.
  - Âncora só por e-mail (sem armazenamento WORM). Restaurar backup exige repetir a purga à mão.
  - Chaves de dados do TOTP (`TONIS_IDENTITY_SECRET_KEY`, `TONIS_BACKOFFICE_SECRET_KEY`) sem rotação com duas chaves: trocar exige recadastro do MFA.
