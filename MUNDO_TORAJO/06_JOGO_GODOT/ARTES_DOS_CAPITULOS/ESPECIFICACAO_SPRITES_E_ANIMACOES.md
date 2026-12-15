# Especificação de sprites e animações — Godot 2D

**Status:** especificação de produção + primeira animação procedural do protagonista.
**Engine:** Godot 4.x | **Formato:** 2D | **Escala-base:** personagem de aproximadamente 24–32 px de altura no mundo.

## Direção visual
- Silhuetas legíveis em fundos escuros; contorno e contraste não dependem apenas de cor.
- Paleta principal: violeta, azul frio, preto e ciano. Vermelho/rosa é reservado a estados de perigo.
- Sprites com ponto de pivô consistente nos pés/centro inferior para evitar saltos ao animar.
- Exportar PNG com transparência; manter fontes originais e arquivos editáveis fora do build final.
- Evitar flicker rápido, ruído excessivo e detalhes minúsculos que desapareçam em telas móveis.

## Protagonista — conjunto mínimo
| Animação | Quadros sugeridos | Observação |
|---|---:|---|
| Idle | 4 | Respiração discreta; brilho do visor estável |
| Walk | 6 por direção | Cima, baixo e lateral; espelhar lateral quando adequado |
| Interact | 3 | Pequena inclinação/alcance |
| Hurt | 2 | Recuo curto; sem flashes intensos |
| Resolve | 4 | Postura recupera estabilidade |

O protótipo atual usa uma silhueta Polygon2D e oscilação procedural leve; isso é temporário e não substitui os sprites finais.

## Vigia de Serviço
- Silhueta humanoide de manutenção, proporção estreita e postura rígida.
- Idle/patrulha: 4–6 quadros; alerta: 2–3; perseguição: 6; busca: 3.
- Leitura de estado por postura e ícone/legenda, além da cor.
- Evitar aparência de chefe: deve parecer um agente de segurança industrial.

## Faísca Errante
- Entidade/ameaça territorial abstrata ligada a cabos e canaletas.
- Ciclo visual: inativa, aviso, pulso e recuperação.
- Aviso precisa ser claro e durar o suficiente para o jogador reagir; fornecer texto equivalente.
- Efeito não deve cobrir o cenário nem ocultar a área segura.

## Organização de arquivos
- `assets/sprites/player/`
- `assets/sprites/enemies/vigia/`
- `assets/sprites/hazards/faisca/`
- `assets/tilesets/capitulo_01/`
- `assets/vfx/`

Nomes sugeridos: `player_idle_down_00.png`, `player_walk_left_00.png`, `vigia_alert_00.png`. Usar numeração de quadro com dois dígitos.

## Importação no Godot
- Filter: Nearest para pixel art; manter consistente por conjunto.
- Compression: Lossless para sprites com transparência e contorno fino.
- SpriteFrames: separar animações por estado/direção.
- Testar escala de tela, contraste e leitura em 960×540 e em janela reduzida.

## Critérios de aceite
- [ ] Silhueta identificável em tamanho de gameplay.
- [ ] Direções de movimento não trocam o pivô do personagem.
- [ ] Avisos de ameaça distinguíveis sem áudio e sem depender só de cor.
- [ ] Animações não reduzem legibilidade de puzzles ou HUD.
- [ ] PNGs finais e arquivos-fonte aprovados antes de substituir os placeholders.
