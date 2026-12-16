# Controles e acessibilidade — Godot 2D

**Status:** especificação para implementação futura no projeto principal.

## Objetivo
Permitir que ALGORTHOMUS.EXE seja jogado em PC e dispositivos móveis, mantendo comandos consistentes e acessíveis. A exploração e as batalhas permanecem inteiramente 2D.

## Teclado
- WASD e setas: movimentação.
- E ou Enter: interagir/confirmar, conforme o contexto; entrar/sair de esconderijos e operar o painel da porta corta-fogo e o disjuntor auxiliar.
- Esc: voltar/fechar painel.
- R: reiniciar apenas em protótipos de desenvolvimento; não será atalho de reinício na versão final sem confirmação.
- Menu de batalha: setas para navegar, Enter para selecionar, Esc para voltar.

## Touch
- Direcional virtual com quatro direções e diagonais.
- Botão de interação separado do direcional.
- Botões grandes o suficiente para uso confortável.
- Suporte a toque simultâneo sem deixar movimento preso.
- Interface reorganizada para retrato e paisagem.
- Não depender de vibração ou sensores do aparelho.

## Controle físico
- Navegação completa por direcional e botões principais quando suportado.
- Foco visual claro no elemento selecionado.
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
- [ ] Menus e batalhas podem ser navegados por teclado.
- [ ] Controles físicos são reconhecidos quando disponíveis.
- [ ] Perda de foco limpa entradas pressionadas.
- [ ] Abrir menus e terminais pausa a movimentação quando necessário.
- [ ] Opções de acessibilidade funcionam e persistem após reiniciar.
- [ ] A experiência continua jogável sem áudio.
