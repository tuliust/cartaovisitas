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

## Revisão focal de 10/12/2026 — tokens visuais

O Supabase original `mmuzdakjliottmsxfhbd` está `ACTIVE_HEALTHY`, sa-east-1, PostgreSQL 17. Ledger de produção: sete versões; `202607250001` não registrada. Não há branches Supabase de desenvolvimento listadas. O arquivo estava versionado no Git, não apenas no Windows; a expressão histórica 'exclusivamente local' significava não aplicado no ledger remoto. Não foi possível verificar instâncias locais/externas não conectadas; antes de usar esta versão em outro ambiente, conferir seu histórico e não reparar/reaplicar uma migration já registrada.

Consulta somente leitura: um singleton, seis objetos com 45 tokens cada (270/270), zero chaves ausentes ou extras; 12 valores divergem do padrão histórico (dark_black 8, light_image_3 2, light_image_4 2). O SQL antigo sobrescrevia integralmente o JSON e o timestamp. Simulação de merge aditivo retornou o JSON original. Não há necessidade de executar a migration no banco atual. A versão corrigida da migration pendente preserva valores e chaves extras, completa apenas ausências, rejeita estrutura/tipos inválidos ou singleton ausente, usa lock da linha e evita UPDATE quando não há mudanças. Não cria funções persistentes nem muda RLS/grants. Original preservado byte a byte em `docs/archive/202607250001_expand_independent_visual_tokens.sql.original`, blob `1b16386a5ce85ae890f4202698212f96b6dca14e`; não executar arquivo histórico. Testes SQL em PostgreSQL 17 descartável via `bash scripts/test-visual-migration.sh` (Docker, sem portas ou credenciais reais) e testes JS offline `node scripts/visual-reconcile.test.mjs`. A aplicação/registro no ledger remoto não está autorizada por esta revisão; não usar migration repair para simular aplicação. Produção Vercel preservada. [Evidência na issue #7](https://github.com/tuliust/cartaovisitas/issues/7#issuecomment-7604942499).

## Encerramento focal — 10/12/2026 (BRT)

Em 10/12/2026 BRT, o PR #13 integrou a correção idempotente em `f2b0b350d23cd149ef31a79f98a51685740f00a5`. O terminal do titular comprovou fast-forward `acee687` → `f2b0b35`, árvore limpa e 0/0. A revisão documental subsequente requer apenas novo fast-forward; não representa mudança funcional nem nova publicação. Clone oficial `C:\Users\Tulius\Documents\01 - Cartão Visitas\cartaovisitas`. Usar `git fetch --no-prune --no-prune-tags origin` e, após conferência de refs, `git merge --ff-only --no-overwrite-ignore origin/main`. Vercel mantém deployment anterior; guardas automáticas preservadas, sem alterar variáveis. Supabase original `mmuzdakjliottmsxfhbd` ativo; 7 versões registradas de 8 arquivos. Comparativo pós-merge somente leitura: 270/270 tokens presentes, zero ausentes, 12 valores diferentes dos defaults preservados; merge aditivo sem diferenças. `202607250001` corrigida no Git, não aplicada ao banco; não executar `db push`, replay do original ou `migration repair` por conveniência. Não há necessidade de escrita para completar tokens.
