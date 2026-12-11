# Contrato operacional

Consulte o [guia de retomada](GUIA_CANONICO.md) para ver o que já foi validado.

## Ambientes e evolução
Banco original é a referência dos dados. Usar backend e dados sintéticos isolados para escrita de teste. A sequência histórica de bootstrap está no [apêndice SQL](../appendix-sql-scripts.md); não reexecutar migrations ou seeds automaticamente. Reconciliação exige comparar schema, histórico, backup e teste isolado. Preservar seis variantes visuais e personalizações; mudanças de tokens devem ser aditivas, idempotentes e verificadas contra baseline.

## Preservação e recuperação

Backup documental, backup Git e backup de banco, Auth, Storage e configurações são entregáveis distintos.

Validar integridade e capacidade de restauração de cada componente conforme seu escopo.

A recuperação funcional local já encerrada não deve ser repetida por causa de pendências de homologação.

## Matriz de aceite

| Fluxo | Critério |
|---|---|
| Auth | Sessão válida; acessos indevidos rejeitados; recuperação apenas em sandbox |
| Cartão | Visitante, proprietário e admin com permissões distintas; edição preserva dados |
| Visual | Seis variantes; contraste, mobile, reload e customizações preservados |
| Banco e Storage | Replay isolado, RLS por papel, uploads e falhas sem perda |
| QR e vCard | Redirecionamento, Unicode e métricas com cartão sintético |
| Integrações | Nenhum e-mail ou emissão real durante QA |
| Release | Build, testes, backup, domínio, SHA e rollback aprovados |

Detalhes sensíveis, evidências de laboratório e pendências ficam na gestão privada. Ver [QA](../12-qa-checklists.md).

## Encerramento focal — 10/12/2026 (BRT)

Aceite focal: correção da migration integrada, [CI 48679632627](https://github.com/tuliust/cartaovisitas/actions/runs/48679632627): 9/9 testes JS e 9/9 cenários PostgreSQL 17 descartável, além da comparação de defaults e integridade do original. Supabase original `mmuzdakjliottmsxfhbd` ativo; 7 versões registradas de 8 arquivos. Comparativo pós-merge somente leitura: 270/270 tokens presentes, zero ausentes, 12 valores diferentes dos defaults preservados; merge aditivo sem diferenças. `202607250001` corrigida no Git, não aplicada ao banco; não executar `db push`, replay do original ou `migration repair` por conveniência. Não há necessidade de escrita para completar tokens. Não equivale a homologação funcional, restauração integral, revisão completa de RLS ou aceite de escrita. Instâncias externas/locais não conectadas: conferir ledger antes de usar versão corrigida. [PR #13](https://github.com/tuliust/cartaovisitas/pull/13) · [Issue #7 — evidências](https://github.com/tuliust/cartaovisitas/issues/7#issuecomment-7605061255)
