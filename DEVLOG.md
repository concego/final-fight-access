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


## 2026-11-27 — Tentativas que falharam e como foram resolvidas

### Conexão pelo servidor MCP remoto do GitHub
- **Objetivo:** acessar operações do GitHub por MCP.
- **Tentativa:** adicionar o servidor MCP remoto oficial do GitHub.
- **Resultado:** o servidor recusou o cliente OAuth do Zapia; nenhuma conexão foi adicionada.
- **Contorno:** foi usada a credencial GitHub já disponível para a API REST, que permitiu criar o repositório e gravar os arquivos.
- **Evitar repetir:** não tentar adicionar novamente esse servidor como cliente OAuth do Zapia sem uma mudança concreta de compatibilidade/autorização. Usar a rota REST autenticada que já funcionou para este repositório.

### Primeiro envio de documentação pela API de conteúdo do GitHub
- **Objetivo:** inserir o README e os documentos no repositório.
- **Tentativa:** enviar o README existente sem o SHA atual, e os outros arquivos usando nomes de arquivos de payload que não correspondiam aos caminhos lidos.
- **Resultado:** a API rejeitou o README porque faltava `sha` para atualizar um arquivo existente; as demais chamadas foram rejeitadas por corpo inválido.
- **Correção:** consultar o conteúdo existente para obter o SHA do README; conferir os nomes reais dos arquivos JSON de payload; então enviar cada arquivo pelo caminho correto. O README e todos os documentos esperados apareceram na listagem da API.
- **Evitar repetir:** antes de atualizar um caminho existente pela Contents API, buscar e incluir seu SHA atual; confirmar caminho e arquivo de payload antes do PUT.

### Regra de prevenção registrada
- Tentativas malsucedidas devem ficar anotadas com contexto e resultado, sem credenciais. Consultar esses registros antes de repetir procedimento; uma repetição exige correção concreta ou hipótese alterada.
- Nenhuma falha de build, teste ou execução do jogo foi registrada até esta data; esses testes ainda não começaram.


## 2026-11-27 — Documento de brainstorming

### Feito
- Criado `docs/BRAINSTORMING.md` como espaço separado para discutir possibilidades antes de validar decisões.
- O documento distingue ideias em discussão de decisões aprovadas e orienta que decisões aprovadas sejam registradas em `DECISIONS.md`.
- Incluído link para o documento no README.

### Verificação
- O README e o devlog foram lidos pela API antes da atualização para preservar o conteúdo existente.
- A confirmação final da presença dos três arquivos será feita após os envios.

### Não feito
- Nenhuma possibilidade de design ou técnica foi aprovada ou adotada nesta etapa; as categorias estão abertas e sem propostas preenchidas.


## 2026-11-27 — README voltado a quem usará o mod

### Feito
- Reescrito o README para apresentar o projeto ao público usuário: objetivo, estado, funcionamento esperado em termos gerais, tecnologias, disponibilidade, instalação futura e aviso de distribuição.
- Tecnologias, funcionalidades específicas e procedimento de instalação são identificados como ainda não definidos, pois não houve implementação nem escolha técnica.

### Verificação
- O README e o devlog foram consultados pela API antes da atualização para preservar o registro existente.
- A confirmação da nova versão será feita pela resposta de atualização do GitHub.

### Não feito
- Não foram definidas tecnologias, nem prometidos recursos específicos.
- Não há release ou instrução de instalação, pois não há versão executável.


## 2026-11-27 — Comparação inicial das rotas de implementação

### Análise registrada
- Anderson levantou a comparação entre scripts que manipulam/analisam a imagem para uma experiência tipo port Windows e operar sobre um emulador.
- A documentação de scripting do BizHawk (TASVideos) foi consultada como exemplo: documenta Lua e APIs para domínios de memória e callbacks/eventos. Isso não confirma compatibilidade do jogo, da revisão ou do emulador com o projeto.
- A comparação foi registrada no brainstorming como questão aberta: emulador com integração por scripts tende a ser o ponto de partida mais prático para prototipagem; análise de pixels pode ser frágil; port independente é um escopo substancialmente maior.

### Estado e limites
- Nenhuma rota, plataforma, emulador ou tecnologia foi escolhida ou aprovada.
- Nenhum experimento, script ou teste foi feito.
- Não houve conclusão específica sobre Final Fight 3 além da necessidade de primeiro definir versão e verificar quais dados o ambiente escolhido expõe.


## 2026-11-27 — Pesquisa de mods de acessibilidade SNES e emuladores

### Fontes e achados
- Consultada a documentação oficial do RetroArch sobre acessibilidade: frontend com interface falada e serviço OCR/TTS que trabalha sobre captura de tela; a própria documentação registra limitações de OCR e configuração de serviço.
- Consultado o repositório oficial do BizHawk: lista suporte SNES/Super Famicom, ferramentas de depuração/memória e controle programático por Lua ou C#/.NET. Consultada também a referência Lua do BizHawk, que documenta domínios de memória e callbacks/eventos.
- Consultado o PR do BizHawk sobre NVDA: está aberto e em rascunho, propondo melhorias de acessibilidade da interface. Não é recurso confirmado na release estável.
- Dois mods de daltonismo encontrados foram checados e excluídos como exemplos de SNES: o patch Super Bust-A-Move é para GBA; Rodrick Landmaker é para Arcade.
- Não foi possível confirmar um mod específico de SNES para cegueira/leitor de tela entre os resultados consultados. Isso não prova inexistência.

### Conclusão preliminar, não decisão
- BizHawk parece candidato para desenvolvimento de uma camada baseada em estado interno (memória/eventos/script), mas suporte específico ao jogo e acessibilidade NVDA ainda precisam ser testados.
- RetroArch tem a evidência documental mais clara de interface acessível e OCR de texto por imagem, mas isso é recurso do frontend e não equivale a mod específico do jogo nem garante leitura da ação.
- Nenhum emulador ou abordagem foi aprovado, instalado ou testado nesta etapa.


## 2026-11-27 — RetroArch escolhido para primeira avaliação

### Decisão autorizada
- Anderson concordou em tentar o RetroArch. Registrado como primeiro candidato para investigação e teste, não como escolha final de tecnologia nem como promessa de que OCR resolva as necessidades do mod.
- A decisão anterior que favorecia BizHawk como primeiro candidato para investigação fica superada para esta etapa; BizHawk permanece opção comparativa se a necessidade de acesso a memória/eventos surgir.

### Estado de execução
- Nenhum download, instalação, configuração, script ou teste foi feito ainda.
- Ainda precisam ser definidas a versão/revisão de Final Fight 3 e as condições do teste no Windows com NVDA.
- Quando começarmos o preparo do ambiente, os comandos serão fornecidos para execução no PowerShell, um por mensagem, aguardando a saída de cada passo.


## 2026-11-27 — Verificação do RetroArch no PATH do Windows

### Comando executado pelo usuário
`Get-Command retroarch.exe -ErrorAction SilentlyContinue | Select-Object -ExpandProperty Source`

### Resultado observado
- A saída foi vazia. Isso indica apenas que o PowerShell não localizou `retroarch.exe` pelo PATH/comando disponível nessa sessão. Não comprova que o programa não esteja instalado em outro diretório.
- Próxima verificação: conferir alguns diretórios comuns de instalação antes de concluir que é necessário instalar ou configurar o aplicativo.


### Esclarecimento do usuário sobre a instalação
- Anderson confirmou que não tem o RetroArch instalado no computador. A busca anterior pelo PATH, portanto, não deve ser tratada como falha do procedimento nem repetida como se pudesse confirmar a instalação.
- Próxima etapa potencial: instalar pelo canal oficial, mas requer autorização explícita antes de fornecer/executar instrução que altere o ambiente.


## 2026-11-27 — Fonte oficial e próximo passo para obter RetroArch

### Verificação da fonte
- A documentação oficial do Libretro para instalação no Windows recomenda a versão estável como distribuição principal e descreve-a como instalador autoextraível/portável.
- A página oficial de distribuição lista `RetroArch-Win64-setup.exe` na pasta Windows x86_64 da versão estável 1.22.2. Também lista `RetroArch.7z`; para uma instalação nova, foi escolhido o instalador oficial, sem executar nem baixar ainda.
- Fonte: https://docs.libretro.com/guides/install-windows/ e https://buildbot.libretro.com/stable/1.22.2/windows/x86_64/

### Próxima etapa autorizada
- Anderson autorizou receber o comando para preparar a instalação. O primeiro passo será baixar o instalador oficial para a pasta Downloads. A instalação em si só será iniciada em uma etapa posterior, depois de confirmar que o download terminou.
- Nenhum arquivo foi baixado ou executado nesta etapa.


### Download do instalador confirmado pelo usuário
- Anderson informou que baixou o instalador do RetroArch.
- O arquivo ainda não foi conferido pelo PowerShell nem executado; a próxima verificação orientada é conferir existência e tamanho em Downloads antes de iniciar instalação.


### Instalação do RetroArch confirmada pelo usuário
- Anderson informou que o RetroArch foi baixado e instalado.
- Ainda não foi confirmado por comando o caminho instalado nem houve teste de inicialização, carregamento de core/conteúdo ou acessibilidade com NVDA.
- Próximo passo: consultar a entrada de desinstalação do Windows para localizar o programa sem presumir diretório.


### Caminho instalado confirmado por captura do PowerShell
- Anderson enviou uma captura mostrando a entrada de desinstalação `RetroArch` e `DisplayIcon` em `C:\RetroArch-Win64\retroarch.exe`.
- Registro do Windows confirma o executável instalado nesse caminho. Ainda não houve confirmação de inicialização nem teste de acessibilidade/fala.
- Próximo passo: iniciar o executável e observar se o RetroArch abre; depois avaliar navegação com NVDA.


## 2026-11-28 — Configuração inicial de acessibilidade do RetroArch

### Documentação consultada
- Consultado o guia oficial de acessibilidade do RetroArch: https://docs.libretro.com/guides/retroarch-accessibility-guide/
- O guia indica que a acessibilidade do frontend pode ser habilitada por uma sequência de teclas e persistida com Save Configuration on Exit. Também alerta que versões mais novas usam Ozone por padrão e que o guia assume o menu XMB.
- O serviço OCR/AI é um recurso separado e opcional; opera sobre capturas de tela, pode errar e exige configurar um serviço externo. Não é necessário para habilitar a fala da interface.

### Estado
- Nenhuma configuração foi alterada nem a sequência foi executada nesta etapa. O usuário ainda não confirmou se o RetroArch iniciou.


## 2026-11-28 — Falha ao habilitar fala pelo menu visual do RetroArch

### Procedimento tentado
- Com RetroArch aberto, foi indicada a sequência do guia oficial: Left, Down, Enter, Up sete vezes, Enter duas vezes (ou Enter e Right).
- Anderson relatou que Alt, clique direito e setas não produziram resposta e o NVDA não anunciou a interface.
- A captura enviada mostra RetroArch aberto no menu Ozone, com a área principal e a barra File / Command / Window.

### Avaliação e correção de rumo
- O procedimento não funcionou neste ambiente e não deve ser repetido sem mudança concreta. O guia oficial reconhece que versões recentes usam Ozone por padrão, enquanto sua navegação descrita pressupõe XMB; a sequência não foi confirmada para esta interface/instalação.
- Fonte alternativa consultada: um guia da comunidade para usuários cegos descreve iniciar `retroarch.exe` com o argumento `--accessibility`. Usaremos esse método como próxima tentativa, sem afirmar ainda que foi testado na versão instalada.
- O comando seguinte deve fechar a instância atualmente aberta de RetroArch; depois, em passo separado, iniciar o executável com a opção de acessibilidade. Nenhuma alteração de configuração foi salva até aqui.


### Correção do procedimento de fechamento da janela
- Anderson apontou que bastava usar `Alt+F4` para fechar o RetroArch. A sugestão anterior de `Stop-Process` foi desnecessária; preferir o atalho normal da janela quando o programa responde.
- Não há confirmação de que `Stop-Process` tenha sido executado.
- Próximo passo previsto: abrir o RetroArch com `--accessibility` pela CLI, conforme a alternativa documentada, e observar se a fala é iniciada.


### Teste bem-sucedido da acessibilidade do RetroArch por linha de comando
- Anderson executou `C:\RetroArch-Win64\retroarch.exe --accessibility` e informou que funcionou; a fala foi ativada e ele gostou da experiência.
- **Validação:** confirmação manual do usuário de que o recurso funcionou.
- O argumento foi usado no lançamento; ainda não se confirmou que a opção Accessibility Enable foi salva para inicializações normais. Nenhuma configuração persistente foi alterada nesta etapa.
- Próximo passo possível: salvar a acessibilidade nas configurações do RetroArch para que fique ativa sem precisar passar o argumento em cada abertura.


### Tentativa de salvar a acessibilidade — navegação não concluída
- **Objetivo:** salvar a opção de acessibilidade para que permaneça ativa em futuras inicializações.
- **Procedimento tentado:** com RetroArch aberto pelo argumento `--accessibility`, foi sugerido pressionar seta para a direita para entrar em Settings.
- **Resultado relatado por Anderson:** não foi possível navegar para a direita; ele acabou entrando em outra configuração e, ao tentar voltar, fechou o RetroArch. A reabertura/uso confirmou que a acessibilidade havia ficado ativa somente naquela sessão.
- **Falha:** a orientação de navegação não estava suficientemente ancorada nas falas efetivamente ouvidas nem na estrutura do menu apresentado. Não repetir a sequência presumida de navegação sem confirmar foco/menu e instruções da versão instalada.
- **Estado atual:** RetroArch foi fechado; persistência da opção não está configurada. A inicialização com `--accessibility` permanece o único procedimento confirmado.
- **Próxima abordagem:** verificar a forma suportada de persistir `accessibility_enable` no arquivo de configuração ou obter a sequência exata para a versão atual antes de orientar novos comandos/teclas.


### Arquivo de configuração do RetroArch localizado
- A captura do PowerShell mostra `C:\RetroArch-Win64\retroarch.cfg` como resultado da busca por `retroarch.cfg`.
- Localização confirmada; ainda não foi lido nem alterado o valor de acessibilidade.
- Próximo passo: ler somente a linha `accessibility_enable` para decidir a correção mínima, se necessária.


### Valor atual da acessibilidade encontrado no arquivo de configuração
- A captura do PowerShell mostra `C:\RetroArch-Win64\retroarch.cfg:1:accessibility_enable = "false"`.
- Isso explica por que a acessibilidade não permaneceu ativa após fechar o programa.
- Próximo procedimento: criar um backup do arquivo antes de alterar somente esse valor para `true`; fazer e conferir uma etapa por vez. O RetroArch estava fechado após a tentativa anterior, segundo o relato do usuário.


### Backup do arquivo de configuração dispensado pelo usuário
- Anderson indicou que não é necessário criar uma cópia de `retroarch.cfg`; se houver problema, prefere reinstalar o RetroArch.
- O comando de cópia proposto não foi executado segundo o relato recebido. Não insistir em backup para esta alteração simples.
- Próximo passo autorizado pelo contexto da tarefa: alterar somente `accessibility_enable = "false"` para `accessibility_enable = "true"`, com verificação de que há exatamente uma linha correspondente.


### Falha de sintaxe no comando para alterar accessibility_enable
- **Comando/procedimento:** comando PowerShell de uma linha que tentava usar regex e expressões escapadas para trocar `accessibility_enable` de `false` para `true`.
- **Resultado observado na captura:** erros `ParserError`, incluindo token `)` inesperado, argumento ausente e parênteses de fechamento ausentes.
- **Conclusão:** a sintaxe e o escaping do comando fornecido estavam incorretos para PowerShell; a alteração não foi aplicada. Não repetir esse comando.
- **Correção planejada:** usar um padrão regex em string literal com aspas simples, conferir exatamente uma correspondência antes de escrever e substituir o texto da linha identificada; não usar escaping de aspas duplas como se fosse sintaxe de outra shell.
- **Estado do arquivo:** permanece sem alteração confirmada; verificar resultado depois do novo comando.


### Segunda falha de sintaxe no comando para accessibility_enable
- **Procedimento tentado:** segunda versão de uma linha PowerShell com regex e chamadas .NET.
- **Resultado observado na captura:** novos erros `ParserError`, com parênteses inesperados/ausentes e argumento ausente; o texto de erro mostra barras invertidas junto a partes da sintaxe.
- **Conclusão:** o comando entregue continuou inadequado para copiar/executar no PowerShell; a alteração não foi aplicada. Não repetir versões com regex/escaping para esta tarefa.
- **Próxima correção:** simplificar para `.Replace()` sobre o texto literal exato `accessibility_enable = "false"`, sem regex, e verificar o resultado em etapa separada.


### Terceira falha ao alterar accessibility_enable — comandos chegam com caracteres corrompidos
- **Tentativa:** comando PowerShell com `Get-Content -Raw`, `.Contains()`, `.Replace()` e `Set-Content`, sem regex.
- **Resultado observado na captura:** `ParserError` persiste. A linha que o PowerShell apresenta contém barras invertidas diante de parênteses, por exemplo `\(\$p -Raw; \)` e `\(\$c.Contains\(\$old\)\)`, além de tokens inesperados `)` e `\` e parênteses de fechamento ausentes.
- **Diagnóstico:** isso não é explicado apenas por erro de sintaxe do comando-fonte; o texto foi transformado/escapado antes ou durante a cópia/entrada no PowerShell. As três abordagens fornecidas falharam, e a mudança do arquivo não foi confirmada. Não continuar iterando comandos longos de uma linha nem repetir as mesmas famílias de sintaxe.
- **Correção de processo:** interromper tentativas de escrita. Primeiro comparar o texto exato apresentado no PowerShell com o comando enviado e identificar como os caracteres foram alterados. Só propor nova tentativa depois de explicar a causa e validar a sintaxe; preferir um procedimento mais simples e em etapas se autorizado por Anderson.
- **Estado atual:** `accessibility_enable` continua sem confirmação de alteração; a ativação por `--accessibility` funcionou apenas naquela sessão.


### Esclarecimento sobre o formato de comandos PowerShell
- Anderson esclareceu que, quando uma etapa contém várias instruções PowerShell, elas devem ficar na mesma linha física e ser separadas por ponto e vírgula (`;`).
- Seguir esse formato ao fornecer comandos PowerShell. Continuar enviando um passo por mensagem e aguardar o resultado antes do próximo passo.
- Essa convenção foi registrada; ela não explica, por si só, os ParserErrors anteriores. A causa exata de os comandos terem falhado continua em aberto e nenhum novo comando de alteração foi enviado.


### Evidência adicional da causa dos ParserErrors — 2026-11-28
- A captura enviada às 02:06 mostra que o texto efetivamente executado contém barras invertidas antes de parênteses, incluindo trechos como `\($p -Raw; \)` e `\(\$c.Contains(\$old)\)`.
- O PowerShell então reporta `Token ')' inesperado`, expressão ausente após `-not`, token `\` inesperado, parênteses de fechamento ausentes e argumento ausente. A configuração não foi alterada.
- A captura confirma uma divergência entre o comando pretendido e o texto que chegou à CLI: os escapes `\(` e `\)` não pertencem à sintaxe PowerShell. Esta é a causa imediata demonstrada pelas evidências; ainda não está determinado em qual etapa as barras foram introduzidas.
- Não enviar outra variante longa de comando nem repetir a escrita. Primeiro comparar o texto literal apresentado/copiado com a mensagem original e eliminar a origem da transformação; qualquer retomada deve partir de um método cuja entrada literal possa ser conferida sem ambiguidades.


### Correção do diagnóstico das falhas PowerShell — responsabilidade pelo comando enviado
- Anderson esclareceu que apenas copiou e colou exatamente os comandos que eu forneci.
- Corrijo o registro anterior: não há evidência de que Anderson tenha alterado o texto, e não devo atribuir a ele nem à cópia a introdução das barras invertidas. A captura mostra o texto que chegou ao PowerShell; a causa de ele conter escapes indevidos não foi determinada.
- A responsabilidade pelas tentativas repetidas e pelos comandos inadequados é minha: eu deveria ter validado cuidadosamente a sintaxe e analisado a primeira falha antes de enviar outra tentativa.
- O arquivo de configuração continua sem alteração confirmada. Nenhum novo comando será solicitado nesta etapa. Antes de retomar, revisar a mensagem efetivamente entregue e determinar como evitar novos escapes; então explicar o procedimento e fornecer um único comando PowerShell validado, se Anderson quiser continuar.


### Caminho provisório para continuar sem editar a configuração
- Para não bloquear o trabalho nas falhas repetidas de edição de `retroarch.cfg`, fica registrado como alternativa usar o método já confirmado manualmente: iniciar `C:\RetroArch-Win64\retroarch.exe` com `--accessibility` em cada sessão de teste.
- A fala funcionou com esse argumento, conforme validação anterior de Anderson.
- Persistir a opção no arquivo fica adiado; não é requisito para prosseguir com a avaliação do emulador nesta etapa. O arquivo segue sem alteração confirmada.
- Para retomar uma sessão acessível, usar o mesmo comando já testado; não repetir os comandos de escrita com ParserError.


### Estado do menu acessível do RetroArch — captura do usuário
- A captura mostra RetroArch 1.22.2 em português, no menu principal Ozone, iniciado com acessibilidade.
- O item atualmente selecionado no painel de ações é `Sair`; a barra inferior mostra `1.22.2 - Sem núcleo`.
- A descrição do item `Sair` indica: `"Salvar configuração ao sair" está ativado.`
- Isso confirma que a opção geral de salvar configurações ao sair está ativa nesta sessão. Não confirma, por si só, que `accessibility_enable` esteja salvo como verdadeiro nem que a fala persista após fechar/reabrir.
- O usuário já havia relatado que a tentativa anterior com setas o levou a outra configuração e o programa foi fechado. Não presumir direção/teclas sem confirmação pelo feedback falado da interface.


### Teste de persistência da acessibilidade — falhou
- **Procedimento:** na sessão acessível do RetroArch, com `Sair` selecionado e a descrição indicando que `Salvar configuração ao sair` está ativado, Anderson saiu pelo menu e reabriu o programa normalmente.
- **Resultado relatado:** o RetroArch reabriu sem fala/acessibilidade. Portanto, a acessibilidade não ficou ativa para inicialização normal.
- **Correção de diagnóstico:** o indicador `Salvar configuração ao sair` apenas confirma a opção geral de salvar alterações de configuração; não comprova que `accessibility_enable` tenha sido habilitado ou persistido. A recomendação de que sair pelo menu salvaria e resolveria a fala estava errada.
- **Estado:** edição do arquivo de configuração permanece sem sucesso; `accessibility_enable` não foi confirmado como `true`. O método por argumento `--accessibility` continua sendo o único validado.
- **Evitar repetição:** não repetir a sequência de fechar e abrir normalmente esperando que a fala persista, nem inferir persistência apenas pelo rótulo de salvamento. Próximo retorno à sessão acessível deve usar o argumento já testado; qualquer configuração persistente deve ser identificada e validada separadamente antes de orientar ação.


## 2026-11-28 — Proposta de lançador `.bat`

- Anderson sugeriu criar um `.bat` para abrir o RetroArch com `--accessibility` em cada sessão.
- A proposta evita redigitar o comando e contorna a falta de persistência sem modificar o arquivo de configuração.
- Registrada no brainstorming como proposta, não como decisão aprovada. Nenhum `.bat` foi criado; local e formato de uso permanecem pendentes.


## 2026-11-28 — Decisão e criação local planejada do lançador

### Decisão de Anderson
- O `.bat` ficará na pasta local do projeto `C:\Users\aande\Documents\TI\programando\ff3`.
- O arquivo servirá somente para abrir `C:\RetroArch-Win64\retroarch.exe` com o argumento `--accessibility`; não é necessário tornar a configuração persistente.
- O lançador é local para preparo/testes e não deve ser incluído em releases de distribuição.

### Próximo passo
- Fornecer um único comando PowerShell para criar o lançador, evitando sobrescrever um arquivo de mesmo nome. A criação ainda não foi confirmada pelo usuário.


### Lançador `.bat` validado pelo usuário
- Anderson confirmou que a criação/uso do lançador foi bem-sucedida: “Bingo! Agora temos um jeito fácil e rápido de fazer quando precisar”.
- O procedimento aprovado cria `C:\Users\aande\Documents\TI\programando\ff3\abrir-retroarch-acessivel.bat`, que apenas inicia `C:\RetroArch-Win64\retroarch.exe --accessibility`.
- **Resultado:** caminho rápido para abrir o RetroArch com fala em futuras sessões, sem editar `retroarch.cfg`. A persistência global da configuração continua desnecessária para o fluxo atual.


## 2026-11-28 — Investigação da extensão `.sfc`

- Anderson relatou que o RetroArch aparentemente não aceita `Final Fight 3 (USA).sfc`.
- A documentação oficial do core Snes9x lista `.sfc` entre as extensões suportadas, junto com `.smc`, `.swc`, `.fig`, `.bs` e `.st`: https://docs.libretro.com/library/snes9x/
- Portanto, `.sfc` é uma extensão compatível; o nome `Final Fight 3 (USA).sfc` não demonstra por si só uma incompatibilidade. O RetroArch precisa de um core carregado; a hipótese a verificar é se o core Snes9x está instalado/selecionado ou qual mensagem foi anunciada ao tentar abrir o arquivo.
- Ainda não foi confirmado se o core está instalado, nem se o arquivo foi efetivamente recusado ou se faltou associar um core. Nenhuma ROM foi aberta por Zapia.


### Hipótese: core Snes9x ausente e filtro de conteúdo
- Anderson observou que o filtro de arquivos do RetroArch não mostra `Final Fight 3 (USA).sfc` e sugeriu instalar o módulo/core de SNES.
- A documentação oficial confirma que o RetroArch precisa de cores para executar conteúdo e instrui instalá-los em Online Updater > Core Downloader; a documentação do core Snes9x lista `.sfc` como extensão suportada.
- Isso torna a instalação do Snes9x o próximo teste mais direto. Ainda não foi confirmado se o core está ausente, e não houve tentativa de carregamento após instalar o core.
- Nenhuma configuração ou arquivo do jogo foi alterado nesta etapa.


### Final Fight 3 abriu com o core Snes9x
- Anderson informou que, após selecionar/instalar o core Nintendo – SNES / Famicom (Snes9x), o jogo abriu corretamente no RetroArch.
- **Validação manual:** sucesso relatado pelo usuário para a abertura do jogo no emulador.
- Isso confirma o fluxo básico de abertura; não valida ainda a versão/revisão por hash, o harness, qualquer mod ou recurso de acessibilidade dentro do jogo.


## 2026-11-28 — Marco de base validado para começar

### Correção de enquadramento
- A formulação anterior de que a abertura do jogo “não valida ainda a versão/revisão” foi cautelosa demais e minimizou o que o teste demonstrou. Anderson apontou corretamente que já há uma base prática para começar: a cópia local do jogo abre, o RetroArch funciona com acessibilidade quando iniciado pelo lançador/argumento, e o core Snes9x executa Final Fight 3.
- **Estado validado pelo usuário:** jogo inicializa e roda no ambiente atual; frontend acessível durante a sessão iniciada com `--accessibility`; caminho de lançamento repetível disponível via `.bat`; core Snes9x selecionado.
- A ausência de hash/revisão independente não invalida esse teste nem impede começar o planejamento e os primeiros experimentos. Identificação mais precisa da revisão pode ser necessária depois para compatibilidade de patches e reprodução rigorosa; é refinamento técnico futuro, não condição para reconhecer a base atual.
- Ainda não há mod nem recurso de acessibilidade dentro do jogo implementado/testado. Esse limite não reduz a validação do ambiente e da execução do jogo.


## 2026-11-28 — Prism proposto para saída de fala

- Anderson sugeriu Prism como tecnologia inicial para fazer o leitor falar.
- Consultado o repositório oficial [ethindp/prism](https://github.com/ethindp/prism): apresenta-se como uma API unificada de abstração para fala/leitores de tela, com API C e C++ e seleção de backend disponível; requer Windows 10+ no Windows e usa C++23 no projeto nativo.
- Distinção anotada: Prism fala mensagens fornecidas pelo mod, mas não reconhece nem interpreta sozinho a imagem ou o estado do jogo. É preciso definir primeiro como obter dados de Final Fight 3 e como a camada correspondente chamará Prism.
- Registrado como candidato em discussão, sem aprovação, instalação, build ou teste.


## 2026-11-28 — Análise de Tekken 3 Access como referência arquitetural

### Repositórios consultados
- [BlindChallengerX/Tekken3-Access](https://github.com/BlindChallengerX/Tekken3-Access): README de usuário, instalação e documentação completa do mod. Apresenta o mod como suporte de leitor de tela para o port Tekken3-PC; informa `T3Access.dll`, `prism.dll`, launcher próprio e fala via Prism para NVDA/outros leitores ou voz do Windows.
- [Muqaddas12/Tekken3-PC](https://github.com/Muqaddas12/Tekken3-PC): README descreve port Windows x86-64 sem emulador convencional, recompilando estaticamente instruções MIPS R3000A de PS1 com PSXRecomp. Requer uma imagem própria do jogo para extrair assets a arquivos de dados soltos; o repositório apresenta um executável distribuído.
- A árvore pública do repositório Tekken3-Access contém documentação de usuário/instalação, sem fontes visíveis; assim, não se verificou o mecanismo interno de integração do mod ou os hooks usados.

### Conclusão para comparação
- O usuário descreveu corretamente a execução do Tekken como independente de um emulador genérico: é um port nativo recompilado para Windows. O mod de acessibilidade é uma camada separada em cima desse port, usando Prism para fala e sinais sonoros adicionais.
- Isso não é simplesmente um `.cfg` nem uma camada genérica do RetroArch. A vantagem potencial é poder integrar com estado e eventos do port, mas essa integração depende de APIs/hooks específicos.
- PSXRecomp trata o ISA/processador PS1 MIPS e não é diretamente reutilizável para Final Fight 3 de SNES. Um port/recompilador de SNES seria uma rota técnica diferente e de escopo maior, sem decisão tomada.
- A base RetroArch/Snes9x permanece validada; esta pesquisa não altera a direção atualmente acordada. Prism segue candidato de saída de fala e o método de obter dados do jogo segue pendente.


## 2026-11-28 — Scripting e interface de controle do RetroArch

### Fontes consultadas
- Documentação oficial da [Network Control Interface](https://docs.libretro.com/development/retroarch/network-control-interface/): interface UDP para controlar uma instância em execução; documenta comandos de status, navegação/controles e `READ_CORE_MEMORY`/`WRITE_CORE_MEMORY`, que dependem do mapa de memória do core.
- Issue oficial [Lua Scripting Support #6454](https://github.com/libretro/RetroArch/issues/6454): permanece aberta (verificado via GitHub API em 2026-11-28), portanto scripting Lua integrado não deve ser tratado como recurso pronto e estável do frontend. Há progresso experimental/discussão, mas não é a mesma coisa que suporte oficial consolidado.

### Conclusão para o projeto
- RetroArch permite interação por scripts/programas externos via NCI, mas isso é uma interface UDP de comandos, não scripting geral embutido executado a cada frame.
- Pode ser uma ponte para um helper consultar estado e falar via Prism. A utilidade depende de o Snes9x expor mapa de memória/endereço do jogo; isso ainda não foi testado.
- Nenhuma configuração NCI foi ativada, nenhum helper foi criado e nenhum acesso à memória do jogo foi testado nesta etapa.


## 2026-11-28 — Pistas públicas de endereços de RAM/debug encontradas

### Fontes consultadas
- [Almar's Guides — Pro Action Replay Codes](https://almarsguides.com/retro/walkthroughs/snes/games/finalfight3/proactionreplay/) lista códigos para Final Fight 3 USA com endereços como `7E0558` (vida), `7E0515` (vidas), `7E0521` (invencibilidade), `7E0516` (super) e `7E1F15` (personagem). São códigos de cheat publicados, úteis como pistas de variáveis em RAM, mas não mapa técnico completo.
- [GameHacking.org — Final Fight 3 USA Beta](https://gamehacking.org/game/42913) declara que a beta usa os mesmos endereços de memória da versão final. Evidência comunitária ainda sujeita a validação.
- [TCRF](https://tcrf.net/Final_Fight_3_(SNES)) aparece nos resultados da busca com uma referência a debug oculto usando RAM `1FE9 = 31` ou ROM `FFA0`, mais Select no momento indicado. A página bloqueou fetch automatizado; o dado vem do trecho exibido pelo motor de busca e precisa confirmação independente.
- [Final Fight 3: Debug Edition](https://www.romhacking.net/hacks/9225/) documenta acesso facilitado a recursos de debug para ROM USA e informa base No-Intro SHA-1 `09D542FBB06DCAFEC26602BDC626BCDAF56B23CB`, CRC32 `A916E708`. O patch evidencia conhecimento de rotinas internas, mas não publica mapa completo de RAM.

### Avaliação
- A hipótese do Anderson é válida: para um jogo conhecido e antigo, pode haver informação útil já pesquisada. Há evidência de ao menos alguns campos de RAM relacionados a vida, vidas, super e personagem, além de um debug oculto e uma edição de debug.
- Nenhum desses endereços foi lido ou testado com a cópia local ou com o core Snes9x. Isso ainda não comprova disponibilidade via RetroArch NCI, significado exato para a revisão usada ou utilidade para acessibilidade em tempo real.
- Próxima investigação, se aprovada: primeiro testar leitura não destrutiva de um endereço conhecido e observável e registrar core/versão, endereço, bytes e contexto do jogo; não escrever na memória nem ativar cheats nesta etapa.


## 2026-11-28 — Início autorizado do teste de leitura de RAM via RetroArch NCI

- Anderson autorizou tentar verificar se o RetroArch/Snes9x consegue ler um endereço de RAM conhecido de Final Fight 3.
- O teste será somente de leitura; não escrever na memória, ativar cheats ou modificar a ROM.
- Primeiro passo: inspecionar `retroarch.cfg` para ver se `network_cmd_enable` e a porta NCI já estão configurados. Nenhuma configuração foi alterada ainda.
- Se NCI estiver desativada, explicar e propor a alteração mínima antes de pedir execução. Depois, testar conexão local e só então tentar ler um endereço de cheat publicado como pista, verificando limitações do mapa de memória do core.


### NCI config check: interface disabled
- Anderson executou a consulta PowerShell de leitura do `retroarch.cfg`. A captura mostra: `network_cmd_enable = "false"` e `network_cmd_port = "55355"`.
- A consulta foi bem-sucedida; os ParserErrors antigos visíveis acima no terminal são saída anterior e não foram gerados por este comando de consulta.
- Para prosseguir com o teste de memória via NCI, será necessário mudar `network_cmd_enable` para `true` e reiniciar o RetroArch. Isso altera a configuração local; nenhum valor foi alterado ainda.
- A porta configurada é 55355. O teste deve permanecer restrito a localhost e somente leitura; não enviar comandos de escrita de memória. A ativação permanece pendente de autorização explícita de Anderson.


### Revisão de segurança antes de ativar a NCI
- Após Anderson autorizar o teste de leitura, consultei a issue oficial do RetroArch sobre binding de rede: https://github.com/libretro/RetroArch/issues/19459. A issue informa que o NCI chama a inicialização do socket com endereço de servidor nulo, interpretado como `0.0.0.0`; o pedido de endereço configurável foi aberto porque isso permite controle não autenticado de fora do próprio host.
- A NCI inclui comandos de controle e de escrita de memória, embora nosso plano use apenas leitura. Portanto, não é seguro assumir que habilitá-la na porta UDP 55355 ficará restrito ao localhost.
- **Estado:** a opção ainda está `false`; nenhuma configuração foi alterada. A autorização para fazer o teste não deve ser interpretada como consentimento para expor uma interface de controle sem proteção. Pausar até definir isolamento/proteção (por exemplo, regra de firewall validada ou sessão sem conectividade externa) e testar que o acesso local continua funcionando.


### Autorização para proteger a porta NCI no Firewall do Windows
- Anderson autorizou criar uma regra do Firewall do Windows para bloquear conexões UDP recebidas na porta 55355 antes de ativar a interface NCI.
- A regra ainda não foi criada. O próximo passo é fornecer um único comando PowerShell; depois conferir que foi aplicada e testar o acesso local/loopback antes de ativar a NCI.


### Regra de Firewall criada com êxito
- A captura enviada por Anderson mostra a regra `Final Fight Access - Bloquear NCI UDP 55355` ativa (`Enabled: True`), perfil `Any`, direção `Inbound`, ação `Block`; o PowerShell informa que a regra foi analisada com êxito.
- O primeiro comando foi negado por falta de privilégios; Anderson o repetiu em um PowerShell elevado e a criação funcionou. O comando original não foi alterado nem repetido com variação.
- A NCI continua desativada. Próximo passo autorizado: alterar somente `network_cmd_enable = "false"` para `true`; em seguida, reiniciar o RetroArch com o lançador e testar NCI apenas por loopback/localhost. Ainda não sabemos se o firewall bloqueará também esse acesso local.


### Falha repetida ao habilitar NCI — ParserError por escapes no comando fornecido
- **Comando tentado:** substituição de `network_cmd_enable = "false"` por `true` em PowerShell usando chamadas .NET/condicional.
- **Resultado na captura:** `ParserError`, entre outros, “Expressão ausente após operador unário '-not'”, token `\` inesperado, parênteses ausentes e argumento ausente. A linha de comando exibida contém barras invertidas antes dos parênteses, por exemplo `\(\$c.Contains(\$a)\)`.
- **Conclusão:** comando de edição não executou; `retroarch.cfg` não foi alterado por ele. Essa é outra repetição da falha já conhecida com escapes de parênteses. A causa é o texto de comando enviado por mim, não o usuário, que o copiou como fornecido.
- **Erro de processo:** apesar do histórico documentado, foi enviada novamente uma linha dependente de parênteses. Não repetir comandos PowerShell com parênteses para editar esse arquivo neste fluxo.
- **Próxima rota:** abrir o arquivo com Notepad por um comando simples sem parênteses; orientar uma mudança manual da única opção, salvar, e depois verificar por `Select-String`. NCI segue desativada até confirmação da edição.


### Arquivo aberto no Notepad para edição manual controlada
- Anderson informou que abriu `C:\RetroArch-Win64\retroarch.cfg` e enviou uma captura porque o arquivo é grande demais para colar integralmente no chat.
- A captura mostra o início do arquivo, com `accessibility_enable = "false"`; ela não mostra a linha `network_cmd_enable` nem qualquer alteração feita.
- Próximo passo: usar a busca do Notepad para localizar somente `network_cmd_enable` e confirmar a linha antes de editar; não solicitar colagem do arquivo inteiro.


### Linha NCI localizada no Notepad
- Anderson usou a busca do Notepad e confirmou a linha exata `network_cmd_enable = "false"`.
- Nenhuma mudança foi feita ainda; orientação seguinte é editar somente `false` para `true`, salvar o arquivo e depois verificar pelo PowerShell.


### Edição manual da opção NCI salva, verificação pendente
- Anderson informou que salvou no Notepad a edição de `network_cmd_enable`, mudando `false` para `true`.
- O valor persistido ainda não foi verificado por leitura. Próximo passo: executar `Select-String` no arquivo e conferir a saída antes de reiniciar o RetroArch.


### NCI habilitada e verificada no arquivo
- A captura de Anderson mostra duas execuções bem-sucedidas de `Select-String` após salvar no Notepad: `network_cmd_enable = "true"` e `network_cmd_port = "55355"` (linhas 3076–3077).
- Os ParserErrors vermelhos acima na captura pertencem à tentativa anterior de edição automática; a edição manual e ambas as consultas seguintes tiveram sucesso.
- A regra de Firewall de entrada para bloquear UDP 55355 já foi criada em PowerShell elevado.
- Próximo passo: reiniciar RetroArch para aplicar a NCI e, com Snes9x e Final Fight 3 carregados, testar comandos somente leitura por `127.0.0.1:55355`; nenhuma escrita de memória/cheat.


### RetroArch reiniciado; conteúdo aberto; validar NCI local
- Anderson confirmou em 2026-11-28 05:12 -03: “jogo aberto”, após reiniciar RetroArch com o lançador acessível.
- A documentação oficial confirma `--command "COMMAND;HOST"` com host opcional e que `VERSION` retorna versão; os comandos são enviados por UDP e a resposta retorna ao emissor.
- Próximo passo seguro: testar primeiro apenas resposta `VERSION` via host explícito `127.0.0.1`, sem consultar ou alterar memória. Se houver resposta, verificar `GET_STATUS` e então uma leitura curta de memória candidata via `READ_CORE_MEMORY`; nenhum comando de escrita.


### Primeira chamada NCI pela opção `--command`: sem saída exibida
- Anderson executou `& 'C:\RetroArch-Win64\retroarch.exe' --command 'VERSION;127.0.0.1'` enquanto o jogo estava aberto. A captura mostra que o comando retornou ao prompt sem imprimir resposta nem erro; erros de Parser anteriores no topo são saída antiga, anteriores à consulta.
- O formato `VERSION;127.0.0.1` está conforme documentação, mas a chamada CLI sozinha não mostra uma resposta visível no console, então o teste é inconclusivo: não prova que NCI recebeu nem que falhou.
- Próximo teste: abrir um socket UDP de retorno no PowerShell, enviar `VERSION` explicitamente para 127.0.0.1:55355 e imprimir a resposta recebida; só depois avançar para leitura de memória.


### UDP loopback VERSION probe failed at PowerShell parse time
- **Command attempted:** inline PowerShell using `System.Net.Sockets.UdpClient` to send `VERSION` to `127.0.0.1:55355` and receive response.
- **Observed:** screenshot shows multiple `ParserError`s, including `Argumento ausente na lista de parâmetros`, missing closing `)`, unexpected `\` tokens, and `MissingEndParenthesisInExpression`. The displayed command has backslashes before parentheses and tokens.
- **Result:** no UDP request or response; NCI operational status remains untested. This is the same command-transport/escaping failure already observed. The user copied the supplied command; responsibility is mine.
- **Process correction:** do not send another inline PowerShell one-liner with parentheses. The next route should be a small inspectable `.ps1` helper file with a simple `-File` invocation, after explicit approval to add that harness file, or another method that avoids inline parenthesis escaping.


### Harness script added: loopback-only NCI VERSION probe
- Anderson explicitly authorized adding a small test helper to the repository after the inline PowerShell UDP probe failed at parse time.
- Added `tools/test-retroarch-nci-version.ps1` in commit `ab6b3a8401c36c250058418514502927d1932bc3`. The script sends only `VERSION` to `127.0.0.1:55355`, waits up to 3 seconds for a UDP response, prints the response or a timeout/socket message, and closes the client. It contains no `READ_CORE_*`/`WRITE_CORE_*` commands and no game control.
- Static inspection verified target loopback and absence of memory commands. It has not been executed by Anderson yet; no NCI response is confirmed.
- Next: get the helper into the local project checkout and run it via `-File` or direct script invocation; one PowerShell command at a time.


### Loopback probe downloaded to local project folder
- Anderson executou `Invoke-WebRequest` para baixar `test-retroarch-nci-version.ps1` no diretório local `C:\Users\aande\Documents\TI\programando\ff3`; a captura mostra retorno ao prompt sem erro após a linha de download.
- As mensagens de ParserError que aparecem acima são de uma execução anterior do script/comando e não pertencem à linha do `Invoke-WebRequest`. A captura não mostra teste NCI bem-sucedido ainda.
- Próximo passo: executar o arquivo local diretamente com uma chamada simples; interpretar a saída do script.


### NCI loopback VERSION probe succeeded
- Anderson executou o helper local `test-retroarch-nci-version.ps1` e a captura mostra saída `1.22.2`, correspondente à versão do RetroArch, sem erro na execução do helper.
- **Confirmação:** NCI respondeu em `127.0.0.1:55355`; a regra inbound do Firewall não impediu a comunicação local por loopback. Isso não comprova bloqueio externo, apenas que a chamada local funcionou.
- Os ParserErrors visíveis no topo da captura são de tentativas anteriores; a execução final do helper após o download respondeu normalmente.
- Próximo experimento autorizado: consultar `GET_STATUS`, depois tentar uma leitura de 1 byte com `READ_CORE_MEMORY` no endereço candidato `7E0558` (referência publicada `7E055864`, ainda não validada no core/ROM do usuário). Sem escrita, cheat ou alteração de estado do jogo.


### Read-only NCI memory probe helper added
- Added `tools/test-retroarch-nci-memory.ps1` in commit `f13cb58813c4c47afb5563c22dc04076905a6932`.
- Static review: creates a UDP client, sends `GET_STATUS` to `127.0.0.1:55355`; only if a loaded/playing or paused content response is confirmed, sends exactly one `READ_CORE_MEMORY 7E0558 1` request. If contentless/timeout/unrecognized status, skips memory read. No writes, cheats, reset, input, or other state-changing commands.
- The candidate address is derived from a published PAR-like code `7E055864`, but its match to this particular ROM/core and meaning are unverified. The probe tests whether the NCI/core memory map can read it, not whether the byte equals a known value.
- Download and execution by Anderson remain pending.


### Read-only NCI memory probe downloaded locally
- Anderson executou `Invoke-WebRequest` para `test-retroarch-nci-memory.ps1` na pasta local do projeto; captura mostra retorno limpo ao prompt após download.
- A captura também mostra a execução bem-sucedida do helper anterior `test-retroarch-nci-version.ps1`, cuja saída foi `1.22.2`; ParserError vermelho acima é de tentativa anterior inline, não do helper.
- O novo script ainda não foi executado. Próximo passo: invocar o caminho local; ele verifica status, e só com conteúdo carregado tenta uma leitura de 1 byte em `7E0558`.


### NCI `READ_CORE_MEMORY` response: core does not expose memory map
- Screenshot from Anderson's helper execution shows `STATUS: GET_STATUS PAUSED super_nes,Final Fight 3 (USA),crc32=a916e708` and `MEMORY: READ_CORE_MEMORY 7e0558 -1 no memory map defined`.
- This confirms the game is loaded and paused in core `super_nes` (as identified by RetroArch status); it does **not** confirm any RAM bytes were read. `READ_CORE_MEMORY` is unavailable because the core does not advertise a system memory map.
- The NCI documentation also defines `READ_CORE_RAM`, using achievement addresses and requiring CHEEVOS support. Next, try only one byte at the same candidate address `7E0558` through that read-only command, in a separate helper. No memory write or cheat.


### Second static checker assumption corrected
- A second validation attempt used exact list membership for `Send-NciCommand 'GET_STATUS'`, but the call is embedded in `$status = ...`; it stopped before any repository write or publication.
- Replaced that assumption with extraction of the literal command arguments via regex. It now verifies the exact two outgoing commands `GET_STATUS` and `READ_CORE_RAM 7E0558 1`, loopback target `127.0.0.1:55355`, and absence of any write/read-core-memory command. Static review passes.


### NCI `READ_CORE_RAM` fallback helper added
- Added `tools/test-retroarch-nci-cheevos-read.ps1` in commit `77202c5fd6168e65a9311f6c3ee10b2cebfd61ac`.
- Static review confirms it sends `GET_STATUS` and, only if content is loaded/paused/playing, sends one read-only `READ_CORE_RAM 7E0558 1` request to `127.0.0.1:55355`; no write/cheat/control commands.
- This probes whether RetroArch's CHEEVOS path can read the candidate address; it does not assume that the candidate is mapped or that CHEEVOS support is active. Local download and execution remain pending.


### CHEEVOS RAM read probe downloaded locally
- Anderson executou `Invoke-WebRequest` para baixar `test-retroarch-nci-cheevos-read.ps1` na pasta local do projeto; captura mostra retorno ao prompt sem erro após a linha do download.
- A execução do novo helper ainda está pendente. Os erros de análise vermelhos no topo pertencem a tentativas anteriores e não à linha de download.
- Próximo passo: executar o script local; ele consulta `GET_STATUS` e, se o jogo estiver carregado, tenta somente `READ_CORE_RAM 7E0558 1` via loopback.


### NCI `READ_CORE_RAM` probe: failure; investigate alternate SNES core
- Anderson ran `tools/test-retroarch-nci-cheevos-read.ps1`. Screenshot confirms `STATUS: GET_STATUS PAUSED super_nes,Final Fight 3 (USA),crc32=a916e708` and `RAM: READ_CORE_RAM 7e0558 -1`.
- Per official NCI documentation, `READ_CORE_RAM` reads via achievement addresses, requires CHEEVOS support, and returns `-1` on failure. No RAM byte was returned, so the candidate address/value is not validated. Earlier `READ_CORE_MEMORY` returned `no memory map defined`; both NCI read paths failed with the current `super_nes` core.
- Official libretro Memory Monitoring documentation lists Mesen-S among SNES cores supporting memory monitoring; the same SNES list includes older Snes9x variants but not the current mainline Snes9x core. The current mainline Snes9x core's library page does not list Memory Monitoring as a supported feature. These published lists suggest a separate-core experiment, but do not guarantee compatibility with this ROM or that RetroArch NCI will expose its memory map.
- No core was changed and no additional software was installed. Ask Anderson before switching to/installing a different core. Proposed next step: investigate/try Mesen-S with the same local ROM, then run only a one-byte read through the existing read-only helper. Risks: core compatibility/state differences; avoid overwriting saves/states, and return to Snes9x if it does not load.
- Source: https://docs.libretro.com/development/retroarch/network-control-interface/ and https://docs.libretro.com/guides/memorymonitoring/


### Autorização para tentar Mesen-S como core alternativo
- Anderson respondeu “Podemos” à proposta de tentar Mesen-S temporariamente para repetir uma leitura de apenas 1 byte.
- Escopo: primeiro verificar sem alterações se o core já está instalado; se ausente, pedir confirmação/seguir apenas dentro do escopo autorizado antes de instalar. Não alterar ROM, saves ou estados; manter Snes9x como caminho conhecido e voltar a ele se Mesen-S não carregar. Qualquer leitura continuará somente via helper read-only e loopback.


### Verificação inicial do Mesen-S não encontrou arquivo correspondente
- Anderson executou busca por arquivos `*mesen*` em `C:\RetroArch-Win64\cores` com `-ErrorAction SilentlyContinue`; não houve resultado.
- Como erros foram suprimidos, isto indica apenas que não apareceu arquivo correspondente; ainda não confirma se a pasta existe. Próximo passo: verificar `Test-Path` da pasta sem alterações.


### Correction before installing a core: original Mesen-S is archived; recommend current MesenCE only after approval
- Official `SourMesen/Mesen-S` GitHub page says it is an archived 0.4.0 version, development stopped in 2020, it was merged into Mesen, and using Mesen-S is not recommended because of stability/accuracy issues. Thus the earlier proposal to install old Mesen-S based on the Libretro Memory Monitoring list was stale/incomplete; do not download/install that archived build.
- Current official Libretro docs identify the replacement as **MesenCE** (repo `libretro/MesenCE`; docs page still calls the core “Mesen2”), a maintained multi-system Libretro core with SNES support. The page provides supported extensions/features but does not establish that the NCI `READ_CORE_RAM` path will work for Final Fight 3, nor does the memory-monitoring list conclusively confirm this newer core.
- The user authorized a temporary Mesen-S test, but installing a different core is a change in approach. No core was downloaded/installed and no settings changed. Ask Anderson whether to pivot to MesenCE, clearly stating memory access is unconfirmed and the same one-byte read-only NCI test will be attempted only if approved.
- Sources: https://github.com/SourMesen/Mesen-S ; https://github.com/libretro/MesenCE ; https://docs.libretro.com/library/mesen2/ ; https://docs.libretro.com/guides/memorymonitoring/


### 2026-11-28 — MesenCE approved for a temporary read-only test
- Anderson approved trying MesenCE instead of archived Mesen-S. This authorizes a temporary test, not a permanent core selection. RAM read remains limited to one byte; no writes or cheats.
- RetroArch cores directory existence was confirmed (`Test-Path` returned True); prior search found no Mesen-named file in that directory.
- Official Libretro manual install instructions recommend the buildbot ZIP for the architecture and extracting the DLL into the core directory. Buildbot lists `mesen2_libretro.dll.zip` for Windows x86_64 as a nightly core; `.info` metadata may be needed for proper menu recognition, not for direct core loading.
- Inspected one buildbot ZIP in the assistant workspace: it contained only `mesen2_libretro.dll` (9,920,022 bytes); ZIP integrity test passed and file begins with Windows PE magic MZ. ZIP SHA-256 `eba4893951e6cade3c33f1f1d29e9d2d113780b77a071d708351cb427bf91694`; DLL SHA-256 `0a91e25857f22fa4b1f3ad285c26fb0b0c2b8b68b3514ec3a77e2d73b4cb5ab3`. This is a mutable nightly URL, so compare local hash rather than assuming it is identical. Integrity inspection is not proof of runtime functionality.
- `unzip` was unavailable in the assistant environment; Python zipfile inspection succeeded instead. Nothing has been downloaded or installed on Anderson's PC yet.
- References: https://docs.libretro.com/guides/download-cores/ ; https://buildbot.libretro.com/nightly/windows/x86_64/latest/


### 2026-11-28 — MesenCE DLL downloaded and verified locally
- Anderson downloaded the official Windows x86_64 buildbot ZIP into Downloads and extracted it to `C:\Users\aande\Documents\TI\programando\ff3\mesen`. The ZIP remained in Downloads.
- User-provided screenshot showed ZIP SHA-256 `EBA4893951E6CADE3C33F1F1D29E9D2D113780B77A071D708351CB427BF91694`, matching the package hash independently inspected in the assistant workspace.
- User-provided screenshot showed `mesen2_libretro.dll` at 9,920,022 bytes and SHA-256 `0A91E25857F22FA4B1F3AD285C26FB0B0C2B8B68B3514EC3A77E2D73B4CB5AB3`, matching the DLL independently extracted and checked. Other existing NCI scripts were present in that folder; preserve them.
- Next step: copy only the verified DLL to `C:\RetroArch-Win64\cores`; then load it with the existing Final Fight 3 ROM and repeat the authorized read-only one-byte NCI test. Do not replace or remove Snes9x.


### 2026-11-28 — Verified MesenCE installation copy
- Anderson confirmed `C:\RetroArch-Win64\cores\mesen2_libretro.dll` exists at 9,920,022 bytes. Screenshot showed SHA-256 `0A91E25857F22FA4B1F3AD285C26FB0B0C2B8B68B3514EC3A77E2D73B4CB5AB3`, matching the verified downloaded DLL.
- Core is installed alongside existing Snes9x; no replacement occurred. Next test requires loading Final Fight 3 explicitly with MesenCE and repeating only the authorized one-byte NCI read. ROM path is not yet known.


### 2026-11-28 — Ready to launch test ROM with MesenCE
- Anderson provided local ROM path `C:\Users\aande\Documents\TI\programando\ff3\game\Final Fight 3 (USA).sfc` and confirmed RetroArch was closed at 07:07 -03.
- Next step is a one-time launch with `--accessibility`, explicit `-L C:\RetroArch-Win64\cores\mesen2_libretro.dll`, and that ROM path. Verify `GET_STATUS` reports MesenCE before any NCI RAM read. If status does not identify MesenCE and correct content, stop without attempting a read.


### 2026-11-28 — MesenCE launch confirmed; verify NCI status before read
- Anderson launched the ROM with the MesenCE DLL and `--accessibility` and confirmed it opened normally at 07:09 -03.
- Next action is a standalone loopback `GET_STATUS` only. Do not run the older generic memory script yet: it would automatically attempt the byte read on any loaded core before verifying the returned core identifier. Read only after status confirms MesenCE and Final Fight 3.

- Added and statically reviewed `tools/test-retroarch-nci-status.ps1` in commit `abcfbfd7e6705da7696e0defa2bfa4218ce3abc7`. It sends only `GET_STATUS` to loopback; no RAM reads/writes, cheats or input commands.


### 2026-11-28 — NCI GET_STATUS timed out after MesenCE launch
- Anderson ran the reviewed status-only helper; screenshot shows `Sem resposta do RetroArch em 127.0.0.1:55355 dentro de 3 segundos.` No memory request was sent.
- Screenshot also shows the earlier inline status command's ParserErrors; these are the already documented assistant syntax error and did not run.
- A GET_STATUS timeout does not show whether MesenCE loaded or whether NCI is responsive. Next diagnostic: use the previously successful VERSION-only helper against the same loopback port. If VERSION responds, investigate GET_STATUS-specific behavior; if it times out too, NCI listener/configuration likely differs in this launch. Do not attempt RAM read until status/core can be verified.


### 2026-11-28 — VERSION helper path was not found
- After GET_STATUS timed out, Anderson attempted the existing VERSION helper at `C:\Users\aande\Documents\TI\programando\ff3\test-retroarch-nci-version.ps1`; PowerShell returned `CommandNotFoundException` stating the term/path was not recognized. Thus VERSION was not sent and NCI responsiveness remains undetermined.
- Do not repeat the invocation or infer the file was deleted; first list matching script names and full paths in the project folder, then use the exact actual path. Status timeout also remains a real recorded result; no RAM read occurred.


### 2026-11-28 — VERSION helper was not present locally; correct the test sequence
- User's listing of `test-retroarch-nci-*` in the working folder showed only `test-retroarch-nci-status.ps1`. The attempted VERSION command failed because the assistant assumed the older VERSION helper was present at that location; it was not downloaded there. The NCI VERSION command therefore did not execute.
- Corrective next step: download the already published `tools/test-retroarch-nci-version.ps1` to the same project folder, then run it once. This helper sends only `VERSION` to loopback and does not access game memory.


### 2026-11-28 — VERSION query after MesenCE launch returned UDP socket error
- After correcting the missing local helper path and downloading the VERSION script, Anderson ran `test-retroarch-nci-version.ps1`. Screenshot shows `Falha de socket: Foi forçado o cancelamento de uma conexão existente pelo host remoto` (Windows UDP socket error/connection reset). VERSION value was not received; no RAM access occurred.
- Earlier GET_STATUS helper timed out. Together, the current test instance is not responding to NCI as expected; cause not yet established. Next diagnostic is to check whether a local UDP endpoint on port 55355 exists and which process owns it before further NCI attempts. Do not attempt a RAM read until endpoint and status/core identity are confirmed.


### 2026-11-28 — No UDP endpoint shown for NCI port 55355
- Anderson ran `Get-NetUDPEndpoint -LocalPort 55355 ...` twice while the MesenCE-launched session was active. Screenshot shows both returned to the prompt with no endpoint rows. This is consistent with no UDP listener bound to that local port at the time; it does not reveal why.
- Together with GET_STATUS timeout and VERSION UDP reset, NCI on this launched session is unavailable. No memory read attempted. Next check whether the RetroArch process is still running and identify its executable path/PID before deciding whether to inspect configuration/logging.


### 2026-11-28 — RetroArch process absent during diagnostic; collect verbose launch log
- Anderson ran `Get-Process -Name retroarch ... | Select-Object Id,Path`; screenshot shows no rows, so no process named `retroarch` was running at query time. This does not determine whether the user closed it or it exited/crashed.
- Official Libretro logging guide documents Windows invocation with `-v --log-file retroarch.log`; CLI guide supports `--verbose`. For diagnosis, next attempt should relaunch the same known executable, accessibility flag, explicit MesenCE core, and ROM, adding verbose logging to a log file in the project folder. Do not change config/core or run NCI memory reads during this diagnostic. After exiting/if it closes, inspect targeted error/fatal/core-loading lines locally instead of asking user to paste the whole log.
- References: https://docs.libretro.com/guides/generating-retroarch-logs/ ; https://docs.libretro.com/guides/cli-intro/


### Correction — RetroArch remained open; focus pause is expected behavior
- Anderson clarified that RetroArch remained open; the game does not run while the window lacks focus. The empty `Get-Process -Name retroarch` screenshot was misinterpreted as proof RetroArch had exited. Withdraw that conclusion: process state is unresolved from that output, and do not launch another instance on that basis.
- The user has not yet confirmed running the proposed verbose-log launch command; do not assume it ran. Keep the existing RetroArch instance as-is, with window focus required for the game to advance. This focus behavior alone does not explain the absent UDP endpoint / NCI timeout. No memory read occurred.


### User clarification — RetroArch may actually have been closed during open-window scan
- Anderson reconsidered the earlier process check and said he likely did close RetroArch while scanning what was open. Treat the process as closed at the time of that check; prior correction is superseded on this point. The foreground-pause behavior is also true in normal use, but does not explain the no-process result in this instance.
- Next authorized diagnostic step: relaunch once with verbose logging to a project-folder log, accessibility enabled, explicit MesenCE core and the same ROM path. No memory access in this step.


### 2026-11-28 — Verbose MesenCE launch log confirms ROM load success
- Anderson launched RetroArch with `--accessibility --verbose --log-file`, explicit `mesen2_libretro.dll`, and the known Final Fight 3 ROM. Screenshot of the console shows libretro processing the exact ROM path, extension `.sfc`, and `LoadRom returned: success`. This confirms ROM load succeeded, but the visible excerpt does not yet identify the active core name or show NCI binding.
- Next: check UDP endpoint 55355 while this instance is open. No NCI command or memory read in that check.


### 2026-11-28 — NCI UDP endpoint present under verbose MesenCE launch
- After launching RetroArch with verbose logging, Anderson's screenshot shows `Get-NetUDPEndpoint -LocalPort 55355` returned `LocalAddress 0.0.0.0`, `LocalPort 55355`, `OwningProcess 8244`. This differs from the earlier empty endpoint result while the earlier instance had likely been closed.
- UDP NCI is bound to all IPv4 interfaces, consistent with the previously documented risk; the pre-existing Windows inbound UDP 55355 block rule was created for this reason. Do not disable/remove the rule. Continue only via `127.0.0.1` and verify the PID 8244 executable before status request. No memory read has occurred.


### 2026-11-28 — NCI listener belongs to RetroArch process
- Anderson's screenshot confirms UDP endpoint `0.0.0.0:55355` is owned by PID 8244, and `Get-Process -Id 8244` identifies `retroarch` at `C:\RetroArch-Win64\retroarch.exe`. Thus the listener is the expected RetroArch instance, not another process.
- The launched session used MesenCE explicitly and log showed Final Fight 3 ROM load success, though exact active core has not yet been confirmed by NCI status. Next step is to rerun the existing status-only helper now that the actual RetroArch NCI listener is confirmed present. Still no memory read.


### 2026-11-28 — GET_STATUS still times out with RetroArch process and UDP listener confirmed live
- After confirming PID 8244 is `C:\RetroArch-Win64\retroarch.exe` and endpoint `0.0.0.0:55355` belongs to it, Anderson reran status-only helper. Screenshot at 07:38 shows `Sem resposta do RetroArch em 127.0.0.1:55355 dentro de 3 segundos.` Thus timeout occurred while that instance/listener was active. No memory command was sent.
- The visible PowerShell transcript also includes earlier VERSION attempt/socket error and endpoint/process checks; some earlier failures may have occurred while RetroArch was closed. Current live GET_STATUS timeout is conclusive for this session.
- Next: run the VERSION-only helper against the current open instance to check whether NCI replies to another valid command. If it replies, distinguish GET_STATUS-specific issue; if it times out/errors, inspect NCI configuration/log and firewall behavior. Do not attempt RAM access until core identity is confirmed.


### 2026-11-28 — Both VERSION and GET_STATUS time out with current listener active
- Anderson reran the VERSION-only helper after confirming RetroArch PID 8244 and UDP endpoint `0.0.0.0:55355`; screenshot at 07:41 shows VERSION also returns `Sem resposta do RetroArch em 127.0.0.1:55355 dentro de 3 segundos.` So both status and version commands time out in the current launch despite a bound UDP socket. Earlier claims of a socket-reset exception for this same step are superseded by this direct screenshot. No RAM read occurred.
- The MesenCE launch log reported ROM load success. Need inspect only local log lines relevant to `network_cmd`/NCI and core loading before further test, with no config edits or memory access.


### 2026-11-28 — Log confirms Mesen2 core and ROM; test NCI after refocusing
- Anderson's screenshot of filtered verbose log shows explicit `Loading dynamic libretro core from: C:\RetroArch-Win64\cores\mesen2_libretro.dll`, `Mesen2 libretro core initialized`, and `LoadRom returned: success` for Final Fight 3. Therefore active core and ROM are confirmed from the launch log; earlier hesitation to identify the core is resolved.
- Current-session GET_STATUS and VERSION requests both timed out while PowerShell was focused. Because Anderson says RetroArch/game processing pauses when its window lacks focus, a focus-dependent NCI/runloop explanation is plausible but unverified.
- Added `tools/test-retroarch-nci-status-after-focus.ps1` (commit recorded at publication): displays an instruction, waits 5 seconds to permit switching focus to RetroArch, then sends only GET_STATUS to loopback and waits 5 seconds. Static review confirms no RAM read/write, cheat, pause or input command. If successful, it should return `GET_STATUS PAUSED|PLAYING super_nes,...` or equivalent Mesen2 system id, and the session can proceed to the already approved one-byte read.


### 2026-11-28 — Additional log screenshot confirms Mesen2 and its per-core save paths
- Anderson's 07:44 screenshot repeats filtered log output showing `Loading dynamic libretro core from: C:\RetroArch-Win64\cores\mesen2_libretro.dll`, `Mesen2 libretro core initialized`, and Final Fight 3 content load succeeded. It also shows Mesen2 redirected SRAM and state paths under `C:\RetroArch-Win64\saves\Mesen2\...` and `C:\RetroArch-Win64\states\Mesen2\...`, separate from prior Snes9x save/state directories.
- The screenshot shows the log-filter command and does not show the delayed-focus status helper being run. The helper download/execution status is therefore not yet confirmed. Continue with the delayed GET_STATUS-only test; no memory read yet.


### 2026-11-28 07:45 -03 — Unexpected RetroArch closure during MesenCE/NCI diagnostics
- Anderson reported RetroArch has now closed for an unknown reason. Do not infer it was caused by the delayed-focus status helper; the user had not confirmed running that helper, and no cause is known yet.
- No RAM read was performed in the MesenCE session. Preserve the current launch log at `C:\Users\aande\Documents\TI\programando\ff3\retroarch-mesen-test.log`; inspect its last lines before relaunching or changing configuration.


### 2026-11-28 07:52 -03 — Tail of MesenCE verbose log after reported closure
- Anderson supplied screenshot of the last 40 lines of `retroarch-mesen-test.log`. It shows core environment setup including `SET_MEMORY_MAPS`, then `[NetCMD] Trazendo a interface de comando na porta 55355.` (bringing up command interface on port 55355), plus playlists. No explicit fatal/crash/exit error appears in the displayed tail.
- This establishes that NCI startup was logged, but does not show why the RetroArch window closed or prove the NCI event loop processed requests. The screenshot's PowerShell prompt means the log-tail command completed; it is not itself evidence the app is still running. Do not infer crash cause. Next diagnostic can confirm whether RetroArch process is currently running; only then decide whether to resume delayed status-only query.
