# Element 79

Jogo narrativo de decisões para Android, desenvolvido com Godot 4.3 e GDScript.

## Estado atual

**Primeiro protótipo jogável — Ato I.** Já existe menu inicial, escolha de codinome, quatro cenas de decisão, estado narrativo oculto e salvamento automático local.

## Funcionalidades implementadas

- Interface em retrato (1080 × 1920), com identidade visual preta e dourada.
- Escolha do codinome do protagonista.
- História carregada de JSON, separada da lógica da interface.
- Decisões que alteram lealdade, calor e relações; as restantes variáveis já estão preparadas para os próximos atos.
- Flags narrativas para registar escolhas importantes.
- Salvamento e continuação em armazenamento privado do aplicativo.
- Estrutura inicial para resolver e desbloquear os sete finais.

## Executar no Godot

1. Instale o Godot 4.3.
2. Abra este repositório como projeto Godot.
3. Execute a cena principal (F6/F5 ou o botão Play).

O progresso é guardado localmente em user://element79_save.json.

## Gerar o APK

O preset Android está em export_presets.cfg. O GitHub Actions também gera o artefato Element79-apk em cada push para main e publica uma Release quando é criada uma tag v*.

## Próximas etapas

- Ato II: recrutamento e aprofundamento dos personagens.
- Expandir o sistema de condições e implementar os sete finais.
- Adicionar arte, áudio, acessibilidade e testes de todos os caminhos.
