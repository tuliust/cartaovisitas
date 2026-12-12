# Roadmap operacional

A recuperação local de novembro e a publicação de dezembro estão registradas no [guia de retomada](GUIA_CANONICO.md). A [issue #7](https://github.com/tuliust/cartaovisitas/issues/7) acompanha a homologação.

1. Homologar login e leitura autenticada no endereço publicado, registrando o ambiente e o resultado.
2. Validar recuperação de senha, convites, criação e edição de cartões, importação, QR rastreável, permissões e Storage em ambiente isolado com dados sintéticos.
3. Revisar permissões do Supabase em frente independente. A divergência da migration visual foi analisada e a versão pendente corrigida; não executar apenas para alinhar o ledger.
4. Para cada alteração futura de produção, conferir o artefato, os gatilhos da Vercel, a reversão e as evidências depois do deploy.

[Matriz de aceite](CONTRATO_OPERACIONAL.md) · [Checklist de QA](../12-qa-checklists.md) · [Backlog de produto](../13-roadmap-decisoes-e-backlog.md)

## Checkpoint de continuidade — 11/12/2026

O [guia canônico](GUIA_CANONICO.md) concentra as evidências da correção visual de 10/12 e da sincronização de 11/12. O PR #13 integrou a correção idempotente, com testes isolados aprovados; o banco original não recebeu a migration. A pendência de sobrescrita no código foi encerrada, sem reabrir o ledger por conveniência. QA autenticado, revisão de permissões e Advisors, e organização de materiais externos são frentes independentes e não representam autorização para execução imediata. Preservar backups e referências históricas.
