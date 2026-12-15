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
