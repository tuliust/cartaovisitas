# Guia de retomada

## Checkpoint de organização — 11/12/2026

- Código: `main` em [`b237c24`](https://github.com/tuliust/cartaovisitas/commit/b237c249d7478352de2002fce7897fc44105d624); o fast-forward documental de `f2b0b35` foi confirmado pelo titular, com árvore limpa e 0/0 no corte de reconciliação. Não é instrução para novo pull ou build.
- Publicação: manter o deploy manual de 06/12 registrado abaixo. O SHA do clone não precisa coincidir com o do artefato publicado quando há alterações não publicadas. Não publicar apenas para igualar SHAs.
- Banco: a correção idempotente de `202607250001` foi integrada e testada em 10/12; o registro remoto continua 7/8 no último corte conhecido. Não reaplicar, reparar o ledger ou executar o SQL histórico. O aceite focal não substitui homologação funcional; consultar o [contrato operacional](CONTRATO_OPERACIONAL.md) e o [QA](../12-qa-checklists.md).
- Backups Git: conservar as cópias de `a9b5573` e `f9da86d`; cobertura do HEAD `b237c24` não comprovada. Não confundir bundle com restauração de banco, Auth ou Storage. Preservar os arquivos existentes.
- A limpeza está suspensa. A classificação de materiais externos e das referências Git não autoriza exclusões, nem nova execução de rotinas técnicas já encerradas.

### Fontes históricas de recuperação

A documentação da recuperação de novembro no [PR #6](https://github.com/tuliust/cartaovisitas/pull/6) permanece em sua referência histórica; não é a fila operacional atual. A recuperação local foi concluída em 24/11 e não equivale à homologação da produção. Consultar o [mapa de correspondência](MAPA_CORRESPONDENCIA.md) e o [arquivo histórico](../archive/README.md). As seções datadas abaixo preservam a cronologia; este checkpoint prevalece sobre as instruções antigas de sincronização e limpeza.

## Conferência organizacional — 7 de dezembro de 2026

- Clone oficial registrado: `C:\Users\Tulius\Documents\01 - Cartão Visitas\cartaovisitas`. Materiais não versionados em `Projeto`; registros históricos e backups existentes em `Histórico`, ambos no diretório pai do clone. Caminho informado no inventário anterior; disco não reconferido nesta rodada.
- GitHub `main` conferida em `f9da86d`; Vercel mantém o deployment de `a9b5573` descrito abaixo. A comparação mostra um commit com documentação, `.gitignore` e remoção de três assets sem referência identificada anteriormente; não publicar apenas para igualar SHA.
- Drive: pasta central de backups / `05 - CARTAOVISITAS` contém `cartaovisitas-f9da86d.bundle` e `cartaovisitas-f9da86d.bundle.sha256`, além das cópias anteriores. Presença confirmada por listagem, sem novo teste dos bytes; conferir a cópia local correspondente sem recriar backups.
- Supabase original estava `INACTIVE` em 07/12 (registro histórico); em 10/12 está `ACTIVE_HEALTHY`, com sete versões no ledger. Migration `202607250001` corrigida no Git e não aplicada; ver checkpoint mais recente.
- Branches: `docs/consolidacao-projetos-2027-2026-11-29` e `fix/projetos2027-estabilizacao-2026-12-05` não têm commits exclusivos em relação à main conferida; dependências de PR, deploy e worktree ainda precisam ser verificadas antes de exclusão. As outras nove têm commits exclusivos e permanecem preservadas.
- Pendências organizacionais: reconferir status/HEAD do clone, presença e hash das cópias locais; revisar a pasta `supabase/.temp` fora do clone antes de qualquer limpeza. Homologação e segurança permanecem na issue #7, fora desta rodada. Não criar novos backups nem alterar produção, banco ou histórico.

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

## Checkpoint organizacional — 08/12/2026

- A main conferida antes deste complemento estava em `d53cb6a`, com sincronização Windows registrada por fast-forward na sessão local anterior. Preservar o deploy manual aceito de `a9b5573`; não publicar para igualar SHAs.
- O bundle `f9da86d` e o manifesto coincidem com o SHA-256 informado pelo Drive; cobertura do checkpoint `d53cb6a` não comprovada. Não recriar backup por conveniência.
- Das 12 branches adicionais, duas não têm commits exclusivos e dez têm trabalho próprio. Não excluir refs; conferir worktrees e pasta Supabase externa antes de limpar. No corte anterior, o projeto Supabase estava inativo e a migration `202607250001` não constava no ledger remoto; ver revisão de 10/12 abaixo. [Evidência](https://github.com/tuliust/cartaovisitas/pull/10#issuecomment-7527548236) e [homologação separada](https://github.com/tuliust/cartaovisitas/issues/7).

## Fechamento organizacional — 10/12/2026

Este checkpoint complementa e prevalece sobre pendências organizacionais datadas de 08/12. O corte refere-se à auditoria Windows, não a um novo deploy.

- Fast-forward do clone local `d53cb6a` → `e84339e` concluído; árvore limpa no corte auditado.
- Dois registros de worktree obsoletos removidos após conferir caminhos ausentes, objetos alcançáveis e metadados preservados. Um worktree principal permaneceu; nenhuma branch ou ref foi excluída. Duas branches candidatas conferidas e mantidas.
- Dois bundles locais passaram por importação isolada e FSCK. O corte histórico `f9da86d` foi comprovado, mas não a cobertura de `e84339e`. Preservar materiais externos, entregas e a migration pendente no ledger remoto; ver revisão de 10/12 abaixo.
- Homologação autenticada e recuperação do banco permanecem separadas; não ativar ou reaplicar migrations por conveniência.
- Novos bundles não autorizados nesta etapa. Preservar backups existentes e arquivos únicos. Não publicar nem alterar dados ou configuração apenas para integrar documentação.

## Revisão focal de 10/12/2026 — tokens visuais

O Supabase original `mmuzdakjliottmsxfhbd` está `ACTIVE_HEALTHY`, sa-east-1, PostgreSQL 17. Ledger de produção: sete versões; `202607250001` não registrada. Não há branches Supabase de desenvolvimento listadas. O arquivo estava versionado no Git, não apenas no Windows; a expressão histórica 'exclusivamente local' significava não aplicado no ledger remoto. Não foi possível verificar instâncias locais/externas não conectadas; antes de usar esta versão em outro ambiente, conferir seu histórico e não reparar/reaplicar uma migration já registrada.

Consulta somente leitura: um singleton, seis objetos com 45 tokens cada (270/270), zero chaves ausentes ou extras; 12 valores divergem do padrão histórico (dark_black 8, light_image_3 2, light_image_4 2). O SQL antigo sobrescrevia integralmente o JSON e o timestamp. Simulação de merge aditivo retornou o JSON original. Não há necessidade de executar a migration no banco atual. A versão corrigida da migration pendente preserva valores e chaves extras, completa apenas ausências, rejeita estrutura/tipos inválidos ou singleton ausente, usa lock da linha e evita UPDATE quando não há mudanças. Não cria funções persistentes nem muda RLS/grants. Original preservado byte a byte em `docs/archive/202607250001_expand_independent_visual_tokens.sql.original`, blob `1b16386a5ce85ae890f4202698212f96b6dca14e`; não executar arquivo histórico. Testes SQL em PostgreSQL 17 descartável via `bash scripts/test-visual-migration.sh` (Docker, sem portas ou credenciais reais) e testes JS offline `node scripts/visual-reconcile.test.mjs`. A aplicação/registro no ledger remoto não está autorizada por esta revisão; não usar migration repair para simular aplicação. Produção Vercel preservada. [Evidência na issue #7](https://github.com/tuliust/cartaovisitas/issues/7#issuecomment-7604942499).

## Encerramento focal — 10/12/2026 (BRT)

Em 10/12/2026 BRT, o PR #13 integrou a correção idempotente em `f2b0b350d23cd149ef31a79f98a51685740f00a5`. O terminal do titular comprovou fast-forward `acee687` → `f2b0b35`, árvore limpa e 0/0. A revisão documental subsequente foi sincronizada até `b237c24` no corte de 11/12 registrado acima; não representou nova publicação. [CI 48679632627](https://github.com/tuliust/cartaovisitas/actions/runs/48679632627): 9/9 testes JS e 9/9 cenários PostgreSQL 17 descartável, além da comparação de defaults e integridade do original. Supabase original `mmuzdakjliottmsxfhbd` ativo; 7 versões registradas de 8 arquivos. Comparativo pós-merge somente leitura: 270/270 tokens presentes, zero ausentes, 12 valores diferentes dos defaults preservados; merge aditivo sem diferenças. `202607250001` corrigida no Git, não aplicada ao banco; não executar `db push`, replay do original ou `migration repair` por conveniência. Não há necessidade de escrita para completar tokens. Vercel alias `cartaovisitas.vercel.app` preservado em `dpl_kR1T4tdjiiqNjLeR6i9bMqN4DKbL`; não republicar para igualar SHAs. Restam separadamente QA funcional, revisão de permissões e pastas Supabase externa/entregas. Preservar branches, backups e worktrees. [PR #13](https://github.com/tuliust/cartaovisitas/pull/13) · [Issue #7 — evidências](https://github.com/tuliust/cartaovisitas/issues/7#issuecomment-7605061255)
