# Roadmap operacional

A recuperação local de novembro e a publicação de dezembro estão registradas no [guia de retomada](GUIA_CANONICO.md). A [issue #7](https://github.com/tuliust/cartaovisitas/issues/7) acompanha a homologação.

1. Homologar login e leitura autenticada no endereço publicado, registrando o ambiente e o resultado.
2. Validar recuperação de senha, convites, criação e edição de cartões, importação, QR rastreável, permissões e Storage em ambiente isolado com dados sintéticos.
3. Revisar a divergência das migrações e as permissões do Supabase. Avaliar qualquer alteração de tokens pela preservação de personalizações e por teste isolado.
4. Para cada alteração futura de produção, conferir o artefato, os gatilhos da Vercel, a reversão e as evidências depois do deploy.

[Matriz de aceite](CONTRATO_OPERACIONAL.md) · [Checklist de QA](../12-qa-checklists.md) · [Backlog de produto](../13-roadmap-decisoes-e-backlog.md)

## Revisão focal de 10/12/2026 — tokens visuais

O Supabase original `mmuzdakjliottmsxfhbd` está `ACTIVE_HEALTHY`, sa-east-1, PostgreSQL 17. Ledger de produção: sete versões; `202607250001` não registrada. Não há branches Supabase de desenvolvimento listadas. O arquivo estava versionado no Git, não apenas no Windows; a expressão histórica 'exclusivamente local' significava não aplicado no ledger remoto. Não foi possível verificar instâncias locais/externas não conectadas; antes de usar esta versão em outro ambiente, conferir seu histórico e não reparar/reaplicar uma migration já registrada.

Consulta somente leitura: um singleton, seis objetos com 45 tokens cada (270/270), zero chaves ausentes ou extras; 12 valores divergem do padrão histórico (dark_black 8, light_image_3 2, light_image_4 2). O SQL antigo sobrescrevia integralmente o JSON e o timestamp. Simulação de merge aditivo retornou o JSON original. Não há necessidade de executar a migration no banco atual. A versão corrigida da migration pendente preserva valores e chaves extras, completa apenas ausências, rejeita estrutura/tipos inválidos ou singleton ausente, usa lock da linha e evita UPDATE quando não há mudanças. Não cria funções persistentes nem muda RLS/grants. Original preservado byte a byte em `docs/archive/202607250001_expand_independent_visual_tokens.sql.original`, blob `1b16386a5ce85ae890f4202698212f96b6dca14e`; não executar arquivo histórico. Testes SQL em PostgreSQL 17 descartável via `bash scripts/test-visual-migration.sh` (Docker, sem portas ou credenciais reais) e testes JS offline `node scripts/visual-reconcile.test.mjs`. A aplicação/registro no ledger remoto não está autorizada por esta revisão; não usar migration repair para simular aplicação. Produção Vercel preservada. [Evidência na issue #7](https://github.com/tuliust/cartaovisitas/issues/7#issuecomment-7604942499).
