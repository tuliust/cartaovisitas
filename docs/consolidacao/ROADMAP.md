# Roadmap operacional

A recuperação local de novembro e a publicação de dezembro estão registradas no [guia de retomada](GUIA_CANONICO.md). A [issue #7](https://github.com/tuliust/cartaovisitas/issues/7) acompanha a homologação.

1. Homologar login e leitura autenticada no endereço publicado, registrando o ambiente e o resultado.
2. Validar recuperação de senha, convites, criação e edição de cartões, importação, QR rastreável, permissões e Storage em ambiente isolado com dados sintéticos.
3. Revisar a divergência das migrações e as permissões do Supabase. Avaliar qualquer alteração de tokens pela preservação de personalizações e por teste isolado.
4. Para cada alteração futura de produção, conferir o artefato, os gatilhos da Vercel, a reversão e as evidências depois do deploy.

[Matriz de aceite](CONTRATO_OPERACIONAL.md) · [Checklist de QA](../12-qa-checklists.md) · [Backlog de produto](../13-roadmap-decisoes-e-backlog.md)
