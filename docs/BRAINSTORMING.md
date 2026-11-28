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


## Pesquisa: precedentes de acessibilidade e emulador (2026-11-27)

### Exemplos encontrados e limites da pesquisa

- Não consegui confirmar, nas fontes consultadas, um mod de acessibilidade feito especificamente para um jogo de SNES e voltado à cegueira/leitor de tela. Isso não prova que nenhum exista; significa apenas que os resultados encontrados não sustentaram esse exemplo.
- A documentação oficial do [RetroArch Accessibility Guide](https://docs.libretro.com/guides/retroarch-accessibility-guide/) descreve recursos de acessibilidade do próprio frontend: navegação falada da interface e um AI Service que captura uma imagem e pode reconhecer/falar texto do jogo. É um precedente pertinente para OCR em jogos emulados, mas não é um mod específico de SNES nem compreensão contínua da ação. A documentação alerta que OCR pode errar e exige configurar um serviço externo.
- Dois resultados que pareciam relevantes não eram SNES: [Super Bust-A-Move for color-blind people](https://www.romhacking.net/hacks/3235/) é listado para Game Boy Advance; [Rodrick Landmaker Colorblind Mod](https://www.romhacking.net/hacks/6985/) é listado para Arcade. Servem como exemplos de patches de cor para outras plataformas, não como precedentes de SNES.

### Candidato a emulador para desenvolvimento

- O [BizHawk](https://github.com/TASEmulators/BizHawk) lista SNES/Super Famicom entre os sistemas suportados, dispõe de ferramentas de depuração/memória e descreve controle programático por Lua ou C#/.NET. Isso o torna um candidato forte para experimentos que precisem consultar estado interno e automatizar testes. As [funções de Lua](https://tasvideos.org/Bizhawk/LuaFunctions) incluem leitura de domínios de memória e eventos/callbacks. Ainda falta provar que a revisão escolhida do Final Fight 3 funciona no core e identificar dados úteis do jogo.
- Há uma proposta aberta, ainda em rascunho, no projeto do BizHawk para [melhorar compatibilidade com NVDA](https://github.com/TASEmulators/BizHawk/pull/4677), descrevendo falhas de anúncios de foco nos menus e ferramentas. Isso é evidência de que a acessibilidade do frontend não deve ser presumida como resolvida. Não usar essa proposta como se já estivesse incorporada à versão estável.
- O RetroArch tem documentação explícita para leitor de tela no frontend e OCR/text-to-speech de texto capturado, portanto é candidato melhor quando a necessidade principal for interface do emulador acessível ou leitura ocasional de texto na tela. Isso não demonstra que ofereça a mesma integração programática de memória necessária para um mod consciente do estado do jogo.

### Recomendação provisória para discussão

Para **desenvolvimento e investigação**, BizHawk é o candidato mais forte a testar primeiro por causa do suporte a SNES e das APIs de memória/eventos/script. Para **uso acessível do próprio emulador**, RetroArch parece ter documentação mais clara de navegação com leitor de tela e OCR. Não há base suficiente para chamar nenhum dos dois de solução final ou garantir compatibilidade com o alvo. Antes de adotar, confirmar versão de Final Fight 3, testar o core adequado, conferir acessibilidade real no Windows com NVDA e definir se o usuário final precisará instalar/configurar o emulador.


### Direção acordada depois da pesquisa — 2026-11-27

Anderson indicou que podemos tentar o RetroArch. Fica acordado usá-lo como **primeiro candidato para investigação e teste**, sobretudo pela acessibilidade documentada do frontend e pelo OCR. Isso substitui a recomendação anterior de começar os experimentos de uso pelo BizHawk; não transforma RetroArch em escolha final do projeto e não afirma que OCR vá cobrir a acessibilidade da ação. A viabilidade de scripts/acesso a estado interno, o core adequado para Final Fight 3, a revisão do jogo e a acessibilidade prática no Windows com NVDA ainda precisam ser avaliadas. Nenhum download, instalação ou teste foi feito nesta etapa.


### Possibilidade: lançador `.bat` para iniciar o RetroArch com acessibilidade

- **Estado:** proposta para discussão; ainda não criada nem aprovada como parte do projeto.
- **Problema:** a opção `--accessibility` funcionou, mas não fica ativa ao abrir o RetroArch normalmente, então é preciso lembrar de usar o argumento em cada sessão.
- **Possibilidade:** criar um pequeno arquivo `.bat` que inicie `C:\RetroArch-Win64\retroarch.exe` com `--accessibility`, evitando redigitar o comando no PowerShell.
- **Benefício esperado:** abertura repetível com fala, sem editar `retroarch.cfg` nem depender da configuração persistente que falhou.
- **Limites:** não salva a configuração e não ativa acessibilidade ao iniciar o RetroArch por outros atalhos; só automatiza a abertura por esse lançador.
- **Pontos já decididos:** local na pasta do projeto e função única de iniciar o RetroArch com acessibilidade.
- **Avaliação:** executar o lançador e confirmar que a interface fala; fechar e abrir novamente usando o mesmo `.bat` para verificar repetibilidade.


#### Decisão do lançador local

- **Estado:** aprovado por Anderson em 2026-11-28.
- Guardar o arquivo `.bat` na pasta local do projeto `C:\Users\aande\Documents\TI\programando\ff3`, não na Área de Trabalho nem no repositório público.
- O único propósito do lançador é abrir `C:\RetroArch-Win64\retroarch.exe` com o argumento `--accessibility`; não editar configuração, carregar conteúdo ou realizar outras ações.


## Possibilidade de tecnologia de fala: Prism

- **Estado:** proposta em discussão; não selecionada nem integrada.
- Anderson sugeriu inicialmente o Prism como tecnologia para fazer o leitor falar.
- O projeto [ethindp/prism](https://github.com/ethindp/prism) se descreve como uma camada de abstração de fala/leitor de tela que oferece uma API unificada e escolhe um backend disponível, como o leitor de tela ativo ou um mecanismo de fala. O repositório documenta uma API C e C++; exige Windows 10 ou posterior no Windows e usa C++23 para o projeto nativo.
- **Distinção essencial:** Prism pode falar uma mensagem que o mod lhe enviar; ele não descobre sozinho a cena, lê o framebuffer ou entende o estado de Final Fight 3. O projeto ainda precisa obter/interpretar as informações do jogo e encaminhar mensagens ao Prism.
- **Questões técnicas abertas:** qual parte do mod enviaria texto ao Prism? A camada de implementação será nativa em C/C++ ou terá de integrar-se a outro ambiente? O uso via processo auxiliar/IPC seria necessário se a integração for em Lua? Há binding estável que sirva à arquitetura escolhida? Quais backends funcionam de fato no Windows com NVDA e qual mecanismo será usado sem leitor ativo? Como testar interrupção, fila e repetição de fala durante ação rápida?
- **Leitura inicial:** Prism é um candidato coerente para abstrair saída de fala em uma camada nativa, mas a integração depende da arquitetura do mod. Não é uma decisão de tecnologia, nem foi testado neste projeto.


## Estudo de referência: Tekken 3 Access e Tekken3-PC (2026-11-28)

### Como a solução está dividida

- [Tekken3-PC](https://github.com/Muqaddas12/Tekken3-PC) é descrito pelo próprio projeto como um port nativo x86-64 para Windows, executado sem um emulador/launcher convencional. O README diz que recompila estaticamente instruções MIPS R3000A do PlayStation para código x86-64 usando [PSXRecomp](https://github.com/mstan/psxrecomp). A distribuição roda como `Tekken3.exe` e carrega dados extraídos da imagem original do disco em arquivos soltos; o usuário precisa ter a imagem própria e executar o script de extração.
- [Tekken 3 Access](https://github.com/BlindChallengerX/Tekken3-Access) é uma camada de acessibilidade para esse port, não o emulador nem a técnica de recompilação. A instalação manda iniciar o jogo pelo `Play Tekken 3 Access.exe`; o pacote inclui `T3Access.dll` e `prism.dll`. A documentação informa que a fala passa pelo Prism para o leitor de tela (NVDA etc.) ou pela voz do Windows. O mod lê menus/estados e acrescenta áudio posicional e descrição de filmes.
- Os READMEs públicos descrevem a arquitetura e os binários, mas o repositório do mod expõe apenas `README.md`, `INSTALL.txt` e `MOD-README.txt`; portanto, não foi possível confirmar a implementação interna dos hooks nem inferir uma arquitetura de código reutilizável a partir deles.

### O que isso pode ensinar a Final Fight 3

- O precedente tem **duas camadas distintas**: um runtime/port do jogo que não exige iniciar um emulador genérico, e um mod/camada de acessibilidade que consulta informações do jogo e envia fala pelo Prism. “Executável independente” não significa jogo refeito do zero nem ausência de origem no console: o port é derivado de instruções do PS1 e exige dados extraídos da cópia local do jogo.
- O componente Prism só cobre a saída de fala; o trabalho de acessibilidade também depende de conseguir ler estado, texto, menus, personagens e eventos do jogo, além de criar sons/cues.
- Final Fight 3 é um jogo de SNES. A tecnologia PSXRecomp citada pelo Tekken3-PC recompila código do PlayStation (MIPS R3000A); não pode ser aplicada diretamente ao código SNES. Para imitar a arquitetura seria necessário encontrar ou criar um caminho de port/recompilação compatível com SNES e analisar sua viabilidade, em vez de assumir que esse projeto fornece um método pronto para nosso jogo.
- Rota distinta, já em avaliação: manter Final Fight 3 rodando em RetroArch/Snes9x e construir uma camada externa/mod que leia o estado por uma interface que ainda precisa ser escolhida. O projeto Tekken inspira separação modular e uso de Prism, mas não demonstra que um mod de SNES possa acessar estado do RetroArch do mesmo jeito.

### Estado

Referência técnica para discussão; nenhuma mudança de arquitetura ou foco foi aprovada. A arquitetura interna do Tekken 3 Access ainda não foi confirmada a partir de código-fonte público nesta inspeção.


## Possibilidade de integração: scripts externos via Network Control Interface do RetroArch

- **Estado:** possibilidade técnica identificada, ainda não testada nem aprovada como arquitetura.
- A documentação oficial do RetroArch descreve uma interface de controle de rede (NCI) por UDP. Programas/scripts externos podem enviar comandos a uma instância em execução, por exemplo consultar status, enviar controles de menu/jogo e, quando disponível, ler/escrever memória do core.
- O NCI não equivale a um ambiente de scripting embutido com callbacks em cada frame. A issue oficial de suporte a Lua (`libretro/RetroArch#6454`) permanece aberta; ela discute justamente adicionar scripting Lua integrado.
- Possível ponte: um helper externo consulta os dados do jogo via NCI e encaminha textos/sinais ao Prism. Isso poderia aproveitar o RetroArch sem injetar DLL nem desenvolver imediatamente um emulador próprio.
- **Limite crítico:** `READ_CORE_MEMORY` depende de o core fornecer um mapa de memória do sistema e descritores válidos. Ainda não verificamos se o core Snes9x instalado expõe os endereços relevantes de Final Fight 3. Mesmo com leitura disponível, seria necessário descobrir o significado dos endereços e a frequência/latência aceitáveis; a NCI não identifica automaticamente menus, personagens ou eventos do jogo.
- Outras cautelas: habilitar `network_cmd_enable` abre uma interface UDP local; confirmar bind/endereço e não expor a porta em rede pública. Um helper deve lidar com respostas/erros e evitar polling excessivo.
- **Próxima investigação proposta:** verificar, sem modificar configurações ainda, se a versão instalada documenta/aceita NCI e se Snes9x fornece memória legível; então criar um experimento mínimo autorizado.


## Pesquisa: dados de RAM e debug de Final Fight 3 já documentados

- **Estado:** pista técnica promissora; endereços ainda não validados no arquivo local/Snes9x.
- A lista de [Pro Action Replay codes para Final Fight 3 (USA)](https://almarsguides.com/retro/walkthroughs/snes/games/finalfight3/proactionreplay/) publica endereços SNES para efeitos que dependem de estado do jogo: vida ilimitada `7E0558 = 64`, vidas ilimitadas `7E0515 = 09`, invencibilidade `7E0521 = 02`, super `7E0516 = 6F` e seleção de personagem em `7E1F15` com valores para Guy/Haggar/Lucia/Dean. Esses códigos são indícios úteis de que campos relevantes foram localizados na RAM, mas são códigos de escrita para cheats, não um mapa explicativo completo; confirmar se os endereços/valores batem com o dump USA e como o core os expõe antes de usá-los para leitura.
- [GameHacking.org](https://gamehacking.org/game/42913) observa que a versão beta USA usa os mesmos endereços de memória que a versão final. Como a página é de cheats da beta, isso é uma pista comunitária, não validação independente do nosso arquivo.
- [TCRF — Final Fight 3 (SNES)](https://tcrf.net/Final_Fight_3_(SNES)) documenta um código de debug oculto e indica ROM address `FFA0` ou RAM address `1FE9` com valor `31`, seguido de Select durante a saída do logo da Capcom. A página não pôde ser aberta diretamente nesta pesquisa por bloqueio anti-bot; o trecho aparece nos resultados de busca, então tratar como referência a confirmar.
- [Final Fight 3: Debug Edition](https://www.romhacking.net/hacks/9225/) confirma um patch para a versão USA que torna acessíveis recursos de debug/seleção de estágio. A página identifica a revisão-base como No-Intro Final Fight 3 (USA), SHA-1 `09D542FBB06DCAFEC26602BDC626BCDAF56B23CB`, CRC32 `A916E708`. Isso demonstra conhecimento de ferramentas/rotinas internas da edição USA, mas não fornece por si um mapa de estado em RAM.
- **Implicação para a NCI:** a existência pública de endereços torna plausível experimentar `READ_CORE_MEMORY`, em vez de começar sem pistas. Ainda falta confirmar no RetroArch/Snes9x se o mapa do core permite ler endereços SNES da forma necessária e se a semântica e o timing são suficientes.
- **Plano de validação futura:** começar por um campo simples e observável, por exemplo vida do jogador; comparar leituras durante estados conhecidos sem escrever/alterar RAM; mapear endereços e bytes observados, região/revisão, core/versão e resultado. Depois investigar coordenadas, personagem, modo, menu e inimigos apenas se houver benefício e evidência.
- A existência de endereços de cheat não implica que todos os dados úteis estejam documentados publicamente ou que os códigos funcionem com a cópia local sem confirmação.
