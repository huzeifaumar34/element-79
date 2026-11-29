# ELEMENT 79

> Jogo narrativo de decisões para Android (APK). Você lidera uma equipe no maior roubo da história: **US$ 50 bilhões em ouro e 500 diamantes**. Cada escolha muda o desfecho entre **7 finais**.

*Element 79 é o número atômico do ouro (Au).*

---

## 1. Visão geral

| Item | Definição |
|---|---|
| Título | **Element 79** |
| Gênero | Narrativa interativa / decisões (estilo Casa de Papel) |
| Plataforma | Android (APK) |
| Engine | Godot 4 (2D, GDScript) |
| Build | GitHub Actions (export headless) |
| Duração | 45 a 60 min por partida |
| Rejogabilidade | 7 finais, tela de finais com "?" nos não descobertos |
| Narração | Primeira pessoa, tom reflexivo |
| Multiplayer | Não |
| Enigmas | Não (foco total em decisões) |

---

## 2. Identidade visual e de marca

- **Logo:** um "79" dourado, com o símbolo **Au** pequeno no canto, como numa célula da tabela periódica.
- **Paleta:** preto profundo, dourado e um vermelho de alerta para os momentos de tensão.
- **Interface:** cartões de personagem no formato de células da tabela periódica (número atômico, símbolo, nome de código).
- **Tela de finais:** uma grade de 7 células, com "?" nas ainda não descobertas.
- **Package ID sugerido:** `com.seuestudio.element79`

---

## 3. Premissa

Na cidade fictícia de **Valmora**, o **Banco Central** guarda as reservas do país e, escondido sob o prédio, um **cofre-reserva** que não consta em nenhum registro oficial.

**O butim:**
- **Ouro:** equivalente a US$ 50 bilhões (centenas de toneladas)
- **Diamantes:** 500 pedras brutas e lapidadas

Você, **Carbono**, reúne uma equipe para executar o plano. Mas o tamanho do prêmio levanta uma pergunta: quem realmente planejou isso, e por quê?

### Regra de design do butim
Levar tudo é logisticamente impossível. O jogador decide **o que e quanto** carregar:
- Só os **diamantes** (leves, silencioso, valor menor)
- **Diamantes + parte do ouro** (equilíbrio)
- **Máximo de ouro** (mais tempo dentro, mais Calor e Violência)

Isso alimenta diretamente a variável **Saque**.

---

## 4. Personagens

### Equipe (nomes da tabela periódica)

| Código | Papel | Perfil | Segredo |
|---|---|---|---|
| **Carbono** | Líder (jogador) | Elo que une o grupo. Nome e passado escolhidos no início | Definido pelo jogador |
| **Césio** | Braço direito ("Berlim") | Aurélio Vasques. Elegante, culto, narcisista, trata o assalto como arte. Reage de forma explosiva | Ex-funcionário do banco, demitido por denunciar uma fraude |
| **Silício** | Hacker | Iris. Fria, metódica. Controla câmeras, alarmes e portas | Já passou informação à polícia no passado |
| **Ferro** | Arrombador | Veterano calado, leal e pragmático. Âncora moral | Foi parceiro da Inspetora Brandt |
| **Hélio** | Motorista | Jovem, impulsiva, rápida. Se apega aos reféns | Quer sair do crime e esconde isso |
| **Rádio** | Planejador (fora do banco) | A voz no ouvido. Dá o Plano B. Ninguém vê o rosto | Origem da **Armação** |

### Antagonista
- **Inspetora Brandt:** obstinada, sempre um passo atrás, com ligação pessoal com Ferro.

### Reféns com função
- **A gerente:** conhece o cofre e seus acessos
- **O guarda:** finge ser comum, mas esconde algo
- **O adolescente:** filma tudo, pode expor ou ajudar
- **O idoso doente:** força decisões morais sob pressão

---

## 5. Variáveis ocultas

O jogador nunca vê os números.

| Variável | O que mede |
|---|---|
| **Lealdade** | Confiança da equipe em você |
| **Calor** | O quanto a polícia sabe e se aproxima |
| **Violência** | Como você e a equipe agiram |
| **Saque** | Quanto ouro e diamantes saíram |
| **Confiança em Brandt** | Relação com a inspetora |
| **Controle sobre Césio** | Se você o contém ou o libera |

Escolhas pequenas mexem nas variáveis sem mudar a cena. Escolhas grandes abrem ramificações.

---

## 6. Estrutura em 5 atos

### Ato 1: Planejamento
- Escolher o método: **silencioso**, **disfarçado** ou **barulhento**
- Definir orçamento e o plano de carga (ouro, diamantes ou ambos)
- Efeito: Calor e Saque iniciais

### Ato 2: Recrutamento
- Aceitar ou recusar Césio e Silício
- Investigar ou ignorar os segredos de cada um
- Primeiro contato com a voz de Rádio
- Efeito: Lealdade

### Ato 3: Infiltração
- Escolher disfarce e entrada
- Imprevisto na porta
- O que fazer com o guarda
- Efeito: Violência inicial

### Ato 4: Execução (o mais pesado)
- Negociar com Brandt
- Decidir o destino do refém doente
- Revelação do segredo de Césio
- Conter ou liberar Césio
- Descobrir o cofre-reserva
- Escolher o que carregar

### Ato 5: Fuga e consequências
- Rota de fuga
- Divisão do butim
- Ordem final de Rádio
- Momento da traição ou do sacrifício

Cada ato tem de 3 a 4 decisões principais.

---

## 7. Os 7 finais

| # | Final | Condições principais |
|---|---|---|
| 1 | **Golpe perfeito** | Violência baixa, Calor baixo, Lealdade alta, Césio contido |
| 2 | **Rei do crime** | Saque alto, Violência alta, Césio liberado e aliado |
| 3 | **Traição** | Lealdade baixa. Silício ou Césio foge com o butim ou te entrega |
| 4 | **Preso** | Calor muito alto e rota de fuga mal escolhida |
| 5 | **Sacrifício** | Lealdade alta e Ferro vivo. Você fica para trás para salvar a equipe |
| 6 | **Acordo** | Confiança em Brandt alta. Você entrega o plano por uma pena menor |
| 7 | **A armação** | Rádio planejou tudo e você era uma peça de um desvio maior. Exige ignorar avisos de Silício ou investigar o cofre-reserva |

### Regras de resolução
- Os finais são checados em ordem de prioridade (7, 5, 6, 3, 4, 2, 1)
- Se nenhum bater exatamente, vale o mais próximo
- A tela de finais mostra "?" nos não descobertos

---

## 8. Tom e estilo

- **Narração:** primeira pessoa, reflexiva, com frases de efeito
- **Flashbacks curtos** entre os atos mostrando como cada um foi recrutado
- **Césio:** cita poesia, fala de "arte", imprevisível
- **Arte:** ilustrações estáticas com estilo consistente (plano ou semirrealista)
- **Som:** trilha tensa, rádio, sirenes e vozes gravadas. Som vende o clima com baixo custo

---

## 9. Stack técnica

### Engine
- **Godot 4.x**, projeto 2D, orientação **paisagem** ou **retrato** (decidir)
- Linguagem: **GDScript**

### Dados em JSON (editáveis sem mexer no código)
- `story/ato1.json` ... `ato5.json`: cenas, textos, opções, efeitos
- `characters.json`: personagens e segredos
- `endings.json`: regras e condições dos 7 finais
- `state` salvo localmente (autosave a cada cena)

### Módulos
- **SceneManager:** carrega cena, mostra texto e opções
- **StateManager:** variáveis ocultas e flags
- **EndingResolver:** calcula o final
- **SaveSystem:** salvamento e desbloqueio de finais
- **AudioManager:** trilha, efeitos, vozes

### Estrutura de pastas
- `/assets` (imagens, áudio, fontes)
- `/data` (JSONs)
- `/scenes` e `/scripts`
- `/.github/workflows` (build)

---

## 10. Build com GitHub Actions

Fluxo do workflow:
1. Push ou tag no repositório `element-79`
2. Instalar JDK, Android SDK e Godot (headless) com templates de exportação
3. Criar keystore de debug (ou usar release via **Secrets**)
4. Exportar o APK (`Element79.apk`)
5. Publicar como **artefato** ou **Release**

Secrets previstos: `KEYSTORE_BASE64`, `KEYSTORE_PASSWORD`, `KEY_ALIAS`.

---

## 11. Roadmap

| Fase | Entrega |
|---|---|
| 0 | Repositório + workflow gerando um APK vazio |
| 1 | Motor de cenas, opções e variáveis ocultas |
| 2 | Ato 1 e 2 jogáveis com arte provisória |
| 3 | Atos 3, 4 e 5 + os 7 finais |
| 4 | Arte final, áudio, polimento |
| 5 | Testes, ajuste de equilíbrio e lançamento |

---

## 12. Riscos e decisões em aberto

- Quantidade de arte (muitas cenas): usar fundos reutilizáveis e retratos de personagem
- Equilíbrio das variáveis: testar todos os caminhos para garantir que os 7 finais são alcançáveis
- Orientação da tela (retrato ou paisagem)
- Idioma do jogo (PT, EN ou ambos)
- Nome do protagonista: fixo ou escolhido pelo jogador

---

## 13. Próximos passos

1. Escrever o **Ato 1** completo (cenas, diálogos, efeitos)
2. Montar a **árvore de decisões** dos 5 atos
3. Criar o repositório e validar o pipeline de APK
