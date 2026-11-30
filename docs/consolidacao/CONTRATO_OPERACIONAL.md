# Contrato operacional

**30/11/2026 — preparação documental, não homologação.**

## Ambientes e evolução
Banco original é a referência dos dados. Usar backend e dados sintéticos isolados para escrita de teste. A sequência histórica de bootstrap está no [apêndice SQL](../appendix-sql-scripts.md); não reexecutar migrations ou seeds automaticamente. Reconciliação exige comparar schema, histórico, backup e teste isolado. Preservar seis variantes visuais e personalizações; mudanças de tokens devem ser aditivas, idempotentes e verificadas contra baseline.

## Matriz de aceite (não executada nesta revisão)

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
