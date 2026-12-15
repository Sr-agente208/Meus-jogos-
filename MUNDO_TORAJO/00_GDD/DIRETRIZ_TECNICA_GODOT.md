# Diretriz técnica — Godot 2D

**Decisão aprovada:** Godot 4.x é a engine oficial do ALGORTHOMUS.EXE.  
**Escopo visual:** 100% 2D.  
**Linguagem principal:** GDScript.

## Regras obrigatórias
1. Todos os sistemas jogáveis do produto principal devem ser desenvolvidos no Godot.
2. Não criar cenas 3D, modelos 3D, ambientes 3D ou mecânicas que dependam de perspectiva 3D.
3. Usar cenas e nós 2D, sprites, AnimatedSprite2D/AnimationPlayer, TileMapLayer, CharacterBody2D, Area2D, CanvasLayer e recursos nativos equivalentes.
4. Separar cenas, scripts, recursos, interfaces e dados para facilitar manutenção e colaboração.
5. Manter suporte a teclado desde o primeiro protótipo; projetar controles touch e controle físico sem tornar esses dispositivos obrigatórios.
6. Efeitos de glitch, luz, sombra, partículas e parallax devem permanecer 2D e preservar a legibilidade.
7. Não integrar serviços externos, microfone, câmera ou coleta de dados do dispositivo sem necessidade real, transparência e autorização.
8. Não declarar recurso como concluído sem abrir o projeto, executar e testar o comportamento correspondente.

## Organização do projeto
O projeto está em `MUNDO_TORAJO/06_JOGO_GODOT/`:
- `project.godot`: configuração do projeto.
- `scenes/`: cenas Godot.
- `scripts/`: lógica GDScript.
- `assets/`: sprites, tilesets, áudio, fontes e efeitos originais (a preencher).
- `resources/`: dados e configurações reutilizáveis (a preencher).

## Papel do protótipo web anterior
O conteúdo em `05_PROTOTIPO_WEB/` será preservado como **protótipo legado e referência de mecânicas**. Não é mais a implementação principal. Não apagar os arquivos sem autorização; consultar sua lógica quando for portar ou comparar comportamentos.

## Padrão de entrega
Cada recurso novo deve incluir:
- cena(s) e script(s) necessários;
- instruções de execução;
- critérios de aceite;
- estado real: planejado, em desenvolvimento, implementado ou testado;
- atualização da documentação afetada.

## Próximas etapas técnicas
1. Abrir e validar a fundação no Godot 4.x.
2. Corrigir erros de execução e separar melhor a lógica da cena principal.
3. Migrar o ciclo do Capítulo 1 com colisões, interação, coleta, perseguição e saída.
4. Criar tileset e sprites provisórios consistentes.
5. Implementar interface, áudio, checkpoints e salvamento.
6. Criar o sistema de batalhas por turnos e encontros dos capítulos 2–4.
7. Expandir o conteúdo dos quatro capítulos e executar testes de regressão.

**Nota:** a fundação atual é um primeiro passo técnico, não uma versão final ou validada do jogo.
