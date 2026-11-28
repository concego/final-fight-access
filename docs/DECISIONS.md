# Registro de decisões

Use uma entrada por decisão relevante. Estados possíveis: **proposta**, **em discussão**, **aprovada**, **rejeitada** ou **substituída**.

## Decisões iniciais

### D-001 — Criar repositório público
- **Estado:** aprovada
- **Decisão:** usar o repositório público `concego/final-fight-access` como base documental do projeto.
- **Data:** 2026-11-27

### D-002 — Começar pela documentação e descoberta
- **Estado:** aprovada
- **Decisão:** preparar documentos para planejar o harness antes de iniciar implementação específica.
- **Data:** 2026-11-27

## Pendências

Registrar cada pendência quando houver informação suficiente para formular a pergunta, incluindo opções e consequências quando aplicável.

- Plataforma, edição e revisão inicial do jogo.
- Ambiente de execução e estratégia de modificação.
- Prioridades e critérios de aceitação de acessibilidade.
- Ferramentas e verificações que formarão o harness concreto.
- Estratégia de distribuição compatível com as restrições do jogo e do mod.

### D-003 — Documentação de orientação para IA somente no backup
- **Estado:** aprovada
- **Decisão:** toda a documentação de orientação para IA fica excluída das releases de distribuição e incluída somente na release/pacote de backup. A composição precisa ser conferida antes de qualquer publicação.
- **Data:** 2026-11-27


### D-004 — Avaliar RetroArch como primeiro candidato de emulação
- **Estado:** aprovada para investigação; não é decisão final de tecnologia.
- **Decisão:** iniciar a avaliação prática pelo RetroArch, conforme indicação de Anderson, sem presumir que a abordagem ou o emulador serão adotados no produto final.
- **Motivo:** oferece suporte a SNES por cores e tem documentação explícita de acessibilidade da interface e OCR de texto em imagens.
- **Limites:** não confirma compatibilidade de Final Fight 3, acessibilidade satisfatória com NVDA no ambiente do usuário, nem acesso programático aos dados internos necessários a uma camada de acessibilidade.
- **Próxima etapa:** definir a versão do jogo e preparar a avaliação no Windows, fornecendo os comandos de PowerShell um de cada vez conforme o fluxo acordado.
- **Data:** 2026-11-27


### D-005 — Lançador local do RetroArch com acessibilidade
- **Estado:** aprovada
- **Decisão:** criar um `.bat` na pasta local `C:\Users\aande\Documents\TI\programando\ff3`.
- **Comportamento:** iniciar `C:\RetroArch-Win64\retroarch.exe` com `--accessibility`, sem alterar outras configurações ou carregar jogo/conteúdo.
- **Escopo:** ferramenta local de preparo/teste; não incluir nas releases de distribuição do mod.
- **Data:** 2026-11-28
