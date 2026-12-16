# Diretrizes visuais — Pixel Art de ALGORTHOMUS.EXE

**Status:** padrão visual global de produção.  
**Regra obrigatória:** o jogo é integralmente 2D e sua arte é em pixel art. Estas diretrizes orientam criação, integração e revisão dos assets por Muse e pela equipe.

## 1. Identidade visual
- Personagens, inimigos, chefes, cenários, objetos, efeitos, partículas, ícones e interface devem pertencer à mesma linguagem de pixel art.
- A direção combina tecnologia, suspense e terror atmosférico sem abandonar a leitura dos pixels.
- Cada capítulo pode ter paleta e atmosfera próprias, preservando escala, densidade, contorno e acabamento compatíveis.
- Priorizar silhuetas reconhecíveis, composição clara e detalhes intencionais; ruído visual não substitui design.

## 2. Grade, resolução e escala
- Definir uma resolução-base interna e uma grade de pixels para o projeto; registrar a decisão no Godot e mantê-la entre capítulos.
- Não impor resolução-base nova sem avaliar o protótipo e as plataformas-alvo.
- Posicionar sprites e tiles alinhados à grade sempre que possível.
- Preferir escala inteira dos pixels. Se a tela exigir escala não inteira, validar nitidez e evitar deformação perceptível.
- Desativar filtros que suavizem sprites pixel art; usar amostragem nearest-neighbor/nearest quando apropriado.
- Não redimensionar sprites de modo que altere a espessura dos pixels.
- Conferir assets no tamanho nativo, na escala de jogo e em captura do dispositivo-alvo.

## 3. Sprites e animação
- Manter proporções e escala coerentes entre jogador, personagens, inimigos e chefes.
- Preservar silhueta e pontos de referência entre quadros.
- Evitar interpolação subpixel ou suavização que gere aparência borrada.
- Usar ciclos econômicos e intencionais; cada quadro deve acrescentar movimento legível.
- Transparência, brilho, glitch e reflexo devem respeitar a grade de pixels.
- Não usar assets 3D ou ilustrações de alta resolução como substitutos de sprites pixel art.
- Não misturar pixel art nítida com elementos vetoriais suavizados sem decisão visual explícita e documentada.

## 4. Cenários, tiles e composição
- Tiles, plataformas, portas, consoles, painéis e fundos compartilham escala de pixel.
- Evitar costuras, desalinhamentos e mudanças acidentais de tamanho entre tiles.
- Separar fundos, elementos interativos e perigos com contraste suficiente.
- Decoração não pode se confundir com portas, itens, sinais de perigo ou rotas.
- Cenários revisitados no Capítulo 4 devem ser reconhecíveis, mas transformados pela instabilidade narrativa.

## 5. Paleta e legibilidade
- Usar paletas controladas por área; documentar cores de destaque e alerta.
- Não comunicar estados essenciais apenas por cor: combinar forma, ícone, animação ou texto.
- Garantir contraste de personagens e objetos interativos contra o fundo.
- Glitch, scanlines e ruído devem ser moderados e opcionais quando afetarem conforto ou leitura.
- O brilho do Núcleo Azul, o símbolo dourado e os sinais de corrupção devem manter legibilidade sem estourar a paleta.

## 6. Interface e tipografia
- Preferir fontes pixeladas ou fontes cuja renderização combine com a arte; prioridade é legibilidade.
- Manter tamanho confortável para resolução-base e telas pequenas.
- Ícones, cursores, retratos, barras e caixas de diálogo seguem a mesma linguagem visual.
- Testar a renderização real no Godot.
- Efeitos de glitch nunca cobrem texto, comandos, indicadores ou legendas.

## 7. Consistência entre capítulos
- Capítulo 1: linguagem industrial/tecnológica, leitura de energia e contenção.
- Capítulo 2: identidade urbana de Verade, sinais e mensagens contraditórias.
- Capítulo 3: instalação central, memória, arquivo e tons azuis.
- Capítulo 4: revisitas distorcidas, simetria, reflexos e integração dos motivos anteriores.
- Alterações de iluminação, paleta, composição e animação não podem mudar acidentalmente a escala de pixel ou a linguagem dos sprites.

## 8. Revisão de assets
Antes de integrar, verificar:
- [ ] É pixel art 2D?
- [ ] A escala corresponde à resolução-base?
- [ ] Contornos e proporções combinam com os assets existentes?
- [ ] A paleta é coerente com a área?
- [ ] A silhueta é legível no tamanho real de jogo?
- [ ] A animação não borra nem desalinha pixels?
- [ ] O asset não confunde elementos interativos ou perigos?
- [ ] A versão final foi conferida dentro do Godot e na plataforma-alvo?

## 9. Evitar
- Sprites vetoriais suavizados no meio de cenários pixel art.
- Modelos, cenários ou animações 3D como substituição da arte 2D.
- Filtros bilinear/trilinear que borram pixels.
- Escalas arbitrárias que mudam a espessura dos pixels.
- Texturas de alta resolução com pixelização artificial por cima.
- Glitch excessivo que prejudica leitura, contraste ou acessibilidade.
- Trocar a direção de arte entre capítulos sem justificativa e revisão.

**Nota:** estas diretrizes fixam a linguagem artística em pixel art, mas deixam a resolução-base exata para ser definida/confirmada a partir do projeto Godot e das plataformas escolhidas.
