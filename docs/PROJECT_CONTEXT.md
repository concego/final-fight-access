# Contexto do projeto

## Objetivo

Organizar o desenvolvimento de um mod de acessibilidade para **Final Fight 3**, começando por documentação que permita planejar um harness de trabalho seguro, repetível e verificável.

## Situação conhecida

- Nome do repositório: `final-fight-access`.
- O repositório é público.
- A base prática inicial está validada: o RetroArch 1.22.2 abre com acessibilidade por argumento, o core Snes9x está disponível e Final Fight 3 abre e roda na cópia local do usuário.
- O projeto está pronto para iniciar o planejamento técnico e os primeiros experimentos do mod; ainda não há implementação do mod.

## Ainda não confirmado

- Identificador preciso de região/revisão da ROM, por hash, se necessário para compatibilidade ou reprodução futura; o arquivo informado pelo usuário se chama `Final Fight 3 (USA).sfc`.
- Ambiente final pretendido para distribuição do mod; o RetroArch/Snes9x no Windows está validado como ambiente inicial de teste.
- Formato e técnica de modificação (por exemplo, ROM hack, patch ou outra abordagem).
- Linguagem, ferramentas, sistema de build e teste.
- Recursos de acessibilidade prioritários e seu comportamento esperado.

Esses itens são perguntas de descoberta, não convites para preencher lacunas com suposições.

## Resultado inicial esperado

Uma base documental que permita escolher o alvo técnico, registrar decisões e executar experimentos pequenos com evidência rastreável. O planejamento de implementação pode começar a partir da base já validada; cada funcionalidade e alteração concreta continua sujeita a discussão e aprovação de Anderson.

## Restrições do repositório

Não versionar ROMs, BIOS, dumps, executáveis comerciais ou conteúdo protegido do jogo. Preferir documentação, código original, ferramentas permitidas e patches que exijam uma cópia obtida legalmente pelo usuário, depois de definida a abordagem técnica.
