# Índice da documentação canônica

> **Ciclo reduzido — 05/12/2026.** Para execução atual, consultar o [checkpoint no README](../README.md#ciclo-reduzido-projetos-2027--checkpoint-05122026) e o [plano central vigente](https://github.com/tuliust/projetos2027-automation/blob/main/RETOMADA.md). As revisões, baselines e roadmaps abaixo permanecem referências históricas e temáticas; não são ordens para retomar escopo ampliado. Candidato de segurança auditado no lockfile, com validação Windows e aceite pendentes. Sem alterações de banco ou produção nesta rodada.

Esta pasta concentra a documentação oficial do sistema de cartões digitais da Invest RS. Revisão de 30/11/2026: [base revisada e validada localmente](https://github.com/tuliust/cartaovisitas/commit/1289453a41fe58a220ead2e210080a0e20175073). A [PR #9](https://github.com/tuliust/cartaovisitas/pull/9) acompanha a integração documental; a homologação funcional permanece separada.

[Continuidade e consolidação de 30/11/2026](consolidacao/README.md) — consultar antes de retomar ou alterar ambientes.

## Documentos

1. [Visão geral](01-visao-geral.md)
2. [Arquitetura técnica](02-arquitetura-tecnica.md)
3. [Ambientes, variáveis e deploy](03-ambientes-variaveis-deploy.md)
4. [Banco, RLS e Storage](04-banco-supabase-rls-storage.md)
5. [Rotas, fluxos e perfis](05-rotas-fluxos-e-perfis.md)
6. [Cartão, vCard, QR, assinatura e Wallet](06-cartao-vcard-qr-assinatura-wallet.md)
7. [Admin: cartões, usuários, auditoria e configurações](07-admin-cartoes-usuarios-auditoria.md)
8. [Importação CSV](08-importacao-csv.md)
9. [Identidade visual, design e layout](09-identidade-visual-design-layout.md)
10. [Responsividade, acessibilidade e toasts](10-responsividade-acessibilidade-e-toasts.md)
11. [Segurança, governança e operação](11-seguranca-governanca-e-operacao.md)
12. [QA e checklists](12-qa-checklists.md)
13. [Roadmap, decisões e backlog](13-roadmap-decisoes-e-backlog.md)
14. [PWA, instalação e compartilhamento](14-pwa-instalacao-e-compartilhamento.md)
15. [E-mails transacionais e Resend](15-emails-transacionais-resend.md)
16. [Apêndice: scripts SQL](appendix-sql-scripts.md)
17. [Configuração de Wallet](wallet-setup.md)

## Fonte de verdade por assunto

| Assunto | Documento |
|---|---|
| Produto, perfis e escopo | `01` |
| Arquitetura, providers e funções | `02` |
| Ambientes, variáveis, redirects e deploy | `03` |
| Banco, RLS e Storage | `04` |
| Rotas e fluxos | `05` |
| Cartão, vCard, QR, assinatura e Wallet | `06` |
| Administração | `07` |
| Importação | `08` |
| Branding e variantes | `09` |
| Mobile, acessibilidade, modais e toasts | `10` |
| Segurança e operação | `11` |
| Testes | `12` |
| Futuro, standby e descartados | `13` |
| PWA e compartilhamento | `14` |
| E-mails e Resend | `15` |
| Execução e rastreabilidade SQL | `appendix` |
| Certificados e ativação Wallet | `wallet-setup` |

## Continuidade operacional

- [Guia de retomada](consolidacao/GUIA_CANONICO.md).
- [Contrato operacional](consolidacao/CONTRATO_OPERACIONAL.md).
- [Roadmap operacional](consolidacao/ROADMAP.md).
- [Mapa de documentos históricos](consolidacao/MAPA_CORRESPONDENCIA.md).

## Política documental

- O código versionado define a implementação; o schema efetivo define o estado do banco; decisões aprovadas definem requisitos e restrições. Divergências devem ser registradas e reconciliadas, sem presumir homologação.
- Documentos de roadmap não autorizam implementação automática.
- Scripts SQL executados permanecem no repositório para rastreabilidade.
- `docs/archive/` é histórico e não constitui documentação normativa.
- Evitar duplicar explicações completas: documentos secundários devem apontar para a fonte de verdade.

## Hierarquia das evidências

- Decisão expressa do responsável define requisito; o código no SHA inspecionado demonstra implementação; catálogo efetivo do banco demonstra configuração; deployment e teste funcional são evidências distintas. Se divergirem, registrar data, fonte, SHA e escopo, sem transformar defeito em requisito.
- Classificar o que se afirma: requisito, proposta, implementação versionada, estado observado, relato do responsável, teste sintético, QA funcional ou homologação. Build, HTTP 200 e READY não substituem aceite.
- O controle operacional privado é fonte viva de IDs e estados; o [backlog](13-roadmap-decisoes-e-backlog.md) registra requisitos e decisões, e o [roadmap operacional](consolidacao/ROADMAP.md) ordena a retomada. Não replicar contagens de ações.
- [Arquivo histórico](archive/README.md) e [mapa de fontes e auditoria](consolidacao/MAPA_CORRESPONDENCIA.md) preservam evidências; não são ordens de execução.

## Instruções permanentes para novos chats e agentes

Trabalhar exclusivamente no CartaoVisitas (tuliust/cartaovisitas) nesta frente. Ler este índice e o documento responsável pelo assunto; conferir Git, SHA, ambiente e escopo antes de recomendar ou executar alterações. Preservar os seis temas institucionais e suas personalizações, o banco original e o histórico. A recuperação local está encerrada; não substituir dados por mocks nem executar bootstrap no banco original. Wallet permanece standby; integrações reais requerem aceite próprio. Testes de escrita exigem ambiente isolado e dados sintéticos; QR rastreável, convites e recuperação de senha podem ter efeitos reais. Não publicar credenciais, dados pessoais, logs sensíveis ou detalhes de segurança inéditos. Não executar migrations, reparos, deploy ou automações apenas para reorganizar documentação. Não pressupor Codex disponível: usar conectores ou VS Code manual quando apropriado. Verificar autorização, gatilhos, backup e reversão antes de operações que possam afetar ambientes. A consolidação documental não autoriza release.

Ao concluir cada frente, atualizar somente os documentos temáticos afetados; registrar decisões superadas no histórico, manter o mapa de fontes e a rastreabilidade. Registrar critérios, testes reais, pendências e limites no controle operacional por ID. Não criar novos guias mestres ou cópias ativas de regras existentes. Não marcar como concluída uma etapa que não cumpriu seu aceite.

### Abertura de uma frente

> Frente: [objetivo]. Ler este índice, documentos temáticos e evidências. Verificar SHA e ambiente; apresentar diagnóstico, escopo, divergências, riscos e critérios de aceite. Preservar dados, identidade visual e decisões vigentes. Executar somente o que cabe na autorização.

### Encerramento de uma frente

> Conferir diff, SHA, testes efetivamente realizados, resultado e limitações. Atualizar documentação canônica, roadmap e registros pertinentes, preservar histórico e referências. Separar documentação, integração na main, deployment e homologação. Informar próxima ação concreta.

## Integração documental sem publicação — 30/11/2026

A regra temporária `git.deploymentEnabled.main: false` em `vercel.json` destina-se exclusivamente a permitir a adoção dos documentos na main sem deployment automático. Não modifica o aplicativo publicado nem autoriza desativar proteções, alterar dados ou efetuar release. Antes da próxima publicação técnica autorizada, após reconciliação, build, QA e rollback, remover apenas a entrada `main: false` em revisão explícita; preservar outras regras. A publicação técnica não é parte do aceite documental. Conferir estado efetivo da Vercel por SHA e registrar evidência.
