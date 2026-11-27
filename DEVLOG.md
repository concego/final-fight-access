# Devlog — Final Fight 3 Access

Registro cronológico do trabalho realizado, das verificações e dos pontos ainda pendentes. O objetivo é permitir retomar ou refazer etapas com contexto, sem confundir planejamento com implementação ou teste.

## 2026-11-27 — Repositório e documentação inicial

### Feito
- Criado o repositório público `concego/final-fight-access`.
- Adicionado um README com o objetivo, estado inicial e princípios do projeto.
- Criados documentos de contexto do projeto, escopo de acessibilidade, reconhecimento técnico, harness de trabalho e registro de decisões.
- Os documentos registram como pendentes a plataforma/edição/revisão do jogo, o ambiente de execução, a estratégia de modificação, as prioridades de acessibilidade e as ferramentas concretas do harness.
- Estabelecido que propostas e mudanças de foco devem ser apresentadas a Anderson com justificativa, aguardando sua decisão antes de agir.
- Definido que o progresso do projeto deve permanecer registrado neste devlog para facilitar a retomada ou reconstrução de etapas.

### Verificação realizada
- Consultada a API do GitHub após o envio; o README e os cinco arquivos em `docs/` apareceram no repositório.
- Essa verificação confirma a presença dos arquivos, não uma revisão técnica detalhada de cada conteúdo nem validação de jogo.

### Não feito / não validado
- Nenhum código, script ou harness executável foi criado.
- Não foi escolhida nem confirmada a plataforma ou revisão do jogo.
- Não houve build, teste automatizado, teste manual no jogo ou validação de acessibilidade.
- Não foi publicada release ou build do mod.

### Próximos pontos em aberto
- Definir a plataforma e a edição/revisão de Final Fight 3 que serão o primeiro alvo.
- Discutir e priorizar as barreiras e recursos de acessibilidade.
- Com base nas decisões acima, escolher e documentar a abordagem técnica e o harness.

## Modelo para próximas entradas

Para cada etapa, registrar data, objetivo, decisão ou autorização relacionada, alterações realizadas, verificações e evidências, resultado, limitações e o que não foi feito. Manter implementação, revisão estática, build, QA automatizado, teste manual e publicação como estados distintos.

## 2026-11-27 — Regra de inclusão da documentação em releases

### Decisão registrada
- A documentação de orientação para IA não deve integrar releases de distribuição; ela fica somente na release/pacote de backup.
- A regra foi registrada no harness e no registro de decisões. A composição das releases deve ser conferida antes de qualquer publicação.

### Estado
- Nenhuma release foi criada ou alterada nesta etapa.


## 2026-11-27 — Fluxo de preparo do ambiente de testes

### Procedimento registrado
- Anderson fará pelo PowerShell a maior parte das operações de preparação do ambiente para executar testes.
- Os comandos serão fornecidos para execução na CLI, um por mensagem e um passo por vez, sem encadear comandos.
- A próxima etapa deve considerar a saída observada do comando anterior; não presumir que uma operação foi executada com sucesso sem verificar o retorno.

### Estado
- Nenhum comando de preparação ou teste foi executado nesta etapa.
