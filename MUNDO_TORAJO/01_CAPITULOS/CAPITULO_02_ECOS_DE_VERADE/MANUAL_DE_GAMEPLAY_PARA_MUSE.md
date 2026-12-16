# Capítulo 2 — Ecos de Verade
## Manual de gameplay e integração para Muse

**Escopo:** primeira versão simples, 2D, Godot 4.x, GDScript e pixel art.
**Tipo:** especificação de implementação. Complementa o plano de produção e o roteiro narrativo; não os substitui.
**Prioridade:** construir uma cidade pequena, conectada e legível. Não ampliar o mapa com ruas vazias nem antecipar o remake.

---

## 1. Experiência que o capítulo deve entregar

O jogador sai do elevador do Capítulo 1 e chega à cidade evacuada de Verade. A Praça Central funciona como hub seguro de orientação. Três rotas — Biblioteca, Mercado e Estação — fornecem fragmentos de frequência em ordem flexível. A Central de Comunicações permite reconstruir o sinal; a Passagem Pluvial conduz ao Terminal Subterrâneo. O confronto com o Repetidor revela que o experimento foi transferido.

**Duração-alvo:** 50–70 minutos na primeira partida, conforme o plano de produção. Não alongar com backtracking vazio.

**Identidade de gameplay:** investigar a origem e a autenticidade de mensagens. A tensão vem de informação falsificada, não de perseguições longas.

## 2. Estrutura de cenas sugerida

Adaptar à estrutura existente; não duplicar sistemas ou cenas funcionais.

| Cena | Responsabilidade |
|---|---|
| C2_Estacao_Servico | Saída do elevador, orientação e fragmento da Estação |
| C2_Praca_Central | Hub, mapa público e estado das três frequências |
| C2_Biblioteca | Investigação de evacuação e fragmento da Biblioteca |
| C2_Mercado | Alto-falantes, Eco Isca e fragmento do Mercado |
| C2_Central_Comunicacoes | Roteador, Repetidor da praça e arena do chefe |
| C2_Passagem_Pluvial | Travessia de risco, Nó Parasita e checkpoint |
| C2_Terminal_Subterraneo | Mensagem falsa, revelação da transferência e saída |

Controlador persistente do capítulo:
- Estado das três frequências.
- Estado do repetidor público.
- Estado do roteador.
- Mensagem falsa identificada.
- Estado do Nó Parasita, se neutralizado.
- Chefe contido e revelação vista.
- Diário, coletáveis e checkpoints.

## 3. Controles e interação

Manter os controles globais do Capítulo 1:
- Teclado: WASD/setas para mover; E/Enter para interagir; Esc para pausa; Tab para diário.
- Controle: analógico/direcional para mover; botão inferior para interagir/confirmar; botão direito para voltar; Start para pausa.
- Todas as ações essenciais devem funcionar sem mouse.
- Interações mostram ícone pixelado e texto curto.
- Puzzles podem ser pausados; nenhuma pista depende exclusivamente de áudio.

## 4. Loop principal

1. Retornar à Praça Central e consultar o mapa.
2. Escolher uma rota disponível: Biblioteca, Mercado ou Estação.
3. Encontrar pista, resolver tarefa local e obter fragmento de frequência.
4. Repetir até obter os três fragmentos.
5. Restaurar o repetidor da praça e abrir a Central de Comunicações.
6. Resolver o roteador e identificar a mensagem falsa.
7. Atravessar a Passagem Pluvial, lidar com o Nó Parasita e ativar checkpoint.
8. Conter o chefe Repetidor na arena lateral por turnos.
9. Abrir o Terminal Subterrâneo e assistir à revelação.
10. Salvar progresso e liberar a transição para o Capítulo 3.

A Praça deve sempre indicar quais fragmentos faltam. As três rotas podem ser concluídas em qualquer ordem.

## 5. Progressão detalhada por área

### 5.1 Estação de Serviço
**Função:** transição entre capítulos e tutorial de navegação urbana.
- Começar junto ao elevador do Capítulo 1.
- Exibir sinalização da Praça Central e um mapa simplificado.
- O Registro V-02 fica no armário de manutenção e é opcional.
- Fragmento da Estação obtido ao alinhar três indicadores de pulso no painel local.
- A sequência correta está representada por símbolos no mapa e no próprio painel; não exigir audição.
- A área conduz à Praça Central sem becos sem saída.

**Feedback:** “FREQUÊNCIA DA ESTAÇÃO REGISTRADA.”

**Flags:** C2_FREQ_STATION e C2_RECORD_V02 quando o registro for lido.

### 5.2 Praça Central — hub
**Função:** orientar e conectar as três rotas.
- Torre de relógio parada como marco visual.
- Mapa público com rotas para Biblioteca, Mercado e Estação.
- Central de Comunicações inicialmente bloqueada.
- Painel mostra três espaços de frequência; cada espaço muda de estado ao obter o fragmento.
- O jogador pode voltar a qualquer rota antes de seguir à Central.
- O Registro V-01 está na Biblioteca, não deve ser deslocado para a praça.

**Condição de progressão:** C2_FREQ_LIBRARY, C2_FREQ_MARKET e C2_FREQ_STATION.

### 5.3 Biblioteca Municipal
**Função:** ensinar leitura de registros e sequência de sinais.
- Espaço compacto com balcão, estantes e mesa de atendimento.
- O Registro V-01 é opcional e informa que a evacuação começou por ordem da administração de rede.
- Puzzle local: localizar três fichas de sinal entre documentos; cada ficha tem símbolo e padrão de pulsos impresso.
- Comparar os símbolos com o mapa público da Praça.
- Inserir a sequência no leitor da biblioteca para recuperar o fragmento.
- Erro apenas reinicia a entrada do puzzle, sem dano ou consumo de item.

**Feedback:** “FREQUÊNCIA DA BIBLIOTECA REGISTRADA.”

### 5.4 Mercado Coberto
**Função:** introduzir a falsificação de mensagens e o Eco Isca.
- Corredores curtos entre bancas, sala de alto-falantes e pequeno depósito.
- O Registro V-03 fica na sala dos alto-falantes.
- Ao ativar o alto-falante, reproduzir a gravação: “Atenção. A passagem norte está liberada.”
- Uma cópia repete a frase com pulso visual fora do compasso e ícone de origem invertido.
- O jogador deve comparar o indicador de origem e a sequência visual; áudio é complementar.
- Encontrar e ativar o alto-falante de origem verdadeira.
- Ao confirmar a fonte legítima, o Eco Isca recua e o fragmento do Mercado é registrado.

**Feedback:** “FONTE CONFIRMADA. FREQUÊNCIA DO MERCADO REGISTRADA.”

**Regra:** a frase “O caminho está livre.” do plano de produção pode ser usada como mensagem do Repetidor na praça; não substituir a fala específica da gravação do Mercado sem atualizar o roteiro.

### 5.5 Central de Comunicações
**Função:** reunir as três frequências, ativar o repetidor e resolver o roteamento.
- A entrada libera quando os três fragmentos estão registrados.
- O painel do repetidor público apresenta os símbolos na ordem do mapa da cidade.
- Inserir as três frequências nessa ordem; a interface mostra os símbolos, não depende de cor.
- Após ativar, o mapa revela a Central e as rotas de manutenção.
- Puzzle do roteador: girar módulos para conectar entrada, repetidor e saída sem cruzar linhas incompatíveis.
- Limite de movimentos é opcional e desligado no modo padrão.
- Feedback mostra o sinal percorrendo cabos e acendendo pontos do mapa.
- O Registro V-04 fica no Terminal Subterrâneo, não nesta sala.
- A arena do Repetidor fica na área interna da Central, após o jogador identificar a mensagem falsa e preparar o roteamento.

**Feedback:** “ROTA DE MANUTENÇÃO RESTAURADA.”

### 5.6 Passagem Pluvial
**Função:** travessia de risco e encontro de campo com Nó Parasita.
- Trecho curto com duas ou três zonas de piso sinalizadas.
- O Nó Parasita cria pulsos em faixas do chão; cada pulso tem aviso visual antes de ativar.
- O jogador pode redirecionar a interferência por caixas de distribuição, criando uma faixa segura.
- A solução não exige velocidade; o padrão pode ser observado antes de atravessar.
- O Nó Parasita recua/desliga quando sua fonte é desconectada; não iniciar batalha por turnos.
- Ativar checkpoint depois da travessia e antes do acesso final.
- A rota retorna ao Terminal Subterrâneo e não pode criar softlock.

**Regra:** o dano, se houver no protótipo, deve ser moderado e nunca instantâneo. Preferir empurrão/atraso e retorno ao último ponto seguro.

### 5.7 Terminal Subterrâneo
**Função:** identificar a mensagem falsa, enfrentar o Repetidor e entregar a revelação principal.
- Antes da arena, comparar duas gravações com a mesma frase.
- Uma gravação contém o padrão de ruído do repetidor defeituoso; a interface apresenta a forma de onda/símbolo para comparação.
- A solução correta identifica a mensagem não confiável e define C2_FALSE_MESSAGE_IDENTIFIED.
- Após conter o Repetidor, o terminal desperta e mostra o registro de transferência.
- Texto exato, em duas linhas:
  “O EXPERIMENTO NÃO FOI INTERROMPIDO.”
  “ELE FOI TRANSFERIDO.”
- Destino parcial: “SETOR CENTRAL — ACESSO RESTRITO”.
- O restante do endereço permanece corrompido.
- A porta abre para o caminho do Capítulo 3.

**Regra:** não explicar quem autorizou a transferência, quem observa o Núcleo ou a origem da anomalia.

## 6. Inimigos e contrajogo

### Eco Isca — Mercado Coberto e becos da Praça
**Papel:** ameaça de informação falsa; não é chefe.
Estados sugeridos:
1. **Dormant:** sinal falso ainda não emitido.
2. **Broadcast:** reproduz aviso ou passos com origem aparente.
3. **Mislead:** o ícone de origem e o ritmo visual não correspondem à fonte real.
4. **Exposed:** jogador verifica o alto-falante verdadeiro ou compara o registro.
5. **Retreat:** ameaça recua e a rota fica segura.

Regras:
- Nunca enviar o jogador para uma rota obrigatória sem saída.
- Mensagens falsas não podem ser a única fonte de instrução essencial.
- Sempre apresentar uma pista visual verificável.
- Neutralizar significa identificar/desativar a fonte, não derrotar por dano.

### Nó Parasita — Passagem Pluvial e sala secundária de roteadores
**Papel:** ameaça territorial de interferência.
Estados sugeridos:
1. **Idle:** caixas e cabos em baixa atividade.
2. **Warning:** marcações no piso indicam a faixa prestes a pulsar.
3. **Pulse:** faixa fica perigosa por um intervalo anunciado.
4. **Recovery:** faixa desativa e pode ser atravessada.
5. **Disconnected:** fonte redirecionada; ameaça encerrada.

Regras:
- Não perseguir o jogador.
- Não exigir reflexos rápidos.
- Permitir observar ciclos antes de atravessar.
- Mostrar perigo por padrão, ícone e texto, além de cor.
- Não converter o Nó Parasita em chefe.

## 7. Chefe — Repetidor: Núcleo de Transmissão

**Local:** arena lateral 2D na Central de Comunicações.
**Representação:** conjunto de alto-falantes, cabos e núcleo abstrato; não criar personagem humanoide sem aprovação.
**Condição de entrada:** três frequências obtidas, repetidor público ativado, roteamento preparado e mensagem falsa identificada.
**Objetivo:** interromper o ciclo de transmissão e abrir o Terminal Subterrâneo. Não destruir a entidade.

### Fase 1 — Eco
- O Repetidor apresenta três padrões visuais de pulso.
- ANALISAR revela uma característica do sinal verdadeiro.
- AÇÃO seleciona o canal correspondente.
- DEFENDER reduz o pulso de interferência anunciado.
- Ao acertar a origem, avançar para Falsificação.

### Fase 2 — Falsificação
- O chefe apresenta mensagem legítima e cópia adulterada.
- ANALISAR permite comparar o padrão com o registro encontrado na cidade.
- AÇÃO marca a transmissão não confiável.
- Se errar, o chefe repete a pista em nova ordem; não retirar progresso já conquistado.
- SINCRONIZAR fica disponível quando a origem correta estiver identificada.

### Fase final — Redirecionamento
- O Repetidor anuncia o canal que tentará ocupar.
- AÇÃO redireciona a transmissão para a linha de manutenção.
- DEFENDER reduz o pulso de interferência.
- SINCRONIZAR fixa a frequência correta e encerra o ciclo.
- Vitória: “TRANSMISSÃO INTERROMPIDA. ACESSO SUBTERRÂNEO LIBERADO.”

Regras de justiça:
- Turnos sem limite de tempo no modo padrão.
- Toda ação forte é anunciada.
- ANALISAR fornece pistas concretas.
- A derrota retorna ao checkpoint anterior à arena, preservando frequências, registros e puzzles.
- Não repetir a mecânica do Arquivista (ordenação de memória) nem a do C-01 (válvulas/pressão).

## 8. HUD, mapa e diário

HUD de exploração:
- Integridade do jogador.
- Objetivo atual.
- Ícone contextual de interação.
- Indicador discreto de frequência ao obter fragmento.
- Avisos de zona de pulso.

Mapa da cidade:
- Praça Central como ponto de referência.
- Três rotas com estado: não visitada, pista encontrada, frequência registrada.
- Central bloqueada até as três frequências.
- Rota subterrânea exibida após o roteamento.

Diário:
- Objetivos ativos/concluídos.
- Mensagens e gravações já encontradas.
- Registros V-01 a V-04.
- Pistas de origem/ritmo visual descobertas.
- Não revelar automaticamente qual gravação é falsa antes de o jogador comparar.

Na arena:
- Nome “REPETIDOR — NÚCLEO DE TRANSMISSÃO”.
- Integridade/Estabilidade.
- Fase atual.
- Quatro comandos: ANALISAR, AÇÃO, DEFENDER, SINCRONIZAR.
- Avisos textuais e visuais de cada transmissão.

## 9. Flags, checkpoints e persistência

Usar os identificadores já documentados:
- C2_ENTERED_VERADE
- C2_FREQ_LIBRARY
- C2_FREQ_MARKET
- C2_FREQ_STATION
- C2_REPEATER_ON
- C2_FALSE_MESSAGE_IDENTIFIED
- C2_REPEATER_CONTAINED
- C2_TRANSFER_REVEALED
- C2_RECORD_V01, C2_RECORD_V02, C2_RECORD_V03, C2_RECORD_V04

Não criar variações de maiúsculas/minúsculas nem duplicar flags equivalentes já existentes.

Checkpoints:
1. Ao restaurar o repetidor público na praça.
2. Antes da Passagem Pluvial.
3. Antes da arena do Repetidor, se o ponto anterior não for suficientemente próximo.

Ao carregar:
- Repor o jogador num ponto seguro.
- Manter as frequências obtidas.
- Manter registros coletados.
- Reaplicar o estado de portas, mapa e roteador.
- Não repetir cutscenes já concluídas.
- Se a batalha for reiniciada, manter o estado de puzzles externos.

## 10. Pixel art e assets mínimos

**Pixel art 2D obrigatória.** Escopo visual simples para a primeira versão. Não produzir remake, modelos 3D, ilustrações vetoriais suavizadas ou shaders avançados como requisito.

Assets mínimos:
- Tiles de rua, praça, biblioteca, mercado, estação, central, passagem pluvial e terminal.
- Jogador: idle, caminhada em quatro direções e interação.
- Eco Isca: emissor/ícone de sinal, pulso falso e recuo; pode ser entidade ambiental sem sprite completo.
- Nó Parasita: nó/cabo, aviso, pulso e estado desconectado.
- Repetidor: conjunto de alto-falantes, cabos e núcleo abstrato com estados de fase.
- Props: torre de relógio, mapa público, estantes, bancas, rádios, alto-falantes, caixas de distribuição, roteadores, terminais e documentos.
- UI: mapa de rotas, três espaços de frequência, ícones de origem, formas de onda pixeladas, diário, avisos e menu de batalha.
- Efeitos: interferência em pequenos blocos, pulso de sinal e luzes de emergência.

Manter escala e grade consistentes com o Capítulo 1. Efeitos de glitch nunca podem ocultar texto, mapa, pistas ou comandos.

## 11. Organização técnica sugerida

Adaptar à estrutura atual do projeto; não duplicar sistemas já existentes.

- chapters/chapter_02/scenes/
- chapters/chapter_02/scripts/
- chapters/chapter_02/data/
- chapters/chapter_02/assets/tiles/
- chapters/chapter_02/assets/sprites/
- chapters/chapter_02/assets/ui/
- chapters/chapter_02/audio/

Reutilizar componentes compartilhados do Capítulo 1:
- Interactable
- ObjectiveTracker
- Journal
- SaveManager
- CheckpointManager
- TurnBattleController

Adicionar dados específicos do capítulo:
- CityRouteState
- FrequencyFragment
- SignalSource
- RouterModule
- BroadcastPattern

Preferir dados configuráveis e sinais a referências rígidas entre cenas. Preservar nomes/estruturas já funcionais do protótipo e documentar o mapeamento.

## 12. Critérios de aceite

- [ ] O jogador sai da estação e entende a Praça como hub.
- [ ] Biblioteca, Mercado e Estação podem ser concluídos em qualquer ordem.
- [ ] Cada rota fornece exatamente um fragmento de frequência obrigatório.
- [ ] O mapa mostra os três estados sem depender apenas de cor.
- [ ] A Central só abre após os três fragmentos.
- [ ] O roteador possui feedback claro e não exige limite de movimentos.
- [ ] A mensagem falsa pode ser identificada sem áudio.
- [ ] Eco Isca é ameaça de informação e não conduz a becos sem saída inevitáveis.
- [ ] Nó Parasita é ameaça territorial previsível, não chefe.
- [ ] O Repetidor tem três fases próprias em batalha lateral por turnos.
- [ ] A batalha não copia a mecânica do C-01 ou do Arquivista.
- [ ] Checkpoints preservam frequências, registros e puzzles.
- [ ] Os quatro registros são opcionais e consultáveis no diário.
- [ ] A revelação usa exatamente “O EXPERIMENTO NÃO FOI INTERROMPIDO. ELE FOI TRANSFERIDO.”
- [ ] O destino parcial é “SETOR CENTRAL — ACESSO RESTRITO”.
- [ ] Toda pista sonora possui equivalente visual/textual.
- [ ] Todos os assets são pixel art 2D simples.
- [ ] Teclado e controle funcionam na exploração, puzzles, diário e batalha.
- [ ] Build aberta e testada no Godot 4.x; registrar versão, plataforma e bugs.

**Não declarar o capítulo implementado ou testado apenas pela existência deste manual.** A integração no projeto e a validação em execução real continuam pendentes.

## 13. Adaptação do chefe Repetidor

O Repetidor observa hábitos do jogador e tenta criar ecos ou atrasos dos comandos recorrentes, sempre com aviso antes do efeito. A variação de decisões quebra a previsibilidade do sinal. A adaptação reforça Eco, Falsificação e Redirecionamento sem criar uma fase extra, copiar ações sem contrajogo ou punir uma escolha isolada.
