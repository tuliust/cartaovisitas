# 04 — Banco, RLS e Storage

## Tabelas principais

### `business_cards`

Armazena os cartões.

Campos relevantes:

- identidade: `id`, `slug`, `full_name`, `display_name`;
- conteúdo profissional: `job_title*`, `department*`, `company`;
- contato: telefones, e-mail, website, endereço e redes;
- imagem: `avatar_url`, `show_avatar_public`;
- fallback: `logo_url`;
- visual: `public_visual_variant`;
- governança: `is_active`, `expires_at`, `created_by`;
- timestamps.

Campos localizados:

```text
job_title_pt
job_title_es
job_title_en
department_pt
department_es
department_en
```

### `card_scan_events`

Eventos conhecidos:

```text
view
vcard
share
qr
wallet_apple
```

`wallet_apple` depende da ativação real da Wallet e da constraint do ambiente.

### `user_profiles`

Campos principais:

- `id`;
- `email`;
- `role`: `admin` ou `user`;
- `status`: `active`, `pending` ou `blocked`;
- nome;
- datas de convite, bloqueio e último acesso;
- timestamps.

### `brand_settings`

Armazena:

- logos por contraste;
- favicon;
- Apple Touch Icon;
- imagem Open Graph;
- background;
- quatro fundos institucionais;
- títulos do navegador e Apple Touch;
- tokens globais legados;
- `visual_variant_settings` em JSONB.

Chaves das variantes:

```text
dark_black
dark_image_1
dark_image_2
light_white
light_image_3
light_image_4
```

`logo_url` permanece como fallback técnico/legado.

### `audit_logs`

Armazena ator, ação, alvo, dados anteriores, dados posteriores, metadados e data.

### `managed_pages`

Conteúdo editorial estruturado.

Campos:

- `id`;
- `page_key`;
- `route_path`;
- `title`;
- `subtitle`;
- `content`;
- `visibility`;
- `is_published`;
- `version_label`;
- `updated_by`;
- timestamps.

Registros atuais:

```text
terms_and_privacy — público
usage_guide — público
```

O Guia utiliza a rota canônica `/guia-de-utilizacao`. Registros públicos e publicados são legíveis por visitantes conforme a policy existente.

### `user_pre_registrations`

Registra pré-cadastros institucionais, com e-mail único, nome, cargo, departamento, status inactive ou pending e vínculo opcional ao usuário Auth.

A migration 202607140001 define a estrutura e a política de leitura administrativa. A configuração efetiva do banco remoto precisa ser validada separadamente.

### `password_reset_rate_limits`

Tabela privada utilizada pela Edge Function de recuperação de senha.

- sem leitura pública;
- sem policies para clientes;
- identificadores armazenados como hash;
- consumo por função atômica.

## Função `public.is_admin()`

Retorna verdadeiro para usuário autenticado com:

```text
role = admin
status diferente de blocked
```

## RLS esperada

- visitante lê apenas recursos explicitamente públicos;
- colaborador lê e edita somente o próprio cartão;
- admin administra cartões, usuários, auditoria, branding e conteúdo;
- usuário bloqueado não passa nas verificações;
- eventos públicos só podem ser inseridos para cartões válidos;
- páginas públicas publicadas são legíveis por `anon`;
- páginas autenticadas publicadas exigem sessão;
- escrita em `managed_pages` exige admin.

## Storage

Bucket:

```text
business-card-assets
```

Usos:

- avatars;
- logos claro/escuro;
- favicon;
- Apple Touch Icon;
- Open Graph;
- backgrounds;
- fundos das variantes.

Não armazenar certificados Wallet ou secrets no Storage público.

## Bootstrap — somente ambiente novo e isolado

Não executar scripts de criação ou inicialização sobre o banco original recuperado.

O [inventário SQL](appendix-sql-scripts.md) relaciona os scripts históricos e o estado observado das migrações em produção.

O primeiro admin deve ser promovido manualmente após criar o usuário no Auth.

## Tipos

`src/lib/database.types.ts` deve acompanhar o schema efetivamente aplicado.

## Revisão focal de 10/12/2026 — tokens visuais

O Supabase original `mmuzdakjliottmsxfhbd` está `ACTIVE_HEALTHY`, sa-east-1, PostgreSQL 17. Ledger de produção: sete versões; `202607250001` não registrada. Não há branches Supabase de desenvolvimento listadas. O arquivo estava versionado no Git, não apenas no Windows; a expressão histórica 'exclusivamente local' significava não aplicado no ledger remoto. Não foi possível verificar instâncias locais/externas não conectadas; antes de usar esta versão em outro ambiente, conferir seu histórico e não reparar/reaplicar uma migration já registrada.

Consulta somente leitura: um singleton, seis objetos com 45 tokens cada (270/270), zero chaves ausentes ou extras; 12 valores divergem do padrão histórico (dark_black 8, light_image_3 2, light_image_4 2). O SQL antigo sobrescrevia integralmente o JSON e o timestamp. Simulação de merge aditivo retornou o JSON original. Não há necessidade de executar a migration no banco atual. A versão corrigida da migration pendente preserva valores e chaves extras, completa apenas ausências, rejeita estrutura/tipos inválidos ou singleton ausente, usa lock da linha e evita UPDATE quando não há mudanças. Não cria funções persistentes nem muda RLS/grants. Original preservado byte a byte em `docs/archive/202607250001_expand_independent_visual_tokens.sql.original`, blob `1b16386a5ce85ae890f4202698212f96b6dca14e`; não executar arquivo histórico. Testes SQL em PostgreSQL 17 descartável via `bash scripts/test-visual-migration.sh` (Docker, sem portas ou credenciais reais) e testes JS offline `node scripts/visual-reconcile.test.mjs`. A aplicação/registro no ledger remoto não está autorizada por esta revisão; não usar migration repair para simular aplicação. Produção Vercel preservada. [Evidência na issue #7](https://github.com/tuliust/cartaovisitas/issues/7#issuecomment-7604942499).

## Encerramento focal — 10/12/2026 (BRT)

Supabase original `mmuzdakjliottmsxfhbd` ativo; 7 versões registradas de 8 arquivos. Comparativo pós-merge somente leitura: 270/270 tokens presentes, zero ausentes, 12 valores diferentes dos defaults preservados; merge aditivo sem diferenças. `202607250001` corrigida no Git, não aplicada ao banco; não executar `db push`, replay do original ou `migration repair` por conveniência. Não há necessidade de escrita para completar tokens. [CI 48679632627](https://github.com/tuliust/cartaovisitas/actions/runs/48679632627): 9/9 testes JS e 9/9 cenários PostgreSQL 17 descartável, além da comparação de defaults e integridade do original. RLS habilitada em 8/8 tabelas públicas; não equivale à validação integral de policies. Não alterar grants automaticamente; ver [segurança](11-seguranca-governanca-e-operacao.md).
