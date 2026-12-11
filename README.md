# Cartões digitais Invest RS

Sistema institucional para criar, editar e compartilhar cartões de visita digitais. O colaborador administra o próprio cartão. A equipe administrativa gerencia cartões, usuários, convites, importações por CSV, conteúdo, identidade visual e auditoria.

A interface individual exige sessão. Os endpoints autorizados oferecem vCard em português, espanhol e inglês, QR Code rastreável e a imagem de QR usada nas assinaturas de e-mail.

[Site em produção](https://cartaovisitas.vercel.app/) · [Documentação](docs/INDEX.md) · [Guia de retomada](docs/consolidacao/GUIA_CANONICO.md)

## Desenvolvimento local

A aplicação usa React, TypeScript, Vite, Supabase e Vercel. Use Node.js 24 e npm. A partir da raiz do clone:

```powershell
npm.cmd ci
if (-not (Test-Path .env.local)) { Copy-Item .env.example .env.local }
npm.cmd run dev
```

Crie `.env.local` apenas se ele ainda não existir. Para testar com dados sintéticos, substitua as URLs de exemplo pelas do ambiente Supabase isolado e preencha a chave publicável correspondente. Consulte o [guia de ambientes](docs/03-ambientes-variaveis-deploy.md) para configurar Auth e as funções. O servidor do Vite serve a interface local e as rotas de API dependem do runtime das funções.

```powershell
npm.cmd run lint
npm.cmd run build
node scripts/visual-reconcile.test.mjs
```

## Estrutura do repositório

| Caminho | Conteúdo |
|---|---|
| `src/` | Interface, rotas, componentes e serviços. |
| `api/` | Funções da Vercel para vCard, QR, convites e Wallet. |
| `public/` | Assets públicos, ícones e manifest de instalação. |
| `supabase/` | Migrations, reparos versionados e Edge Function de recuperação de senha. |
| `scripts/` | Auditoria visual e reconciliação visual offline com testes. |
| [`docs/`](docs/INDEX.md) | Guias temáticos, continuidade operacional e fontes históricas. |

Consulte o [guia de continuidade](docs/consolidacao/GUIA_CANONICO.md) para o estado da produção e dos backups, e o [backlog](docs/13-roadmap-decisoes-e-backlog.md) para as próximas frentes.

## Revisão focal de 10/12/2026 — tokens visuais

O Supabase original `mmuzdakjliottmsxfhbd` está `ACTIVE_HEALTHY`, sa-east-1, PostgreSQL 17. Ledger de produção: sete versões; `202607250001` não registrada. Não há branches Supabase de desenvolvimento listadas. O arquivo estava versionado no Git, não apenas no Windows; a expressão histórica 'exclusivamente local' significava não aplicado no ledger remoto. Não foi possível verificar instâncias locais/externas não conectadas; antes de usar esta versão em outro ambiente, conferir seu histórico e não reparar/reaplicar uma migration já registrada.

Consulta somente leitura: um singleton, seis objetos com 45 tokens cada (270/270), zero chaves ausentes ou extras; 12 valores divergem do padrão histórico (dark_black 8, light_image_3 2, light_image_4 2). O SQL antigo sobrescrevia integralmente o JSON e o timestamp. Simulação de merge aditivo retornou o JSON original. Não há necessidade de executar a migration no banco atual. A versão corrigida da migration pendente preserva valores e chaves extras, completa apenas ausências, rejeita estrutura/tipos inválidos ou singleton ausente, usa lock da linha e evita UPDATE quando não há mudanças. Não cria funções persistentes nem muda RLS/grants. Original preservado byte a byte em `docs/archive/202607250001_expand_independent_visual_tokens.sql.original`, blob `1b16386a5ce85ae890f4202698212f96b6dca14e`; não executar arquivo histórico. Testes SQL em PostgreSQL 17 descartável via `bash scripts/test-visual-migration.sh` (Docker, sem portas ou credenciais reais) e testes JS offline `node scripts/visual-reconcile.test.mjs`. A aplicação/registro no ledger remoto não está autorizada por esta revisão; não usar migration repair para simular aplicação. Produção Vercel preservada. [Evidência na issue #7](https://github.com/tuliust/cartaovisitas/issues/7#issuecomment-7604942499).

## Encerramento focal — 10/12/2026 (BRT)

Em 10/12/2026 BRT, o PR #13 integrou a correção idempotente em `f2b0b350d23cd149ef31a79f98a51685740f00a5`. O terminal do titular comprovou fast-forward `acee687` → `f2b0b35`, árvore limpa e 0/0. A revisão documental subsequente requer apenas novo fast-forward; não representa mudança funcional nem nova publicação. [CI 48679632627](https://github.com/tuliust/cartaovisitas/actions/runs/48679632627): 9/9 testes JS e 9/9 cenários PostgreSQL 17 descartável, além da comparação de defaults e integridade do original. Supabase original `mmuzdakjliottmsxfhbd` ativo; 7 versões registradas de 8 arquivos. Comparativo pós-merge somente leitura: 270/270 tokens presentes, zero ausentes, 12 valores diferentes dos defaults preservados; merge aditivo sem diferenças. `202607250001` corrigida no Git, não aplicada ao banco; não executar `db push`, replay do original ou `migration repair` por conveniência. Não há necessidade de escrita para completar tokens. Ver [guia canônico](docs/consolidacao/GUIA_CANONICO.md) e [QA](docs/12-qa-checklists.md).
