# ALGORTHOMUS.EXE — Projeto principal Godot 2D

**Engine oficial:** Godot 4.x  
**Formato:** jogo 2D integral  
**Linguagem:** GDScript  
**Estado:** fundação técnica inicial; não é o jogo completo.

## Abrir
1. Instale uma versão estável do Godot 4.x.
2. Abra o Godot Project Manager.
3. Escolha **Importar** e selecione este arquivo `project.godot`.
4. Abra o projeto e pressione **F6** para testar a cena atual ou **F5** para executar o projeto.

## Controles atuais
- WASD ou setas: mover no PC. Em dispositivos com tela sensível ao toque, o direcional virtual aparece automaticamente.
- E: interagir com terminal, registros, checkpoint, esconderijos e painéis; confirmar a sequência do terminal. No touch, use o botão E e o teclado numérico virtual.
- J: abrir/fechar o arquivo de registros coletados.
- F5: salvar progresso manualmente em arquivo local.
- F9: carregar o último salvamento local.
- O jogo também salva automaticamente ao coletar registros, ativar energia e liberar a saída.
- Backspace: apagar dígito no terminal.
- Esc: fechar o terminal.
- R: reiniciar a demonstração.
- B: abrir a arena de teste do chefe Protocolo de Contenção C-01.

### Controle físico (gamepad)
- Analógico esquerdo/direcional: mover.
- Exploração: A interage, B fecha painéis, X abre arena de teste, Y abre o arquivo, Start fecha painéis.
- Batalha: A ANALISAR, X AÇÃO, B DEFENDER, Y SINCRONIZAR.
- Vitória: A ou Start retorna à exploração.

## O que esta fundação contém
- Projeto Godot 4 configurado para renderização 2D.
- Cena principal e cena modular do jogador.
- Movimento 2D com colisão.
- Movimento 2D com colisão e animação procedural provisória do protagonista (oscilação leve ao andar e direção do olhar).
- Sala inicial com setores visualmente diferenciados em 2D: recepção com balcão e monitor, arquivo técnico com estantes, sala de energia com gerador/conduítes e laboratório com vidro de contenção/consoles; inclui terminal 208, registros, checkpoint, dois esconderijos funcionais, porta corta-fogo interativa e disjuntor auxiliar para neutralizar a Faísca; Vigia com patrulha, investigação de ruídos, perseguição, busca e retorno; Faísca com repouso, aviso, pulso e recuperação.
- Controles touch dinâmicos com direcional, interação, arquivo e teclado numérico do terminal; são exibidos automaticamente em dispositivos touchscreen.
- Suporte inicial a gamepad: analógico/direcional na exploração e botões A/B/X/Y mapeados para interações e comandos da arena por turnos.
- Estrutura separada para cenas e scripts.
- Vigia de Serviço e Faísca Errante agora possuem cenas e scripts visuais independentes (`scenes/vigia.tscn`, `scenes/faisca.tscn`), instanciados pela cena principal; a lógica de encontro permanece coordenada pelo protótipo do capítulo.

## Estado atual do protótipo de Capítulo 1
- O Vigia usa estados de patrulha, investigação, perseguição, busca e retorno. Interações importantes emitem ruídos temporários; o Vigia investiga ruídos próximos, precisa de linha de visão para iniciar/continuar a perseguição e procura a última posição conhecida quando perde o jogador. Obstáculos do mapa bloqueiam sua movimentação simplificada.
- A Faísca Errante ocupa uma faixa territorial e alterna entre repouso, aviso visual, pulso danoso e recuperação; só causa dano durante o pulso.
- Dois esconderijos permitem pausar o movimento e quebrar a linha de visão do Vigia; E permite sair. O Vigia continua procurando a última posição conhecida.
- A porta corta-fogo bloqueia a passagem central até a energia ser restaurada; seu painel permite abrir/fechar a porta, e a operação gera ruído investigável. O estado da porta é salvo. O disjuntor auxiliar também salva a neutralização da Faísca; o HUD mostra esse objetivo opcional.
- O checkpoint pode ser ativado com E no marcador próximo ao ponto inicial; ao perder Integridade, o jogador retorna a ele.
- O arquivo de incidente (J) mostra os textos dos registros já coletados.
- HUD 2D com barra de Integridade Digital, objetivos dinâmicos, contagem de registros, estado do checkpoint e lembretes de controles.
- F5/F9 salvam e carregam posição, registros, terminal, energia, saída, integridade e checkpoint usando `user://algorthomus_save.cfg`.
- Jogador e inimigos ficam pausados enquanto o terminal ou o arquivo de registros está aberto; fechar o painel com J ou ESC restaura o movimento.
- Estes sistemas são protótipos de gameplay e ainda precisam de teste no editor Godot.

## Limites conhecidos
- A arte é provisória e desenhada por código; os setores já possuem mobiliário e sinalização 2D esquemáticos, mas ainda não existem sprites finais, tilesets ou animações.
- Vigia, Faísca, esconderijos e porta corta-fogo ainda usam arte procedural provisória. A IA do Vigia e o ciclo territorial da Faísca são protótipos funcionais em desenvolvimento, não comportamentos finais.
- O salvamento local está implementado em GDScript, mas ainda precisa de teste real de gravação/leitura no Godot; menus completos, cutscenes e suporte mobile ainda não foram implementados.
- Arena inicial por turnos do Protocolo C-01 com três fases encadeadas: analisar válvula II e agir; analisar circuito, defender o pulso e isolar; analisar indicadores e sincronizar. A sequência bloqueia ações fora de ordem e pune moderadamente a tentativa de agir sem defesa. Ainda precisa de validação no editor Godot e integração narrativa completa.
- O projeto precisa ser aberto e testado no Godot para validar a execução na versão instalada.

## Organização planejada
- `scenes/`: cenas principais, personagens, áreas, puzzles, interfaces e encontros.
- `scripts/`: lógica em GDScript, separada por responsabilidade.
- `assets/sprites/`: personagens, entidades, objetos e cenários 2D.
- `assets/tilesets/`: tilesets e mapas 2D.
- `assets/audio/`: música, ambientes e efeitos sonoros originais.
- `assets/fonts/`: fontes e recursos de interface.
- `resources/`: dados reutilizáveis, configurações e definições de entidades.

Não adicionar modelos, cenários ou sistemas 3D. Toda profundidade visual será construída com composição, camadas, parallax, iluminação e efeitos 2D.

## Controles e acessibilidade
Consulte [CONTROLES_E_ACESSIBILIDADE.md](CONTROLES_E_ACESSIBILIDADE.md) para a especificação de teclado, touch, controle físico e opções de acessibilidade.

## Artes dos capítulos
Consulte `ARTES_DOS_CAPITULOS/` para o guia visual e os briefings dos quatro pôsteres. As imagens finais ainda precisam ser exportadas e adicionadas ao repositório.

## Combate e inimigos
- [Catálogo de inimigos e encontros](../03_SISTEMAS/CATALOGO_DE_INIMIGOS_E_ENCONTROS.md): territórios, padrões, contrajogos e chefes de cada capítulo.
- [Sistema de batalhas por turnos](../03_SISTEMAS/SISTEMA_DE_BATALHAS_POR_TURNOS.md): arquitetura de encontros de chefe.

Inimigos comuns são encontros de campo top-down; chefes usam arenas laterais por turnos. Os dois formatos não devem ser confundidos.

## Referências de design
Consulte os planos dos quatro capítulos em `../01_CAPITULOS/`, a [diretriz técnica Godot](../00_GDD/DIRETRIZ_TECNICA_GODOT.md) e o [sistema de batalhas por turnos](../03_SISTEMAS/SISTEMA_DE_BATALHAS_POR_TURNOS.md).


## Seleção de capítulo e perfil de sinal

A especificação para o menu de seleção de capítulo e os três perfis — **Sinal Estável**, **Sinal Oscilante** e **Sinal Crítico** — está em [SELECAO_DE_CAPITULO_E_PERFIL_DE_SINAL.md](SELECAO_DE_CAPITULO_E_PERFIL_DE_SINAL.md). A tela deve ser implementada em pixel art 2D e oferecer navegação por teclado, controle físico e touch. O documento descreve desbloqueios, replay sem sobrescrever o save principal e critérios de aceite. Ainda é uma tarefa pendente de implementação e teste.
