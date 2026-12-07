# 03 — Ambientes, variáveis e deploy

## Ambientes

| Ambiente | Uso |
|---|---|
| Local | Desenvolvimento e QA manual. |
| Vercel Preview | Validação por branch ou PR com variáveis e Supabase de teste próprios. |
| Vercel Production | Produção em `https://cartaovisitas.vercel.app`. |
| Supabase | Auth, Database, RLS, Storage e Edge Functions. |

## Variáveis públicas do frontend

Entram no bundle do navegador:

```text
VITE_SUPABASE_URL=
VITE_SUPABASE_ANON_KEY=
VITE_APP_BASE_URL=
VITE_WALLET_PUBLIC_ENABLED=false
```

Regras:

- qualquer variável `VITE_` deve ser tratada como pública;
- nenhum secret pode usar prefixo `VITE_`;
- `VITE_APP_BASE_URL` deve refletir o ambiente.

## Variáveis privadas das Vercel Functions

Usadas por endpoints em `api/`:

```text
SUPABASE_URL=
SUPABASE_ANON_KEY=
SUPABASE_SERVICE_ROLE_KEY=
PUBLIC_SITE_URL=https://cartaovisitas.vercel.app

APPLE_WALLET_ENABLED=false
GOOGLE_WALLET_ENABLED=false

APPLE_PASS_TYPE_IDENTIFIER=
APPLE_TEAM_IDENTIFIER=
APPLE_ORGANIZATION_NAME=Invest RS
APPLE_PASS_CERT_BASE64=
APPLE_PASS_CERT_PASSWORD=
APPLE_WWDR_CERT_BASE64=

GOOGLE_WALLET_ISSUER_ID=
GOOGLE_WALLET_CLASS_ID=
GOOGLE_WALLET_SERVICE_ACCOUNT_JSON_BASE64=
```

`SUPABASE_SERVICE_ROLE_KEY` nunca deve ser exposta ao frontend.

## Secrets da Supabase Edge Function

A função:

```text
supabase/functions/request-password-reset
```

utiliza secrets no runtime do Supabase:

```text
SUPABASE_URL
SUPABASE_SERVICE_ROLE_KEY
SUPABASE_ANON_KEY
PUBLIC_SITE_URL
PASSWORD_RESET_RATE_LIMIT_SALT
```

Observações:

- esses valores não precisam estar no `.env.example` do frontend;
- `PASSWORD_RESET_RATE_LIMIT_SALT` deve ser aleatório e privado;
- secrets da Edge Function devem ser configurados no ambiente do Supabase;
- não registrar valores reais em documentação ou logs.

## Variáveis futuras do Resend

A integração ainda não foi implementada.

Nomes conceituais:

```text
RESEND_API_KEY=
RESEND_FROM_EMAIL=
RESEND_REPLY_TO=
```

Os nomes finais devem seguir o código implementado.

Regras:

- somente server-side;
- nunca usar prefixo `VITE_`;
- não commitar valores reais;
- separar Production e Preview quando necessário.

## Regras gerais

- Não commitar `.env`, `.env.local`, `.vercel`, certificados ou chaves.
- Segredos do Supabase, Wallet e Resend ficam em runtimes server-side.
- `PUBLIC_SITE_URL` deve usar HTTPS em produção.
- Alterações de variáveis devem ser seguidas por redeploy ou redeploy da função afetada.

## Redirects usados pelo Supabase Auth

Em **Authentication → URL Configuration → Redirect URLs**, confira os destinos usados pelo código no ambiente correspondente.

| Fluxo | Base | Caminho |
|---|---|---|
| Confirmação de cadastro | Origem do frontend | `/meu-cartao/editar` |
| Convite administrativo | `PUBLIC_SITE_URL` da Vercel Function | `/definir-senha` |
| Recuperação de senha | `PUBLIC_SITE_URL` da Supabase Edge Function | `/definir-senha` |

A origem de produção é `https://cartaovisitas.vercel.app`. No Supabase de teste, use a origem do Preview ou do frontend local, incluindo a porta real do Vite. A lista efetiva de redirects deve ser conferida no painel do ambiente.

## Rewrites da Vercel

Regras críticas:

- `/qr/:slug` deve chegar à função server-side;
- rotas `/admin/*`, `/meu-cartao/*` e rotas públicas da SPA devem cair em `index.html`;
- `/api/*` não pode ser capturado pelo fallback da SPA.

## Comandos locais

```powershell
npm.cmd ci
npm.cmd run dev
npm.cmd run lint
npm.cmd run build
git diff --check
```

## Deploy

O [`vercel.json`](../vercel.json) mantém `git.deploymentEnabled.main: false`. A publicação de dezembro foi feita diretamente na Vercel. Antes de um novo release, confirme artefato ou SHA, variáveis do ambiente, disponibilidade de rollback e gatilhos ativos. O [guia de retomada](consolidacao/GUIA_CANONICO.md) identifica o deploy de dezembro.

Após publicar, confirme o alias e a resposta das páginas públicas e dos assets. Em seguida, use o [checklist de QA](12-qa-checklists.md) para validar sessão e leitura autenticada. Use ambiente isolado para convites, recuperação, escrita e QR rastreável, pois esses fluxos podem enviar mensagens ou gravar no banco.

## PWA

Consulte o [guia de instalação e compartilhamento](14-pwa-instalacao-e-compartilhamento.md) para o manifest, os ícones e a compatibilidade.
