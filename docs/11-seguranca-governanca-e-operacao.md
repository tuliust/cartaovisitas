# 11 — Segurança, governança e operação

## Princípios

- menor privilégio;
- RLS habilitado;
- service role somente no backend;
- e-mail institucional;
- auditoria;
- sem segredos no Git;
- validação defensiva de dados remotos.

## Domínio institucional

Usuários devem utilizar:

```text
@investrs.org.br
```

## Roles e status

Roles:

```text
admin
user
```

Status:

```text
active
pending
blocked
```

Bloqueio deve impedir:

- área do colaborador;
- administração;
- passagem em `public.is_admin()`.

## Service role

Usos atuais:

- convite server-side;
- recuperação de senha server-side;
- operações administrativas necessárias.

Nunca:

- expor no frontend;
- prefixar com `VITE_`;
- commitar;
- incluir valor real na documentação.

## Sessão e inatividade

O ActivitySessionProvider implementa expiração por 30 minutos de inatividade no frontend, com sincronização de atividade entre abas.

Esse controle complementa a sessão do Supabase Auth, mas não substitui autorização efetiva no backend nem RLS.

Validar expiração, retorno à aplicação, múltiplas abas e novo login em ambiente isolado.

## Recuperação de senha

A Edge Function:

- aceita solicitação pública;
- valida domínio;
- aplica limite por IP e e-mail;
- usa hashes para as chaves do rate limit;
- consulta usuários somente no backend;
- retorna respostas controladas.

## Limitação atual: enumeração de contas

O fluxo atual diferencia:

```text
e-mail cadastrado
e-mail não cadastrado
```

A Edge Function pode retornar `not_registered`, e o frontend exibe mensagem específica.

Isso permite inferir a existência de uma conta.

A frente Resend deve corrigir esse comportamento com resposta externa uniforme, sem eliminar:

- rate limiting;
- logs internos;
- auditoria;
- tratamento administrativo de falhas.

Até essa correção, a documentação e os testes não devem afirmar proteção completa contra enumeração.

## Conteúdo gerenciado

- JSON estruturado;
- sem HTML arbitrário;
- sem scripts;
- normalização;
- IDs de seção únicos;
- fallback local;
- detecção de mojibake;
- escrita exclusiva de admin.

## Mojibake

Proteções:

- detecção no frontend;
- conteúdo remoto inválido cai para fallback;
- script ASCII-only de reparo;
- sem substituições automáticas inseguras no cliente.

## Auditoria

Registrar ações administrativas relevantes.

Falha de auditoria não deve expor dados sensíveis nem quebrar uma ação crítica já concluída.

## E-mails

O fluxo atual depende do Supabase Auth para convite, confirmação conforme configuração e redefinição.

A futura integração com Resend deve preservar:

- geração segura de links;
- resposta uniforme ao usuário;
- rate limiting;
- segredos server-side;
- validação do domínio;
- auditoria;
- mensagens sem dados sensíveis;
- ausência de tokens em logs.

## Wallet

Antes de ativar Apple Wallet:

- corrigir o destino do QR do passe;
- não apontar terceiros para uma rota autenticada;
- validar analytics;
- validar certificados;
- testar em dispositivo físico.

## Checklist de segurança

```powershell
git status
git diff --check
```

Não incluir:

```text
.env
.env.local
.vercel
*.p12
*.cer
*.pem
*.key
dist
node_modules
supabase/.temp
```

## Operação

- revisar auditoria;
- revisar admins ativos;
- validar convites pendentes;
- testar RLS depois de policies;
- testar vCard depois de mudanças de schema;
- preservar migrations e repairs;
- revisar os fluxos de e-mail conforme os critérios do [guia de e-mails transacionais](15-emails-transacionais-resend.md).

## Encerramento focal — 10/12/2026 (BRT)

Advisors de 10/12/2026 BRT: 1 INFO (`password_reset_rate_limits` com RLS sem policy), 4 WARN de EXECUTE (`is_admin()` e `protect_business_card_owner()`, anon/authenticated) e 1 WARN de proteção contra senhas vazadas. `consume_password_reset_rate_limit()` sem EXECUTE para anon/authenticated. RLS 8/8. Analisar corpos, dependências e finalidade antes de revogar grants; alerta não comprova exploração. Nenhuma alteração de permissões realizada. Migration visual corrigida e testada em laboratório, não aplicada ao banco. [PR #13](https://github.com/tuliust/cartaovisitas/pull/13) · [Issue #7 — evidências](https://github.com/tuliust/cartaovisitas/issues/7#issuecomment-7605061255)
