# Guia de arte: Element 79

Este documento é para quem gera as imagens (ChatGPT). Gere as imagens, salve com **exatamente** os nomes abaixo e **não altere código nem dados**. O jogo carrega cada imagem sozinho quando o ficheiro existe.

## Estilo (igual em todas as imagens)

- Ilustração digital semirrealista, estilo graphic novel noir, traços limpos, sombras fortes.
- Paleta: **preto profundo (#090909)**, **dourado (#d4af37)**, off-white (#f0eadb) e **vermelho de alerta (#b3261e)** só em detalhes de tensão.
- Cidade fictícia de **Valmora**: chuva, neon dourado, arquitetura de banco antigo, atmosfera de assalto.
- Sem texto, sem letras, sem logotipos reais, sem marcas d'água dentro da imagem.
- Personagens fictícios, sem semelhança com pessoas reais.

## Formatos

- **Cenas:** PNG 1536x864 (16:9). Composição com o assunto principal ao centro, porque o jogo recorta as bordas.
- **Retratos:** PNG 1024x1024, busto, fundo escuro liso.
- **UI:** PNG com fundo transparente.

## Ficheiros: Ato I (prioridade)

| Ficheiro | Cena |
|---|---|
| `assets/art/scenes/opening.png` | Mesa num escritório às escuras, chuva na janela, um único dossiê marcado "79" (sem texto legível), um rádio antigo a brilhar |
| `assets/art/scenes/motive.png` | Páginas espalhadas com nomes e números (ilegíveis), luz dourada vinda de um candeeiro, sombra de uma pessoa em pé |
| `assets/art/scenes/cesio.png` | Uma cadeira vazia e elegante numa sala escura, um casaco de lã pendurado, poesia manuscrita em cima da mesa |
| `assets/art/scenes/postura.png` | Silhueta de uma hacker de costas diante de vários monitores, reflexos dourados no rosto |
| `assets/art/scenes/act1_end.png` | Mãos de várias pessoas sobre uma mesa, cada uma com um pequeno objeto dourado, em pacto silencioso |

## Ficheiros: personagens

| Ficheiro | Personagem |
|---|---|
| `assets/art/characters/cesio.png` | **Césio** (Aurélio Vasques): elegante, culto, narcisista, ar de artista, cabelo penteado, sorriso confiante |
| `assets/art/characters/silicio.png` | **Silício** (Iris): hacker, fria e metódica, olhar atento, auriculares |
| `assets/art/characters/ferro.png` | **Ferro**: arrombador veterano, calado e leal, rosto marcado, ombros largos |
| `assets/art/characters/helio.png` | **Hélio**: motorista jovem e impulsiva, luvas de condução, energia nervosa |
| `assets/art/characters/radio.png` | **Rádio**: nunca se vê o rosto; um rádio antigo e uma silhueta em contraluz |
| `assets/art/characters/brandt.png` | **Inspetora Brandt**: obstinada, impermeável escuro, olhar duro |

## Ficheiros: interface

| Ficheiro | Descrição |
|---|---|
| `assets/art/ui/logo.png` | Logótipo: "79" dourado grande com o símbolo "Au" pequeno no canto, como uma célula da tabela periódica. Fundo transparente |

## Regras de entrega

1. Um ficheiro por imagem, com o nome exato da tabela.
2. Não renomear nem mover ficheiros existentes.
3. Não editar `scripts/`, `data/`, `project.godot` nem `.github/`.
4. Commits pequenos, com mensagens em português, por exemplo: `Adiciona arte das cenas do Ato I`.
5. Se uma imagem sair fora do estilo, regenerar com o mesmo nome em vez de criar variantes.
