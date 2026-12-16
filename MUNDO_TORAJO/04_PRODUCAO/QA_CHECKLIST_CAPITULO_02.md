# Checklist de QA — Capítulo 2: Ecos de Verade

**Tipo:** roteiro de validação manual  
**Status:** documento criado; nenhum teste de execução é declarado como concluído.  
**Escopo:** exploração top-down 2D, investigação de sinais, encontros de campo, chefe Repetidor e transição para o Capítulo 3.

> Marque um item somente depois de reproduzi-lo numa build Godot. Registre versão da build, plataforma, método de entrada e evidência. Falha não reproduzida não deve ser marcada como corrigida.

## 1. Preparação e entrada no capítulo

- [ ] A saída do elevador do Capítulo 1 leva à Estação de Serviço do Capítulo 2.
- [ ] O jogador aparece numa posição válida, sem ficar preso em colisões ou fora do mapa.
- [ ] A Praça Central é apresentada como hub e referência de navegação.
- [ ] O mapa indica as rotas Biblioteca, Mercado e Estação sem sugerir uma ordem obrigatória.
- [ ] A Central de Comunicações e o Terminal Subterrâneo permanecem bloqueados até os requisitos corretos.
- [ ] A flag \`C2_ENTERED_VERADE\` é gravada uma única vez no momento correto.
- [ ] Reentrar na área ou carregar um save não repete indevidamente a introdução.

## 2. Navegação e áreas

### Estação de Serviço
- [ ] Conexões com a praça e áreas previstas estão acessíveis.
- [ ] O registro V-02 pode ser encontrado e consultado.
- [ ] O jogador não consegue sair dos limites do cenário.

### Praça Central — hub
- [ ] As saídas para Biblioteca, Mercado e Estação estão claramente identificadas.
- [ ] O mapa público e a torre de relógio ajudam na orientação sem esconder objetivos essenciais.
- [ ] Retornar de cada rota coloca o jogador numa área segura e reconhecível.
- [ ] O estado das três frequências é apresentado corretamente (0/3, 1/3, 2/3 e 3/3).
- [ ] Nenhuma rota fica bloqueada por concluir outra em ordem diferente.

### Biblioteca Municipal
- [ ] O fragmento de frequência pode ser localizado e registrado.
- [ ] O registro V-01 é opcional e pode ser relido no arquivo.
- [ ] Mesas, estantes e objetos têm colisões coerentes.
- [ ] A saída retorna à praça sem softlock.

### Mercado Coberto
- [ ] O alto-falante de referência pode ser identificado.
- [ ] O sinal original e a imitação têm diferenças visuais legíveis.
- [ ] O Eco Isca pode ser reconhecido e neutralizado pelo contrajogo.
- [ ] O fragmento de frequência só é concedido após confirmação válida.
- [ ] O registro V-03 é opcional e pode ser relido.
- [ ] A saída retorna à praça sem softlock.

### Central de Comunicações
- [ ] A área só libera o puzzle/chefe quando os requisitos narrativos estiverem cumpridos.
- [ ] O puzzle de roteamento comunica entrada, módulos e saída.
- [ ] Girar módulos atualiza o caminho visual de forma consistente.
- [ ] Limite de movimentos não é obrigatório na dificuldade padrão.
- [ ] Reiniciar ou sair do puzzle não corrompe seu estado.
- [ ] A mensagem falsa pode ser comparada com o registro legítimo.
- [ ] A rota subterrânea só aparece após a condição correta.

### Passagem Pluvial
- [ ] O checkpoint previsto é ativado antes do trecho de risco.
- [ ] Faixas de interferência do Nó Parasita têm aviso visual antecipado.
- [ ] Caixas de distribuição e áreas seguras têm interação clara.
- [ ] O encontro pode ser vencido sem depender de reflexos rápidos.
- [ ] A derrota ou saída da área não prende o jogador nem apaga frequências.

### Terminal Subterrâneo
- [ ] A entrada só abre após conter o Repetidor e cumprir os requisitos.
- [ ] O registro V-04 aparece no momento narrativo correto.
- [ ] O texto exato é exibido: “O EXPERIMENTO NÃO FOI INTERROMPIDO. ELE FOI TRANSFERIDO.”
- [ ] O destino parcial aparece como “SETOR CENTRAL — ACESSO RESTRITO”.
- [ ] A passagem para o Capítulo 3 funciona e não permite pular a revelação.

## 3. Frequências, mensagens e coletáveis

- [ ] Os três fragmentos podem ser obtidos em ordem flexível.
- [ ] Cada fragmento atualiza sua flag: \`C2_FREQ_LIBRARY\`, \`C2_FREQ_MARKET\` ou \`C2_FREQ_STATION\`.
- [ ] Cada fragmento permanece registrado após salvar, sair e carregar.
- [ ] O puzzle aceita a ordem indicada pelos símbolos do mapa, independentemente da ordem de exploração.
- [ ] O repetidor da praça só é marcado como restaurado após a interação completa (\`C2_REPEATER_ON\`).
- [ ] A mensagem adulterada é identificada com base em evidência observável (\`C2_FALSE_MESSAGE_IDENTIFIED\`).
- [ ] Os registros V-01, V-02, V-03 e V-04 são opcionais e não substituem pistas obrigatórias.
- [ ] Coletáveis já obtidos não reaparecem como não coletados após carregar.
- [ ] Mensagens importantes podem ser relidas no arquivo.
- [ ] Não há texto cortado, sobreposto ou ilegível em telas pequenas.

## 4. Inimigos comuns — encontros de campo

### Eco Isca
- [ ] Aparece apenas nos territórios definidos: Mercado Coberto e becos ligados à Praça.
- [ ] A emissão falsa tem inconsistência visual perceptível (ritmo, ícone ou origem).
- [ ] O jogador consegue comparar o sinal com a referência da praça.
- [ ] Seguir um sinal falso não leva a uma armadilha inevitável ou a um beco sem saída.
- [ ] Confirmar a origem correta faz o Eco Isca recuar.
- [ ] O encontro não abre a arena de chefe nem usa o menu de turnos.

### Nó Parasita
- [ ] Aparece na Passagem Pluvial e sala secundária de roteadores, conforme a implementação.
- [ ] O pulso anuncia visualmente a faixa que será afetada.
- [ ] O ciclo de ativação é consistente e pode ser aprendido.
- [ ] O jogador pode redirecionar a interferência por uma caixa de distribuição.
- [ ] A faixa inativa permite atravessar com segurança.
- [ ] O encontro não causa dano inevitável nem perseguição infinita.
- [ ] O encontro não abre a arena de chefe nem usa o menu de turnos.

## 5. Chefe — Repetidor: Núcleo de Transmissão

**Local previsto:** Central de Comunicações.  
**Condição de vitória:** interromper o ciclo de transmissão e liberar o Terminal Subterrâneo; não é necessário destruir a entidade.

- [ ] Existe ponto de observação e checkpoint antes da arena.
- [ ] A transição da exploração top-down para a arena lateral 2D é correta.
- [ ] O chefe é apresentado como conjunto de alto-falantes, cabos e núcleo abstrato, sem exigir forma humanoide.
- [ ] O HUD identifica chefe, Integridade/Estabilidade, fase e estado.
- [ ] ANALISAR, AÇÃO, DEFENDER e SINCRONIZAR têm descrição contextual.
- [ ] Fase 1 ensina a distinguir o padrão visual do sinal legítimo.
- [ ] ANALISAR fornece pista concreta sobre os padrões, não uma mensagem vaga.
- [ ] Fase 2 apresenta uma cópia da mensagem e permite compará-la com o registro legítimo.
- [ ] A diferença entre sinal original e falsificação não depende apenas de áudio ou cor.
- [ ] AÇÃO redireciona a transmissão apenas quando a condição necessária foi atendida.
- [ ] A fase final permite fixar a frequência correta com SINCRONIZAR.
- [ ] DEFENDER reduz de forma previsível o impacto do pulso anunciado.
- [ ] Toda ação forte é telegrafada por texto, símbolo ou animação.
- [ ] O jogador tem tempo ilimitado para escolher no modo padrão.
- [ ] Nenhum ataque remove toda a Integridade Digital de uma vez.
- [ ] Comandos incorretos dão feedback útil e permitem recuperação justa.
- [ ] A vitória atualiza \`C2_REPEATER_CONTAINED\` e libera a progressão.
- [ ] Derrota retorna ao checkpoint e preserva frequências, registros e progresso anterior.
- [ ] Sair do jogo durante a batalha não corrompe o save nem cria estado impossível.
- [ ] O retorno à exploração restaura controles, câmera e HUD corretamente.

## 6. Salvamento, flags e progressão

- [ ] Salvar na praça e carregar restaura posição e estado de progressão válidos.
- [ ] Salvar após cada frequência preserva a respectiva flag.
- [ ] Salvar após restaurar o repetidor preserva \`C2_REPEATER_ON\`.
- [ ] Salvar após conter o chefe preserva \`C2_REPEATER_CONTAINED\`.
- [ ] \`C2_TRANSFER_REVEALED\` só é ativada após a revelação ser exibida.
- [ ] Flags não são ativadas apenas por entrar numa sala ou iniciar uma cutscene.
- [ ] Carregar um save antigo ou incompleto não gera referências ausentes nem bloqueia a progressão.
- [ ] A transição para o Capítulo 3 ocorre uma única vez e mantém o estado narrativo.
- [ ] Não há softlocks ao salvar durante puzzles, encontros, menus ou transições.

## 7. Acessibilidade e controles

- [ ] Todas as mensagens faladas têm legendas.
- [ ] Toda pista sonora importante tem equivalente visual/textual.
- [ ] O puzzle continua solucionável com áudio desligado e sem fones.
- [ ] Sinal original e cópia são diferenciados por forma, texto, ritmo ou origem, não apenas por cor.
- [ ] Texto, ícones e foco de seleção permanecem legíveis.
- [ ] Tremor, flashes, distorção e volume podem ser reduzidos/desligados conforme opções do jogo.
- [ ] Não há ataques durante leitura, pausa, inventário ou cutscene.
- [ ] Teclado funciona em exploração, menus, puzzles e batalha.
- [ ] Controle físico funciona em exploração, menus, puzzles e batalha.
- [ ] Navegação por toque funciona onde a plataforma oferecer suporte.
- [ ] O foco do comando selecionado é sempre visível.
- [ ] Não há exigência de microfone, câmera, vibração ou tempo de reação.

## 8. Desempenho e estabilidade

- [ ] Todas as áreas carregam sem tela presa ou erro visível.
- [ ] Trocar entre áreas e entrar/sair da arena não duplica jogador, inimigos ou interfaces.
- [ ] Não há colisões invisíveis bloqueando rotas previstas.
- [ ] Não há inimigos presos em paredes, fora de território ou em loop de estado.
- [ ] Animações e efeitos não ocultam pistas, texto ou comandos.
- [ ] A taxa de quadros permanece estável no dispositivo/plataforma-alvo.
- [ ] Reiniciar a aplicação e carregar o save não provoca perda de progresso.

## 9. Critérios de aprovação do capítulo

O Capítulo 2 só pode ser marcado como validado quando:

- [ ] As três frequências podem ser coletadas em qualquer ordem.
- [ ] A mensagem falsa e o puzzle de roteamento são compreensíveis sem áudio.
- [ ] Eco Isca e Nó Parasita têm comportamentos e contrajogos distintos.
- [ ] O Repetidor tem três etapas legíveis e mecânica própria de autenticidade/roteamento.
- [ ] A revelação de transferência e a passagem ao Capítulo 3 funcionam.
- [ ] Save/load, checkpoints, controles e acessibilidade passam nos testes.
- [ ] Não há softlock, perda indevida de progresso ou bug bloqueador conhecido.
- [ ] Os testes foram realizados numa build identificada e os bugs críticos foram resolvidos.

## 10. Registro de execução

Preencher a cada rodada de QA:

| Campo | Registro |
|---|---|
| Data | |
| Versão/commit da build | |
| Plataforma/dispositivo | |
| Entrada testada | Teclado / controle / toque |
| Responsável | |
| Resultado geral | Aprovado / Aprovado com ressalvas / Reprovado |
| Bugs bloqueadores | |
| Evidências | |

### Modelo de bug

- **ID:** C2-QA-###
- **Área/etapa:**
- **Pré-condições e save usado:**
- **Passos para reproduzir:**
- **Resultado esperado:**
- **Resultado observado:**
- **Frequência:** Sempre / Às vezes / Uma vez
- **Severidade:** Bloqueador / Alta / Média / Baixa
- **Plataforma e método de entrada:**
- **Evidência:** captura, vídeo ou log

---
**Nota de status:** este arquivo define o que testar. A existência do checklist não comprova implementação, execução de testes ou aprovação do capítulo.

## Verificação visual obrigatória — pixel art 2D

- [ ] Todos os personagens, inimigos, chefes, objetos, tiles, cenários, partículas, efeitos, ícones e elementos de interface usam pixel art.
- [ ] Nenhum asset apresenta suavização, interpolação borrada ou aparência vetorial/3D incompatível com a direção visual.
- [ ] Sprites e tiles mantêm escala e nitidez coerentes entre tamanho nativo e escala de jogo.
- [ ] Animações preservam a leitura dos pixels e não escondem pistas, comandos ou texto.
- [ ] A interface mantém legibilidade sem abandonar a linguagem pixel art.
- [ ] O capítulo foi revisado em captura da build e no dispositivo/plataforma-alvo.

**Referência:** [Diretrizes globais de arte pixel art](DIRETRIZES_ARTE_PIXEL_ART.md). A resolução-base e a grade exatas devem seguir a configuração confirmada no projeto Godot; não inventar valores durante o QA.
