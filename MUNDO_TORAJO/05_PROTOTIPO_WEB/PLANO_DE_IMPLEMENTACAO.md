# Plano legado — implementação do protótipo web

Este plano foi escrito para a versão HTML/CSS/JS e está arquivado como histórico. A implementação principal migrou para Godot 4.x 2D. Não usar esta lista como arquitetura vigente.

## Regras técnicas históricas
- O protótipo web foi feito em HTML, CSS e JavaScript puro.
- A regra visual de jogo integralmente 2D continua válida.
- A decisão atual é usar Godot 4.x para a implementação principal.
- Manter o jogo dentro da página; não ler, alterar ou transmitir arquivos do dispositivo.
- Separar recursos implementados, em desenvolvimento e planejados.

## Estado de partida verificado no código
- Canvas 960 × 540.
- Movimento por WASD e setas, com colisão retangular.
- Terminal interativo com sequência 208.
- Dois registros coletáveis.
- Entidade perseguidora ativada após restaurar energia.
- Integridade digital, porta condicionada aos objetivos e tela de conclusão.
- Sem persistência, áudio, controles touch ou arte final.

## Fase 1 — Estabilização
1. Corrigir e simplificar a condição de interação da tecla E.
2. Pausar o movimento do jogador enquanto o terminal estiver aberto.
3. Impedir que a entidade continue causando dano após a conclusão.
4. Garantir que reiniciar limpe todos os estados, mensagens e objetos coletados.
5. Tratar redimensionamento e perda de foco da janela sem deixar teclas presas.
6. Testar colisões nos cantos e movimento diagonal.

**Critério de aceite:** completar a demo, reiniciar e completar novamente sem travamentos ou estados contraditórios.

## Fase 2 — Controles para telas touch
1. Adicionar direcional virtual com quatro direções e diagonais.
2. Adicionar botão de interação.
3. Usar Pointer Events para toque e mouse, com suporte a pressionar e soltar.
4. Não bloquear rolagem da página fora da área de jogo.
5. Exibir controles touch apenas em telas/dispositivos adequados.
6. Manter teclado funcionando simultaneamente.

**Critério de aceite:** movimentar, interagir, abrir/fechar o terminal e concluir a demo em tela estreita.

## Fase 3 — Apresentação 2D
1. Definir tamanho-base de tiles e grade do mapa.
2. Substituir paredes geométricas por tileset 2D.
3. Criar sprite provisório do protagonista com animação idle e caminhada.
4. Criar sprite da entidade com estados visuais legíveis.
5. Adicionar animações de interação e coleta.
6. Aplicar iluminação, partículas e glitch com intensidade controlada.

**Critério de aceite:** leitura clara de personagem, cenário, objetos e perigos em desktop e celular.

## Fase 4 — Áudio e atmosfera
1. Criar lista de efeitos sonoros originais por evento.
2. Adicionar ambiência em volume baixo e camadas de tensão.
3. Criar sinais sonoros distintos para terminal, coleta, perigo e conclusão.
4. Incluir controle de volume e opção de silenciar.
5. Não solicitar acesso ao microfone nem gravar áudio do jogador.

**Critério de aceite:** todos os eventos importantes continuam compreensíveis sem áudio; áudio pode ser desligado.

## Fase 5 — Salvamento e expansão
1. Definir quais dados podem ser salvos localmente (configurações e checkpoint).
2. Explicar ao jogador o que será armazenado.
3. Implementar checkpoint após validação da estrutura.
4. Construir as próximas salas do Capítulo 1.
5. Integrar cutscenes 2D e transições.
6. Só então preparar a estrutura de capítulos seguintes.

**Critério de aceite:** progresso e checkpoint funcionam conforme especificação, sem armazenar dados pessoais.

## Checklist de qualidade por entrega
- [ ] Funciona em navegador desktop.
- [ ] Funciona em tela estreita.
- [ ] Teclado e touch não se contradizem.
- [ ] Interações têm feedback visual.
- [ ] O jogador não fica preso por colisões.
- [ ] Reinício restaura o estado inicial.
- [ ] Nenhum recurso planejado é descrito como concluído.
- [ ] Documentação e README refletem o código real.

## Observação de colaboração
Antes de editar arquivos executáveis, sincronizar com quem esteja implementando o jogo para evitar sobrescrever trabalho recente. Este plano pode ser usado como lista compartilhada de tarefas.


**Plano vigente:** consulte [Projeto Godot 2D](../06_JOGO_GODOT/README.md) e [Diretriz técnica Godot](../00_GDD/DIRETRIZ_TECNICA_GODOT.md).