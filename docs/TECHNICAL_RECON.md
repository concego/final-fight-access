# Reconhecimento técnico

## Objetivo

Identificar uma combinação concreta de jogo, plataforma e ferramenta antes de escolher arquitetura ou escrever código específico.

## Inventário a preencher

- Plataforma/edição do jogo:
- Região e revisão identificável:
- Como a revisão será verificada sem compartilhar o arquivo do jogo:
- Ambiente de execução (hardware/emulador e versão):
- Sistema operacional e ferramentas disponíveis:
- Técnica de modificação candidata:
- Formato de distribuição pretendido (por exemplo, patch separado):
- Restrições legais e de redistribuição relevantes:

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
- Não alegar compatibilidade com base apenas em inspeção estática ou em uma compilação.
- Não solicitar que arquivos protegidos do jogo sejam enviados ao repositório.
- Não iniciar alterações de ROM ou publicação enquanto alvo e abordagem não estiverem acordados.
