# Documentação dos Cartões Digitais da Invest RS

> **Navegação vigente — 11/12/2026.** [Guia canônico](consolidacao/GUIA_CANONICO.md) é a referência para o checkpoint de sincronização, fechamento focal de 10/12, backups e pendências. O [roadmap operacional](consolidacao/ROADMAP.md) organiza trabalhos futuros sem reabrir a recuperação concluída. Os guias numerados continuam responsáveis por cada tema; [continuidade](consolidacao/README.md) reúne contratos e [arquivo histórico](archive/README.md) preserva as fontes anteriores.

- [Retomar o projeto](consolidacao/GUIA_CANONICO.md) para consultar a publicação, o banco, as cópias de segurança e a homologação.
- [Rodar a aplicação localmente](../README.md#desenvolvimento-local) para preparar o clone e executar as verificações.
- [Localizar decisões e pendências](13-roadmap-decisoes-e-backlog.md) para consultar o escopo futuro.

## Guias por assunto

| Assunto | Guia |
|---|---|
| Produto e perfis | [Visão geral](01-visao-geral.md) |
| Stack, estrutura e funções | [Arquitetura técnica](02-arquitetura-tecnica.md) |
| Variáveis, redirects e publicação | [Ambientes, variáveis e deploy](03-ambientes-variaveis-deploy.md) |
| Tabelas, permissões e arquivos | [Banco, RLS e Storage](04-banco-supabase-rls-storage.md) |
| URLs, cadastro, login e recuperação | [Rotas, fluxos e perfis](05-rotas-fluxos-e-perfis.md) |
| Cartão, contato e assinatura | [Cartão, vCard, QR, assinatura e Wallet](06-cartao-vcard-qr-assinatura-wallet.md) |
| Cartões, usuários, auditoria e marca | [Administração](07-admin-cartoes-usuarios-auditoria.md) |
| Modelo, validação e processamento | [Importação CSV](08-importacao-csv.md) |
| Variantes, editor e tokens | [Identidade visual](09-identidade-visual-design-layout.md) |
| Layout e interação | [Responsividade, acessibilidade e toasts](10-responsividade-acessibilidade-e-toasts.md) |
| Permissões, credenciais e operação | [Segurança e governança](11-seguranca-governanca-e-operacao.md) |
| Testes automatizados e critérios de aceite | [QA e checklists](12-qa-checklists.md) |
| Decisões, adiamentos e próximos recursos | [Roadmap e backlog](13-roadmap-decisoes-e-backlog.md) |
| Instalação pelo navegador | [PWA e compartilhamento](14-pwa-instalacao-e-compartilhamento.md) |
| Convite, cadastro e recuperação | [E-mails transacionais e Resend](15-emails-transacionais-resend.md) |
| Histórico de migrações e scripts | [Apêndice de SQL](appendix-sql-scripts.md) |
| Certificados e critérios de ativação | [Configuração de Wallet](wallet-setup.md) |

## Continuidade e histórico

- [Continuidade operacional](consolidacao/README.md) reúne guia, contrato, sequência de trabalho e mapa de fontes.
- [Arquivo histórico](archive/README.md) preserva documentos anteriores e seu manifesto de integridade.

Ao atualizar a documentação, edite o guia responsável pelo assunto e use links nos demais. Registre a data e a evidência de cada verificação. Build, deploy, teste de disponibilidade e homologação funcional têm critérios próprios. Use a [matriz de aceite](consolidacao/CONTRATO_OPERACIONAL.md) para registrar o escopo de cada etapa.

## Encerramento focal — 10/12/2026 (BRT)

A pendência focal da migration visual foi corrigida e testada; o [guia canônico](consolidacao/GUIA_CANONICO.md) registra o encerramento técnico e a sincronização comprovada. Consulte o [apêndice SQL](appendix-sql-scripts.md), os [testes isolados](12-qa-checklists.md) e a [revisão de segurança](11-seguranca-governanca-e-operacao.md).
