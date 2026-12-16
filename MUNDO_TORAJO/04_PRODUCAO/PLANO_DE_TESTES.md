# Plano de testes — Algorithomus

## Testes por capítulo
Para cada capítulo, validar:
- entrada e saída de todas as áreas;
- objetivos principais e opcionais;
- solução e feedback de cada puzzle;
- ativação e skip de cutscenes;
- comportamento e encerramento de encontros com entidades;
- checkpoints, save, load e retomada;
- legendas, volume e opções de acessibilidade;
- desempenho em hardware de referência.

## Casos de regressão
1. Salvar imediatamente após resolver puzzle e recarregar.
2. Sair do jogo durante cutscene e continuar.
3. Pular cutscene e confirmar que o controle foi restaurado.
4. Ativar eventos opcionais fora da ordem esperada.
5. Entrar em área com flags já concluídas.
6. Desativar efeitos de flicker e confirmar leitura visual.
7. Reduzir volume de ambiente e confirmar que pistas essenciais continuam visíveis.
8. Repetir capítulo sem duplicar recompensas ou quebrar flags.

## Critério de aprovação
Nenhum bloqueio de progressão, perda de save, pista obrigatória inacessível ou evento que dependa exclusivamente de áudio/cor. Bugs críticos impedem marcar a build como pronta.


## Testes específicos — protótipo Godot Capítulo 1
- [ ] Confirmar que o jogador ativa o checkpoint usando E no marcador inicial.
- [ ] Confirmar que o Vigia patrulha quando distante e persegue ao entrar no raio de atenção.
- [ ] Confirmar que o Vigia não causa dano durante a leitura do terminal.
- [ ] Confirmar que a Faísca exibe aviso antes do pulso e só causa dano durante a fase ativa.
- [ ] Confirmar que perder Integridade retorna ao checkpoint sem travar movimento.
- [ ] Confirmar que abrir o diário com J pausa o jogador e os inimigos.
- [ ] Confirmar que fechar o diário com J ou ESC restaura o movimento normalmente.
- [ ] Confirmar que abrir/fechar o terminal com E/ESC também restaura o movimento.
- [ ] Confirmar que alternar diário e terminal não deixa o jogador permanentemente pausado.
- [ ] Confirmar que B abre a arena C-01 e ESC retorna à exploração.
- [ ] Executar o projeto no Godot 4.x e corrigir erros de parser/runtime antes de marcar os itens como aprovados.

- [ ] Confirmar que a barra de Integridade Digital acompanha o valor atual e muda de faixa visual.
- [ ] Confirmar que os objetivos do HUD atualizam após restaurar energia e coletar registros.
- [ ] Confirmar que o HUD não cobre o jogador, os avisos da Faísca nem os painéis de leitura.
- [ ] Confirmar que a mensagem de estado permanece legível acima da faixa inferior do HUD.
- [ ] Confirmar que a animação procedural do protagonista só oscila durante movimento e retorna ao repouso ao parar.
- [ ] Confirmar que a direção do olhar acompanha as oito direções sem distorcer a colisão.
- [ ] Confirmar que a animação visual não altera a posição física nem causa tremor em paredes.
- [ ] Conferir a especificação de sprites antes de importar artes finais.
- [ ] Confirmar que a cena independente do Vigia só aparece após a energia ser restaurada.
- [ ] Confirmar que o Vigia alterna visualmente entre patrulha e alerta ao detectar o jogador.
- [ ] Confirmar que a cena independente da Faísca acompanha os estados segura, aviso e pulso.
- [ ] Confirmar que os avisos visuais da Faísca continuam legíveis durante o ciclo completo.
- [ ] Confirmar que reset e carregamento não deixam visuais de inimigos em posições/estados antigos.

- [ ] Confirmar que o Vigia investiga ruídos emitidos por terminal, checkpoint e coleta de registros dentro do alcance.
- [ ] Confirmar que paredes bloqueiam a linha de visão do Vigia e impedem perseguição através de obstáculos.
- [ ] Confirmar que, ao perder a linha de visão, o Vigia busca a última posição conhecida antes de retornar à patrulha.
- [ ] Confirmar que o Vigia não atravessa as paredes durante deslocamento e retorno.
- [ ] Confirmar que a Faísca passa por repouso, aviso, pulso e recuperação, sem causar dano fora do pulso.
- [ ] Confirmar que o aviso da Faísca permanece claro e antecede o pulso com tempo suficiente.

- [ ] Confirmar que o jogador consegue entrar e sair dos dois esconderijos com E.
- [ ] Confirmar que o Vigia não detecta visualmente o jogador enquanto ele está escondido, mas continua sua busca pela última posição conhecida.
- [ ] Confirmar que abrir o diário enquanto escondido não permite movimentação até sair do esconderijo.
- [ ] Confirmar que a porta corta-fogo bloqueia a passagem antes da energia e que o painel só funciona após restaurá-la.
- [ ] Confirmar que abrir/fechar a porta atualiza a colisão e emite ruído investigável.
- [ ] Confirmar que o estado da porta corta-fogo permanece correto após salvar, carregar e reiniciar a demonstração.
- [ ] Confirmar que o Vigia respeita a porta corta-fogo fechada tanto na visão quanto no deslocamento.

- [ ] Confirmar que o disjuntor auxiliar só pode ser usado após restaurar a energia.
- [ ] Confirmar que ativar o disjuntor interrompe o ciclo danoso da Faísca, atualiza o HUD e persiste no save.
- [ ] Confirmar que tentar usar novamente o disjuntor já ativado não altera o progresso nem gera erro.

- [ ] Em dispositivo touchscreen, confirmar que o direcional virtual aparece e move o protagonista nas quatro direções.
- [ ] Confirmar movimento diagonal ao pressionar duas direções simultaneamente.
- [ ] Confirmar que soltar cada botão interrompe somente aquela direção e não deixa movimento preso.
- [ ] Confirmar que o botão E executa interações, inclusive entrar/sair de esconderijos e operar painéis.
- [ ] Confirmar que o botão ARQ abre/fecha registros e VOLTAR fecha o painel ativo.
- [ ] Confirmar que o teclado numérico virtual permite digitar 208, apagar e confirmar no terminal.
- [ ] Confirmar que os controles touch não aparecem em desktop sem touchscreen.

- [ ] Com gamepad conectado, testar movimentação pelo analógico esquerdo e pelo direcional digital.
- [ ] Na exploração, testar A para interagir, B para fechar painéis, X para abrir a arena e Y para abrir/fechar o arquivo.
- [ ] Na arena, testar A/ANALISAR, X/AÇÃO, B/DEFENDER e Y/SINCRONIZAR em cada fase.
- [ ] Após a vitória, testar A ou Start para retornar à exploração.
- [ ] Desconectar e reconectar o gamepad durante a execução e confirmar que teclado e touch continuam funcionando.


## Testes específicos — chefe C-01 por turnos
- [ ] Na fase das válvulas, ANALISAR revela a válvula II e AÇÃO sem análise não avança.
- [ ] Após estabilizar a válvula, a arena muda para a fase de sobrecarga.
- [ ] Na sobrecarga, ANALISAR identifica o circuito superior e informa o pulso iminente.
- [ ] DEFENDER após a análise absorve o pulso e prepara o isolamento.
- [ ] AÇÃO só conclui a fase de sobrecarga depois de ANALISAR e DEFENDER.
- [ ] AÇÃO sem DEFENDER causa perda moderada de Integridade Digital, sem encerrar a luta.
- [ ] Na fase final, SINCRONIZAR sem análise não conclui o encontro.
- [ ] ANALISAR e depois SINCRONIZAR concluem a contenção.
- [ ] Testar todos os quatro comandos com teclado e gamepad.
- [ ] Confirmar que o texto de pistas e comandos permanece legível em 960x540 e em escala mobile.
- [ ] Confirmar que a vitória permite retornar à exploração por A/ENTER ou Start.
- [ ] Executar no Godot 4.x e validar parser, estados e entrada física antes de aprovar.


## Testes específicos — ambientação 2D do Capítulo 1
- [ ] Conferir se recepção, arquivo técnico, sala de energia e laboratório são reconhecíveis sem depender apenas dos rótulos.
- [ ] Confirmar que balcão, estantes, gerador, conduítes, vidro de contenção e consoles não cobrem o jogador nem os objetos interativos.
- [ ] Confirmar contraste suficiente entre pisos, paredes, props e itens coletáveis.
- [ ] Conferir que a pulsação das luzes de emergência é suave e não prejudica a leitura; adicionar opção de reduzir efeitos visuais quando a configuração de acessibilidade for implementada.
- [ ] Verificar em 960x540 e em escala de tela mobile que o HUD e os detalhes ambientais não se sobrepõem.
- [ ] Executar no Godot 4.x e corrigir quaisquer erros de parser/renderização antes de aprovar.
