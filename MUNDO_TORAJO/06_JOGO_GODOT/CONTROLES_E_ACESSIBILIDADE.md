# Controles e acessibilidade — Godot 2D

**Status:** teclado implementado; primeiro conjunto de controles touch integrado ao protótipo Godot, aguardando validação em dispositivo real.

## Objetivo
Permitir que ALGORTHOMUS.EXE seja jogado em PC e dispositivos móveis, mantendo comandos consistentes e acessíveis. A exploração e as batalhas permanecem inteiramente 2D.

## Teclado
- WASD e setas: movimentação.
- E ou Enter: interagir/confirmar, conforme o contexto; entrar/sair de esconderijos e operar o painel da porta corta-fogo e o disjuntor auxiliar.
- Esc: voltar/fechar painel.
- R: reiniciar apenas em protótipos de desenvolvimento; não será atalho de reinício na versão final sem confirmação.
- Menu de batalha: setas para navegar, Enter para selecionar, Esc para voltar.

## Touch
- Direcional virtual com quatro direções; diagonais podem ser combinadas pressionando duas direções simultaneamente.
- Botão de interação separado do direcional; botão de arquivo e botão para fechar painéis.
- Botões grandes o suficiente para uso confortável.
- Teclado numérico virtual (2, 0, 8), apagar e confirmar para o terminal do Capítulo 1.
- Suporte a toque simultâneo sem deixar movimento preso.
- Interface reorganizada para retrato e paisagem.
- Não depender de vibração ou sensores do aparelho.

## Controle físico (gamepad)
### Exploração
- Analógico esquerdo ou direcional digital: movimentar; o analógico usa a zona morta padrão do InputMap do Godot.
- A (Cross no PlayStation): interagir, confirmar e entrar/sair de esconderijos.
- B (Circle): fechar painel/arquivo quando aberto.
- X (Square): abrir a arena de teste do chefe enquanto estiver explorando.
- Y (Triangle): abrir/fechar o arquivo de registros.
- Start: fechar painel/arquivo.

### Batalhas por turnos
- A: ANALISAR.
- X: AÇÃO.
- B: DEFENDER.
- Y: SINCRONIZAR.
- Na tela de vitória, A ou Start retorna à exploração; Esc continua disponível no teclado.
- O comando de defesa B é uma ação de batalha, não um botão de voltar durante o combate.
- Compatibilidade depende do controle e do sistema operacional reconhecerem o dispositivo como gamepad padrão do Godot.
- Nenhuma ação obrigatória deve depender exclusivamente de mouse.

## Acessibilidade
- Tempo ilimitado para escolher comandos em batalhas no modo padrão.
- Opções para reduzir flashes, tremor, distorção e intensidade de glitch.
- Volume independente para música, ambiente e efeitos.
- Textos legíveis, contraste suficiente e indicação por texto/símbolo além da cor.
- Repetição de instruções e registros importantes.
- Não exigir microfone, câmera ou coleta de dados do dispositivo.

## Critérios de aceite
- [ ] Exploração pode ser concluída por teclado.
- [ ] Interações podem ser concluídas por touch.
- [ ] Confirmar direcional simultâneo e liberação de todos os botões em Android.
- [ ] Confirmar teclado numérico virtual no terminal em Android.
- [ ] Menus e batalhas podem ser navegados por teclado.
- [ ] Testar analógico esquerdo e direcional digital em controles compatíveis.
- [ ] Testar os quatro botões de ação na exploração e na arena.
- [ ] Confirmar retorno da arena após vitória com A ou Start.
- [ ] Controles físicos são reconhecidos quando disponíveis.
- [ ] Perda de foco limpa entradas pressionadas.
- [ ] Abrir menus e terminais pausa a movimentação quando necessário.
- [ ] Opções de acessibilidade funcionam e persistem após reiniciar.
- [ ] A experiência continua jogável sem áudio.


## Navegação da seleção de capítulo e perfil

- Teclado: setas/WASD navegam; Enter confirma; Esc volta.
- Gamepad: direcional/analógico navega; A confirma; B volta.
- Touch: tocar no capítulo/perfil e nos botões de confirmar/voltar.
- A seleção deve preservar o foco ao alternar dispositivos e nunca depender exclusivamente de mouse.
- Capítulos bloqueados não podem ser confirmados e precisam de indicação textual.
- Especificação: [Seleção de capítulo e perfil de sinal](SELECAO_DE_CAPITULO_E_PERFIL_DE_SINAL.md).
