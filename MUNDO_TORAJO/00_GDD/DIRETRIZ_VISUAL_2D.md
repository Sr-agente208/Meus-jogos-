# Diretriz visual — jogo inteiramente em 2D

**Decisão de projeto:** ALGORTHOMUS.EXE será desenvolvido integralmente em 2D, em todos os quatro capítulos. Não haverá mudança para 3D durante a campanha.

## Linguagem visual
- Personagens e entidades feitos com sprites 2D e animações quadro a quadro ou rigs 2D.
- Cenários construídos com tilesets, planos e objetos 2D.
- Iluminação, sombras, partículas, distorções e glitches serão efeitos 2D.
- Profundidade visual criada por camadas, parallax, composição, escala e iluminação — não por modelos 3D.
- Interface, inventário, documentos, mapas e menus em 2D.
- Cutscenes em animação 2D, ilustrações com movimento ou enquadramentos cinematográficos 2D.

## Câmera e exploração
O protótipo atual usa visão top-down (de cima), com movimento em oito direções. Essa é a referência inicial para exploração e colisões. A câmera de cada sequência pode variar dentro de uma apresentação 2D — por exemplo, enquadramentos laterais em cenas específicas — sem introduzir ambientes ou modelos tridimensionais.

## Direção de arte
- Paleta principal: roxo, azul, preto e tons frios; vermelho e dourado reservados para sinais narrativos.
- Silhuetas claras e animações legíveis, mesmo em áreas escuras.
- Glitch e ruído visual devem reforçar a história sem esconder pistas ou prejudicar a leitura.
- Cenários com detalhes ambientais que contam a história; elementos interativos precisam de feedback visual.
- Entidades com designs originais e silhuetas reconhecíveis.

## Regras de produção
1. Todo asset final deve ser 2D: sprites, tilesets, fundos, efeitos, ícones e animações.
2. Não adicionar modelos 3D, cenários 3D ou conversões para 3D.
3. Efeitos de profundidade devem ser simulados com camadas e composição 2D.
4. Manter a leitura do cenário e a acessibilidade: reduzir flicker, tremor e distorção nas opções.
5. A mesma direção 2D deve ser mantida do Capítulo 1 ao Capítulo 4 e em materiais de divulgação do jogo.

## Estado
A decisão de direção 2D está definida. O protótipo web já é 2D, mas usa formas geométricas provisórias; sprites finais, animações, cenários e cutscenes ainda serão produzidos.
