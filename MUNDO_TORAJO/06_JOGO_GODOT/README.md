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
- WASD ou setas: mover.
- E: interagir com terminal e registros; confirmar a sequência do terminal.
- Backspace: apagar dígito no terminal.
- Esc: fechar o terminal.
- R: reiniciar a demonstração.
- B: abrir a arena de teste do chefe Protocolo de Contenção C-01.

## O que esta fundação contém
- Projeto Godot 4 configurado para renderização 2D.
- Cena principal e cena modular do jogador.
- Movimento 2D com colisão.
- Sala inicial esquemática, terminal com sequência 208, dois registros, entidade perseguidora, integridade e saída.
- Estrutura separada para cenas e scripts.

## Limites conhecidos
- A arte é provisória e desenhada por código; ainda não existem sprites finais, tilesets ou animações.
- A entidade é uma representação simples de protótipo, não a IA final do Vigia de Serviço.
- Ainda não há áudio, salvamento persistente, menus completos, checkpoints reais, cutscenes ou suporte mobile.
- Arena inicial por turnos do Protocolo C-01 implementada como cena de teste; ainda precisa de validação no editor Godot e integração narrativa completa.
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
