# Cartões digitais Invest RS — guia de continuidade

**30/11/2026.** Base documental: main `5fa1cd70fea5a0dd72c8410c5a294fff7c0e2d36`. A recuperação local foi encerrada em 24/11; não reabrir nem substituir os dados originais. A situação da produção deve ser validada separadamente.

## Fontes por assunto

- [Produto](../01-visao-geral.md), [rotas e perfis](../05-rotas-fluxos-e-perfis.md), [cartão, vCard, QR, assinatura e Wallet](../06-cartao-vcard-qr-assinatura-wallet.md).
- [Arquitetura](../02-arquitetura-tecnica.md), [ambientes](../03-ambientes-variaveis-deploy.md), [banco e Storage](../04-banco-supabase-rls-storage.md), [scripts históricos](../appendix-sql-scripts.md).
- [Administração](../07-admin-cartoes-usuarios-auditoria.md), [importação CSV](../08-importacao-csv.md).
- [Design](../09-identidade-visual-design-layout.md), [responsividade e acessibilidade](../10-responsividade-acessibilidade-e-toasts.md).
- [Segurança](../11-seguranca-governanca-e-operacao.md), [QA](../12-qa-checklists.md), [backlog](../13-roadmap-decisoes-e-backlog.md).
- [PWA](../14-pwa-instalacao-e-compartilhamento.md), [e-mails](../15-emails-transacionais-resend.md), [Wallet](../wallet-setup.md).

## Histórico e decisões preservadas

- Recuperação funcional local encerrada em 24/11/2026.
- Demonstração descontinuada; não substituir os dados originais por mocks.
- Homologação de produção registrada na [issue de continuidade](https://github.com/tuliust/cartaovisitas/issues/7).
- Preservar configurações visuais recuperadas.
- Não reaplicar a migration 202607250001 na forma original.
- Manter Wallet em standby.
- Evoluir os e-mails transacionais sem realizar disparos reais durante testes.

Consultar o [mapa de fontes](MAPA_CORRESPONDENCIA.md) para os registros históricos imutáveis.

## Retomada no Windows

1. Verificar diretório, branch e estado do Git.
2. Conferir referências remotas sem descartar alterações locais.
3. Identificar o ambiente e o banco efetivamente configurados, sem imprimir credenciais.
4. Consultar as pendências e os requisitos do trabalho pretendido.
5. Usar ambiente isolado para desenvolvimento e testes mutáveis.
6. Validar alterações, registrar evidências e revisar os gatilhos antes de publicar.

Uma retomada não equivale a uma instalação nova ou restauração do banco.

## Precedência
Código, schema efetivo e decisões datadas prevalecem sobre descrições antigas. Scripts históricos são evidência, não autorização de execução. O estado da integração Resend deve ser confrontado com o código, pois a descrição antiga de variáveis futuras não certifica implementação atual. Wallet permanece standby conforme o escopo publicado. Antes de alterar configuração ou dados, verificar Git, ambiente, backup e rollback. Não copiar segredos ou dados reais para laboratório.

[Contrato operacional](CONTRATO_OPERACIONAL.md) · [Roadmap](ROADMAP.md) · [Mapa de fontes](MAPA_CORRESPONDENCIA.md).
