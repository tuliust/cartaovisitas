# Guia de retomada

## Estado registrado em 6 de dezembro de 2026

| Ambiente | Referência |
|---|---|
| Código | [GitHub `tuliust/cartaovisitas`](https://github.com/tuliust/cartaovisitas), branch `main`. |
| Clone Windows | `Documents\01 - Cartão Visitas\cartaovisitas`. |
| Produção | [Site](https://cartaovisitas.vercel.app/) com o [deploy READY de 06/12](https://vercel.com/tuliust/cartaovisitas/dpl_kR1T4tdjiiqNjLeR6i9bMqN4DKbL), enviado diretamente à Vercel a partir de [`a9b5573`](https://github.com/tuliust/cartaovisitas/commit/a9b5573dbf434fe4e27aebda50a961a5984de2ba). |
| Banco original | [Supabase `mmuzdakjliottmsxfhbd`](https://supabase.com/dashboard/project/mmuzdakjliottmsxfhbd), com sete migrações remotas alinhadas na conferência. A divergência está no [inventário SQL](../appendix-sql-scripts.md). |

### Validação registrada

- **24/11, ambiente local.** Recuperação concluída com build, login administrativo e leitura dos dados originais. A branch `demo-case` foi removida.
- **Antes da publicação de dezembro, ambiente local.** Build, lint, auditoria visual e testes de reconciliação visual aprovados para a versão publicada em dezembro.
- **06/12, produção.** Home, telas de login e recuperação e JavaScript responderam com HTTP 200. O endpoint de vCard retornou HTTP 404 para um slug inexistente.
- **A homologar.** Login e leitura autenticada no novo deploy, envio de recuperação, vCard e QR com cartão válido, operações de escrita e revisão de segurança. O Supabase de QA hospedado ficou pendente por limite de projetos gratuitos. Acompanhe a [issue de homologação](https://github.com/tuliust/cartaovisitas/issues/7) e os [critérios de QA](../12-qa-checklists.md).

### Cópias preservadas

Os caminhos locais abaixo partem de `Documents\01 - Cartão Visitas\Histórico`.

| Cópia | Localização e escopo |
|---|---|
| Git | `Backup Git 20261206-224351\cartaovisitas-a9b5573.bundle`, com SHA-256. A cópia no Drive privado foi conferida contra o arquivo local. |
| Documentação | `Documentação preservada\CAR_documentacao_29b045e3.zip`, com SHA-256 e manifesto. |
| Configuração visual | `Supabase Snippet Untitled query.csv`, exportação dos seis templates. Banco, Auth e arquivos do Storage ficaram fora desse backup. |

## Retomada no Windows

1. Abra o clone indicado acima e rode `git status --short --branch`. Confira a branch e preserve alterações locais.
2. Consulte a [configuração dos ambientes](../03-ambientes-variaveis-deploy.md) e confirme o Supabase utilizado antes de iniciar testes.
3. Use os [comandos locais](../../README.md#desenvolvimento-local) para instalar, compilar e validar.
4. Antes de testar fluxos que enviam e-mails, gravam eventos ou alteram registros, confirme ambiente isolado e dados sintéticos conforme o [contrato operacional](CONTRATO_OPERACIONAL.md).

[Histórico da recuperação e fontes](MAPA_CORRESPONDENCIA.md) · [Roadmap operacional](ROADMAP.md)
