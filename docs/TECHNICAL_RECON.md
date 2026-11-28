# Reconhecimento técnico

## Objetivo

Identificar uma combinação concreta de jogo, plataforma e ferramenta antes de escolher arquitetura ou escrever código específico.

## Inventário atual

- **Jogo:** Final Fight 3; o arquivo local informado pelo usuário se chama `Final Fight 3 (USA).sfc`.
- **Execução confirmada:** o usuário confirmou que o jogo abriu corretamente no RetroArch usando o core Nintendo – SNES / Famicom (Snes9x).
- **Emulador:** RetroArch 1.22.2, conforme captura enviada pelo usuário.
- **Acessibilidade do frontend:** fala do RetroArch funciona quando iniciado com `--accessibility`; o lançador local `.bat` foi validado pelo usuário. A configuração permanente não foi gravada.
- **Sistema operacional:** Windows, confirmado pelo ambiente e comandos PowerShell usados.
- **Revisão/hash exato do arquivo:** ainda não levantado; isso não impede o marco de execução já validado, mas pode ser necessário para reproduzir o teste ou orientar um patch específico.
- **Técnica de modificação, ferramentas de inspeção, harness do mod e formato de distribuição:** em aberto.

## Perguntas de investigação

1. Quais versões do jogo existem e qual delas será o primeiro alvo?
2. O ambiente permite carregar mods, patches ou código externo? Como isso é comprovado?
3. Quais ferramentas de inspeção e build são necessárias, e quais são acessíveis ao fluxo de trabalho?
4. Como detectar incompatibilidade de revisão antes de aplicar um patch?
5. Quais observações podem ser feitas sem distribuir ou armazenar a ROM?
6. Como reproduzir uma sessão de teste e registrar entradas, saídas e resultados?
7. Como desfazer uma alteração e comparar o comportamento original com o modificado?

## Regras de evidência

- Separar fatos observados de hipóteses e inferências.
- Registrar versões, comandos, parâmetros e resultados relevantes.
- Não alegar compatibilidade de um patch com revisões não testadas. A inicialização e execução do jogo já foram validadas manualmente pelo usuário no ambiente descrito.
- Não solicitar que arquivos protegidos do jogo sejam enviados ao repositório.
- Não iniciar alterações de ROM ou publicação enquanto alvo e abordagem não estiverem acordados.
