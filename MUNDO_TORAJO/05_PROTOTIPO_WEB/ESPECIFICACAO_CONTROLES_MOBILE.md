# Especificação legada — Controles mobile para web

## Situação
Este documento descreve uma proposta para o protótipo web antigo. A implementação principal agora é Godot 4.x 2D; usar a especificação Godot vigente para novos controles.

## Layout proposto
- Direcional virtual no canto inferior esquerdo.
- Botão **INTERAGIR** no canto inferior direito.
- HUD de integridade e objetivo adapta-se à largura disponível.
- Controles respeitam áreas seguras do aparelho e não ficam colados às bordas.

## Comportamento
- O direcional aceita quatro direções e diagonais.
- Movimento ocorre enquanto o toque estiver pressionado e para imediatamente ao soltar.
- O botão INTERAGIR executa a mesma ação da tecla E.
- Toques simultâneos no direcional e em INTERAGIR não devem travar o movimento.
- Ao perder foco, abrir o terminal ou exibir a tela de conclusão, os estados de toque devem ser limpos.
- O botão de interação deve ter estado visual pressionado e área de toque confortável.
- O direcional não deve mover a página; limitar touch-action: none à superfície do controle, não ao documento inteiro.

## Acessibilidade e clareza
- Não depender apenas de cor para indicar estado.
- Usar rótulos ou ícones reconhecíveis e contraste suficiente.
- Manter alternativa por teclado em computadores.
- Não exigir precisão extrema de toque para coletar objetos ou interagir.
- Evitar vibração obrigatória; se houver no futuro, deve ser opcional.

## Requisitos técnicos sugeridos
- Usar Pointer Events: pointerdown, pointerup, pointercancel e lostpointercapture.
- Usar setPointerCapture quando aplicável para receber o evento de soltura.
- Manter um conjunto de direções ativas, permitindo pressionar duas direções para diagonal.
- Limpar todas as direções em pointercancel, perda de foco e abertura de modal.
- Reutilizar a mesma função de interação usada pelo teclado.

## Testes de aceite
- [ ] Tocar e segurar cada direção movimenta o personagem.
- [ ] Combinar duas direções produz diagonal sem velocidade maior que a normal.
- [ ] Soltar o dedo interrompe o movimento.
- [ ] Arrastar o dedo para fora do botão não deixa direção presa.
- [ ] INTERAGIR abre o terminal e coleta registros.
- [ ] Abrir o terminal interrompe movimento e limpa entradas ativas.
- [ ] A página não rola quando o jogador usa os controles.
- [ ] Teclado continua funcional em desktop.
- [ ] Layout funciona em orientação retrato e paisagem.

**Status:** especificação criada; controles ainda não implementados.


**Especificação vigente:** [Controles e acessibilidade no Godot](../06_JOGO_GODOT/CONTROLES_E_ACESSIBILIDADE.md).