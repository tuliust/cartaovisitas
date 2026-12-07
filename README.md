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
