# GDD — ALGORTHOMUS.EXE

## Identidade

- **Projeto:** Mundo Torajo — Algorithomus
- **Gênero:** terror psicológico, exploração, suspense e mistério tecnológico
- **Formato narrativo:** campanha dividida em quatro capítulos
- **Cenário principal:** Verade e instalações relacionadas
- **Tom:** atmosfera inquietante, investigação, corrupção digital e revelações graduais
- **Referência de estrutura:** jogos episódicos de terror com capítulos marcantes e ganchos narrativos; a identidade, personagens e acontecimentos devem ser originais.

## Premissa

O jogador investiga acontecimentos ligados ao Algorithomus e a um complexo de pesquisas em Verade. A exploração revela registros incompletos, ambientes corrompidos e indícios de que o fenômeno evoluiu além do que seus pesquisadores compreendiam.

A narrativa começa como uma investigação de laboratório e cresce até revelar o Núcleo Azul. O encerramento, **O Eco Azul**, conclui o arco do primeiro jogo e deixa uma pista para uma próxima aventura.

## Ordem dos capítulos

1. **Capítulo 1 — O Primeiro Contato**
2. **Capítulo 2 — Ecos de Verade**
3. **Capítulo 3 — O Despertar Azul**
4. **Capítulo 4 — O Eco Azul**

**Gancho pós-créditos:** O Código Fantasma. ZERAL fica reservado para o próximo jogo e não deve ser usado como antagonista principal desta campanha.

## Pilares de experiência

- Exploração equilibrada, com objetivos compreensíveis.
- Terror psicológico e tecnológico, sem depender de sustos constantes.
- Entidades misteriosas, com aparições bem dosadas.
- Puzzles integrados ao cenário e à narrativa.
- Documentos, gravações e detalhes ambientais que recompensam curiosidade.
- Progressão clara entre capítulos e cliffhangers que motivam a continuação.


## Seleção de campanha e perfis de sinal

O menu permite iniciar escolhendo um capítulo desbloqueado e, em seguida, um perfil de desafio temático: **Sinal Estável**, **Sinal Oscilante** ou **Sinal Crítico**. O primeiro oferece maior margem de recuperação; o segundo é o balanceamento padrão recomendado; o terceiro aumenta a pressão e reduz a margem para erro sem comprometer pistas, legibilidade ou acessibilidade.

O Capítulo 1 começa desbloqueado e cada capítulo seguinte é liberado após concluir o anterior. **Continuar** retoma o save atual diretamente. Replays iniciados pela seleção de capítulo usam progresso separado para não sobrescrever a campanha principal. A implementação detalhada está em [Seleção de capítulo e perfil de sinal](../06_JOGO_GODOT/SELECAO_DE_CAPITULO_E_PERFIL_DE_SINAL.md).

## Sistemas centrais planejados

- Corrupção/Integridade digital.
- Sanidade Algorítmica e mudanças graduais de interface.
- IA de entidade com estados de comportamento.
- Inventário, documentos e itens de missão.
- Puzzles e flags narrativas.
- Cutscenes e diálogos.
- Save com checkpoints e slots.
- Áudio dinâmico e acessibilidade.

Os detalhes técnicos existentes estão listados em [Sistemas](../03_SISTEMAS/README.md).

## Formato visual — 2D

O jogo será inteiramente 2D nos quatro capítulos: personagens, entidades, cenários, interface, efeitos e cutscenes. A exploração do protótipo usa visão top-down; enquadramentos diferentes podem aparecer em cenas 2D, sem modelos ou ambientes 3D. A direção de formato está em [Diretriz visual 2D](DIRETRIZ_VISUAL_2D.md); a linguagem artística obrigatória de todos os assets é pixel art, conforme [Diretrizes de arte pixel art](../04_PRODUCAO/DIRETRIZES_ARTE_PIXEL_ART.md).

## Tecnologia oficial

O jogo principal será desenvolvido em **Godot 4.x com GDScript**, usando cenas e nós 2D. A engine está definida; a fundação técnica inicial está em `06_JOGO_GODOT/` e ainda precisa ser aberta e validada no editor. O protótipo web anterior permanece apenas como referência de mecânicas. Consulte [Diretriz técnica Godot](DIRETRIZ_TECNICA_GODOT.md).

## Direção visual e sonora

- Paleta de referência: azul, preto, roxo e tons neutros; usar cores de alerta com parcimônia.
- Glitches devem comunicar corrupção ou informação narrativa, sem prejudicar a leitura.
- Silêncio, ruído ambiente e assinaturas sonoras ajudam a construir suspense.
- Interface minimalista e legível, com distorções pontuais.

## Final planejado — O Eco Azul

A campanha termina com o despertar do Núcleo Azul e uma revelação feita pelo reflexo do jogador: algo observava os acontecimentos enquanto o jogador avançava. O encerramento usa um sinal dourado e a identificação enigmática **ZERAL_//** como teaser, sem explicar sua origem.

## Escopo e status

Este GDD reúne decisões narrativas e propostas de design. A fundação inicial de cenas e scripts Godot existe, mas mapas finais, diálogos, sprites, animações, sistemas completos e builds ainda precisam ser produzidos e validados.
