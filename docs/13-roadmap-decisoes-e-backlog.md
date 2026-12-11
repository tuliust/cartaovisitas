# 13 — Roadmap, decisões e backlog

## Marcos encerrados

- Recuperação funcional local concluída em 24/11/2026.
- Remoção da demonstração e reconexão ao banco original documentadas.
- Deploy de produção de 06/12/2026 concluído. A homologação funcional segue na [issue #7](https://github.com/tuliust/cartaovisitas/issues/7).

Consultar o [guia de continuidade](consolidacao/GUIA_CANONICO.md) para as referências históricas e o [roadmap operacional](consolidacao/ROADMAP.md) para a sequência de trabalho.

## Em andamento

### Correções visuais finais

- desktop;
- mobile;
- headers;
- formulários;
- página do cartão;
- estatísticas;
- modais.


### Resend

Migrar ou complementar os e-mails atuais com Resend.

A arquitetura definitiva ainda precisa ser implementada e validada.

Objetivos obrigatórios:

- templates institucionais;
- secrets server-side;
- geração segura de links;
- resposta uniforme para reduzir enumeração;
- logs sem tokens;
- auditoria;
- testes em Gmail e Outlook.

## Bloqueadores antes de ativar integrações

### Apple Wallet

O passe atual aponta o QR e a URL principal para `/:slug`, rota autenticada.

Antes da ativação:

- escolher destino público adequado;
- alterar o código do passe;
- atualizar `wallet-setup.md`;
- testar em iPhone;
- validar analytics.

## Standby

### Apple Wallet

Base técnica preparada, sem ativação em produção.

Dependências:

- Apple Developer Program;
- Pass Type ID;
- certificado;
- WWDR;
- secrets;
- flags;
- destino público do QR;
- teste físico.

### Google Wallet

Depende de Issuer Account, Google Cloud, Service Account, IDs e publicação.

## Futuro para avaliação

- aprovação editorial de cartões;
- páginas por área ou equipe;
- busca pública de contatos;
- analytics executivo;
- exportação de analytics;
- modo evento;
- manual institucional final.

## Implementado e removido do backlog

- seletor visual global;
- assinatura de e-mail;
- Guia de Utilização público, ilustrado e gerenciado;
- Termos;
- estatísticas básicas;
- PWA;
- modal PWA com superfície sólida nas seis variantes;
- edição do cartão com link automático e validado por ícones;
- variante salva como padrão de novas sessões autenticadas;
- preview e salvamento sticky no desktop;
- editor de foto com drag-and-drop, ações compactas e recrop;
- conteúdo gerenciado.

## Decisões adiadas

- terceira página editorial em `managed_pages`;
- persistência do aceite dos Termos;
- service worker;
- catálogo público individual;
- política definitiva de retenção de analytics.

## Itens descartados

### Open Graph dinâmico por cartão

Motivo: exigiria SSR, prerender ou função específica sem prioridade atual.

### Duplicar cartão

Motivo: risco de inconsistência e existência de criação/importação.

### Arquivar cartão

Motivo: ativar/desativar atende à operação.

### Exportação em lote de QR

Motivo: sem demanda operacional atual.

### Alertas automáticos de cartões desatualizados

Motivo: governança permanece operacional.

## Governança

Nenhum item de roadmap constitui autorização automática de desenvolvimento.

## Encerramento focal — 10/12/2026 (BRT)

Decisão: encerrar risco de sobrescrita no código versionado, sem executar SQL na produção nem republicar Vercel. Em 10/12/2026 BRT, o PR #13 integrou a correção idempotente em `f2b0b350d23cd149ef31a79f98a51685740f00a5`. O terminal do titular comprovou fast-forward `acee687` → `f2b0b35`, árvore limpa e 0/0. A revisão documental subsequente requer apenas novo fast-forward; não representa mudança funcional nem nova publicação. Supabase original `mmuzdakjliottmsxfhbd` ativo; 7 versões registradas de 8 arquivos. Comparativo pós-merge somente leitura: 270/270 tokens presentes, zero ausentes, 12 valores diferentes dos defaults preservados; merge aditivo sem diferenças. `202607250001` corrigida no Git, não aplicada ao banco; não executar `db push`, replay do original ou `migration repair` por conveniência. Não há necessidade de escrita para completar tokens. Alertas adicionais, homologação funcional e organização externa permanecem no backlog.
