# Harness de trabalho

## Propósito

Estabelecer um ciclo curto e auditável para que cada alteração futura possa ser entendida, reproduzida e validada. Este documento define o contrato inicial; comandos e automações específicas ficam pendentes até a escolha do alvo técnico.

## Ciclo de trabalho

1. **Pergunta:** registrar um problema ou hipótese específica.
2. **Acordo:** confirmar objetivo, limites e critério de aceitação antes de implementar.
3. **Baseline:** anotar estado inicial, ambiente e evidências disponíveis.
4. **Experimento mínimo:** alterar apenas o necessário para testar a hipótese.
5. **Verificação:** relatar separadamente revisão do código, testes automatizados, build e teste manual no jogo.
6. **Decisão:** manter, ajustar ou descartar com base nas evidências.
7. **Registro:** atualizar documentos e decisões; manter alterações locais separadas de commits, releases e publicação.

## Modelo de relatório por tarefa

- **Objetivo:**
- **Estado anterior / baseline:**
- **Arquivos alterados:**
- **Hipótese ou requisito testado:**
- **Verificações executadas:**
- **Resultado observado:**
- **Limitações e dúvidas:**
- **Próximo passo proposto:**

## Regras de colaboração

- Não converter proposta em requisito aprovado sem confirmação de Anderson.
- Fazer mudanças pequenas e apresentar o que mudou antes de avançar para uma etapa dependente.
- Não publicar Pages, releases, builds públicas ou alterações em outro repositório sem autorização explícita.
- Distinguir implementação, revisão estática, build, QA automatizado, teste manual e publicação.
- Não afirmar que houve validação manual se ela não ocorreu.
- Não apagar ou substituir material de referência sem conferir dependências e preservar o que for necessário.

## Estrutura inicial sugerida

```text
README.md
 docs/
   PROJECT_CONTEXT.md
   ACCESSIBILITY_SCOPE.md
   TECHNICAL_RECON.md
   WORK_HARNESS.md
   DECISIONS.md
```

A estrutura de código e scripts será definida depois de conhecer plataforma, revisão e ferramenta de modificação.

- Manter toda a documentação de orientação para IA fora das releases de distribuição; ela deve ficar somente na release/pacote de backup. Conferir a composição de cada release antes de publicar.


## Preparação dos testes via PowerShell

- Anderson fará no PowerShell a maior parte das operações de preparação do ambiente para executar testes.
- Fornecer os comandos para ele executar na CLI, em vez de presumir que o ambiente será preparado pela Zapia.
- Conduzir o procedimento um passo por vez: enviar um único comando PowerShell por mensagem, em uma linha própria e em bloco separado, sem encadear comandos.
- Aguardar a saída de cada etapa antes de indicar a próxima; conferir sintaxe, escaping e expansão de variáveis antes de apresentar comandos.


## Registro de procedimentos que falharem

- Quando uma tentativa der errado, registrar no devlog o objetivo, o procedimento/comando tentado, o contexto e a saída ou erro observado, o que se concluiu e a alternativa/correção aplicada. Não registrar segredos ou credenciais.
- Antes de repetir uma tentativa que falhou, consultar o registro. Não repetir o mesmo procedimento nas mesmas condições sem antes identificar uma correção concreta ou uma hipótese diferente e explicar por que a nova tentativa pode mudar o resultado.
- Distinguir falha confirmada, erro de uso/parametrização, bloqueio externo e resultado inconclusivo; não generalizar além da evidência.
