# Brainstorming — Final Fight 3 Access

## Propósito

Este documento é um espaço de exploração de possibilidades para o mod. Ideias registradas aqui são material de discussão: **não constituem decisões aprovadas, requisitos, promessas de implementação nem autorização para mudar o rumo do projeto**.

As propostas devem ser discutidas com Anderson. Se uma alternativa parecer mais eficaz, apresentar os motivos e aguardar a decisão dele antes de adotá-la. Quando uma decisão for aprovada, registrá-la também em `DECISIONS.md`, com a justificativa e o escopo acordados.

## Como registrar uma possibilidade

Para cada ideia ou grupo relacionado, preencher o que já se souber; deixar os demais campos explicitamente em aberto, sem completar por suposição.

- **ID e título:**
- **Estado:** ideia / em discussão / aprovada / rejeitada / arquivada
- **Problema ou oportunidade:**
- **Possibilidade proposta:**
- **Benefício esperado:**
- **Limitações, riscos ou custos:**
- **Dependências e perguntas técnicas:**
- **Alternativas consideradas:**
- **Como poderíamos avaliar:**
- **Discussão e conclusão:**

## Áreas para explorar

Os tópicos abaixo são apenas categorias para organizar a conversa; não indicam que o projeto adotará essas soluções.

### Experiência e barreiras de acessibilidade

Sem propostas registradas ainda.

### Menus, seleção e navegação

Sem propostas registradas ainda.

### Informações e feedback durante as lutas

Sem propostas registradas ainda.

### Áudio, fala e sinais sonoros

Sem propostas registradas ainda.

### Controles, cooperação e configurações

Sem propostas registradas ainda.

### Abordagem técnica, ferramentas e distribuição

Sem propostas registradas ainda.

## Relação com os outros documentos

- **Este brainstorming:** possibilidades abertas e argumentos para discussão.
- **`ACCESSIBILITY_SCOPE.md`:** escopo e requisitos em descoberta; atualizar conforme decisões forem discutidas e aprovadas.
- **`TECHNICAL_RECON.md`:** fatos técnicos, hipóteses e perguntas de investigação.
- **`DECISIONS.md`:** decisões explicitamente aprovadas ou rejeitadas e seu contexto.
- **`DEVLOG.md`:** histórico do que foi feito, testado, verificado ou falhou. Ideias não implementadas não devem ser descritas como trabalho realizado.


## Possibilidade em discussão: emulador, análise de imagem ou port para Windows

- **Estado:** em discussão; nenhuma rota foi aprovada.
- **Pergunta:** para criar uma experiência acessível em Windows, é mais viável operar por scripts integrados a um emulador, analisar/transformar a imagem apresentada pelo jogo, ou desenvolver um port?
- **Leitura preliminar:** um emulador que exponha scripts, memória e eventos parece a opção mais prática para um primeiro protótipo. Por exemplo, a documentação de scripting do [BizHawk](https://tasvideos.org/Bizhawk/LuaFunctions) descreve APIs Lua para domínios de memória e callbacks/eventos. Isso apenas comprova capacidades gerais do emulador; não comprova compatibilidade com a edição de Final Fight 3 que será escolhida nem que haja um mapa de memória disponível.
- **Scripts baseados em imagem:** podem observar a saída visual e talvez desenhar uma camada auxiliar, mas precisam reconhecer estados a partir de pixels. Animações, efeitos, fundos, transições e variações de resolução podem tornar a interpretação frágil. Transformar a imagem por si só não equivale a um port do jogo.
- **Port para Windows:** seria uma intervenção muito maior, com necessidade de recriar ou adaptar comportamento, renderização, áudio, controles e conteúdo. Não deve ser tratado como sinônimo de adicionar uma camada de acessibilidade sobre o jogo emulado.
- **Possível caminho de exploração, ainda não decidido:** testar uma camada de acessibilidade sobre emulador; preferir dados de memória/eventos se existirem e forem confiáveis; considerar visão computacional como alternativa ou complemento caso os dados internos não sejam acessíveis; só comparar com um port depois de esclarecer o objetivo e o custo.
- **Perguntas em aberto:** qual versão/plataforma do jogo é o alvo? Qual emulador atende aos requisitos de uso e acessibilidade? A informação necessária pode ser obtida pela memória do jogo, por eventos do emulador ou somente pela imagem? O resultado desejado é um mod carregado no emulador ou um aplicativo Windows independente?
- **Próximo passo de discussão:** esclarecer o alvo e quais informações acessíveis são essenciais antes de escolher ferramenta ou iniciar um experimento.
