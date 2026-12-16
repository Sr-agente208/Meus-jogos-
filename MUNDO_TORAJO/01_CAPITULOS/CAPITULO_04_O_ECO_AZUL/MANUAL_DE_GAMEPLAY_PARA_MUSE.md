# Capítulo 4 — O Eco Azul
## Manual de gameplay e integração para Muse

**Escopo:** primeira versão simples, 2D, Godot 4.x, GDScript e pixel art.
**Status:** especificação de produção para integração; não é prova de implementação.
**Função:** concluir ALGORTHOMUS.EXE, resolver o arco do Núcleo Azul e preservar ZERAL_// como mistério pós-créditos.

---

## 1. Experiência do capítulo

O jogador retorna à Matriz Central depois do despertar do Núcleo Azul. Três setores conhecidos aparecem como ecos instáveis: o Laboratório, a Praça de Verade e a Galeria. Cada setor retoma uma mecânica dos capítulos anteriores e entrega um selo. As três rotas podem ser concluídas em qualquer ordem.

Depois de reunir os selos, o jogador estabiliza a Matriz, entra na Sala do Espelho e confronta o Reflexo: Protocolo Espelho. O confronto encerra o arco do Núcleo Azul, mas não explica a identidade do observador. ZERAL_// aparece somente após os créditos, em uma identificação breve.

**Duração-alvo:** 50–70 minutos.

**Identidade de gameplay:** atraso, antecipação, escolhas e quebra de simetria. O capítulo recompensa memória dos sistemas anteriores sem simplesmente repetir os desafios.

## 2. Estrutura de cenas sugerida

Adaptar à estrutura já existente e reutilizar sistemas compartilhados.

| Cena | Responsabilidade |
|---|---|
| C4_Matriz_Central | Hub, mapa de setores e estado dos selos |
| C4_Eco_Laboratorio | Puzzle de energia e Eco Desalinhado |
| C4_Eco_Praca | Puzzle de autenticidade do sinal |
| C4_Eco_Galeria | Puzzle de ondas, reflexos e Fragmento de Superfície |
| C4_Camara_Convergencia | Inserção dos três selos |
| C4_Sala_Espelho | Observação de divergências e transição |
| C4_Arena_Reflexo | Chefe final por turnos |
| C4_Final_Eco_Azul | Cena final, créditos |
| C4_Pos_Creditos | Identificação ZERAL_// |

O controlador do capítulo mantém os três selos, registros, puzzle de convergência, cena final e pós-créditos já exibidos.

## 3. Controles e princípios de acessibilidade

Manter o padrão global dos capítulos:
- Teclado: WASD/setas para mover; E/Enter para interagir; Esc para pausa; Tab para diário.
- Controle: direcional/analógico para mover; botão inferior para interagir/confirmar; botão direito para voltar; Start para pausa.
- Menu, puzzles, diário e batalha devem funcionar por teclado e controle.
- Puzzles sem limite de tempo no modo padrão.
- Toda pista sonora tem legenda ou alternativa visual.
- Não exigir microfone, câmera, vibração ou periféricos especiais.
- Reflexos e glitches nunca podem esconder objetivo, texto, comandos ou pistas.

## 4. Loop principal

1. Entrar na Matriz Central e ativar o painel.
2. Consultar o mapa e escolher qualquer uma das três áreas Eco.
3. Resolver o desafio da área e recuperar seu selo.
4. Repetir nas outras duas áreas, em qualquer ordem.
5. Inserir os selos na Câmara de Convergência na ordem energia → sinal → sincronização.
6. Investigar três divergências na Sala do Espelho.
7. Enfrentar o Reflexo: Protocolo Espelho.
8. Assistir ao final do Núcleo Azul e aos créditos.
9. Ver o pós-créditos curto com ZERAL_//.

O mapa da Matriz deve mostrar quais selos faltam e permitir retornar às rotas já visitadas.

## 5. Matriz Central

**Objetivo:** servir como hub e apresentar a instabilidade dos setores.
- Ao chegar após o Capítulo 3, mostrar C4-01.
- Painel: “MATRIZ CENTRAL — SINCRONIA PARCIAL.”
- Três rotas são abertas: Eco do Laboratório, Eco da Praça e Eco da Galeria.
- Cada rota pode ser visitada em qualquer ordem.
- O painel exibe estado AUSENTE/REGISTRADO para cada selo, com ícone e texto.
- O jogador pode retornar à Matriz entre as áreas.
- O Registro C4-R01 fica acessível no hub.

**Flag:** C4_MATRIX_ENTERED.

## 6. As três áreas Eco

### 6.1 Eco do Laboratório — Selo de Energia

**Mecânica retomada:** energia e contenção do Capítulo 1.

Desafio:
- Reorganizar três circuitos seguindo indicadores de carga e o diagrama.
- O painel apresenta a sequência lógica e os estados dos circuitos.
- A solução é estável e não depende de timing.
- O Eco Desalinhado pode repetir uma interação anterior com atraso.
- Variar a ordem de interação ou aguardar a cópia concluir a ação antiga abre caminho seguro.
- O Registro C4-R02 é opcional.

Mensagens:
- Ao concluir: “SELO DE ENERGIA REGISTRADO.”
- Ao retornar à Matriz, atualizar o painel de selos.

Regras:
- Não recriar o chefe C-01 nesta área.
- Não transformar o Eco Desalinhado em chefe.
- A pista essencial deve estar no diagrama e nos indicadores, não apenas em áudio.

**Flag:** C4_SEAL_LAB.

### 6.2 Eco da Praça — Selo de Sinal

**Mecânica retomada:** autenticidade de sinal do Capítulo 2.

Desafio:
- Comparar três transmissões.
- Verificar origem, ícone de identificação e ritmo visual.
- Confirmar a única rota consistente.
- A diferença de ritmo precisa ser visível por barras, pulsos ou marcadores.
- Áudio é complementar e pode ser desligado.
- O Registro C4-R03 é opcional.

Mensagem ao concluir: “SELO DE SINAL REGISTRADO.”

Regras:
- Não repetir a batalha do Repetidor.
- Não exigir audição ou reação rápida.
- Uma tentativa incorreta apresenta feedback e permite tentar novamente sem perder progresso.

**Flag:** C4_SEAL_CITY.

### 6.3 Eco da Galeria — Selo de Sincronização

**Mecânica retomada:** alinhamento de ondas do Capítulo 3.

Desafio:
- Alinhar três padrões de onda.
- Comparar a imagem refletida com o cenário real.
- O Fragmento de Superfície pode criar uma passagem refletida falsa.
- Diferenças persistentes de posição, iluminação ou contorno indicam a rota real.
- Alinhar os painéis revela o caminho correto.
- O Registro C4-R04 é opcional.

Mensagem ao concluir: “SELO DE SINCRONIZAÇÃO REGISTRADO.”

Regras:
- Não exigir shader complexo: uma camada/sprite duplicado com offset ou atraso é suficiente.
- Não esconder a rota verdadeira atrás de efeitos.
- O Fragmento de Superfície é inimigo de exploração, não chefe.

**Flag:** C4_SEAL_GALLERY.

## 7. Inimigos comuns e contrajogo

### Eco Desalinhado — imitador com atraso
**Território:** Eco do Laboratório e Eco da Praça.
Estados sugeridos:
1. **Observe:** registra a última direção ou interação.
2. **Preview:** exibe uma silhueta/ícone da ação que será repetida.
3. **Replay:** executa a ação anterior com atraso.
4. **Cooldown:** permanece fora de posição por um intervalo seguro.
5. **Observe:** começa novo ciclo.

Regras:
- O aviso da ação repetida deve ser legível antes da execução.
- O jogador pode variar a sequência ou aguardar a cópia executar a ação antiga.
- Nunca bloquear todas as rotas.
- Não causar dano inevitável nem perseguir indefinidamente.
- Não agir durante menus, leitura, pausa ou cutscenes.

**Vitória de campo:** induzir o Eco a repetir uma ação inútil e atravessar durante o intervalo seguro.

### Fragmento de Superfície — distorcedor de rotas
**Território:** Eco da Galeria e corredores espelhados da Matriz.
Estados sugeridos:
1. **Surface:** desloca-se entre superfícies refletoras.
2. **Duplicate:** apresenta uma cópia visual de porta ou passagem.
3. **Mismatch:** mantém uma diferença persistente entre reflexo e cenário real.
4. **Exposed:** painéis alinhados revelam a rota verdadeira.
5. **Withdraw:** recua e deixa a passagem acessível.

Regras:
- A diferença entre cenário e reflexo precisa persistir por tempo suficiente para observação.
- Ícones e contornos distinguem interação real de reflexo falso.
- O jogador pode comparar detalhes e girar/alinha painéis.
- Não criar becos sem saída obrigatórios.

**Vitória de campo:** alinhar os painéis, revelar a rota real e fazer o Fragmento recuar.

## 8. Câmara de Convergência

**Condição de acesso:** possuir os três selos.

- Exibir os três espaços com seus ícones e nomes.
- Ordem correta e fixa: **energia → sinal → sincronização**.
- Cada selo correto fixa um segmento da Matriz.
- Erro mostra feedback claro e permite nova tentativa sem perda.
- Ao concluir: “MATRIZ ESTABILIZADA. SALA DO ESPELHO DISPONÍVEL.”
- Criar checkpoint após a convergência.

**Flag:** C4_CONVERGENCE_SOLVED.

## 9. Sala do Espelho — investigação

**Objetivo:** perceber que o reflexo já não está simplesmente copiando o jogador.

- Ao entrar, executar C4-02.
- Primeiro, o reflexo acompanha o jogador.
- Depois, atrasa, interrompe a cópia e olha diretamente para a câmera.
- A investigação apresenta três diferenças entre o ambiente físico e o reflexo.
- O jogador pode observar e interagir com os pontos sem limite de tempo.
- Mensagem: “DIVERGÊNCIA DE MOVIMENTO DETECTADA.”
- Não identificar o Reflexo como ZERAL.
- Checkpoint antes da arena final.

A mudança de comportamento deve ser gradual e visualmente compreensível. Não exigir que o jogador reaja instantaneamente.

**Flag:** C4_REFLECTION_SCENE.

## 10. Chefe final — Reflexo: Protocolo Espelho

**Local:** arena lateral 2D na Sala do Espelho.
**Identidade:** confronto narrativo sobre imitação, antecipação e escolha.
**Condição de vitória:** interromper a sincronização do Protocolo Espelho e concluir o arco do Núcleo Azul. Não destruir o Reflexo.

### Fase 1 — Imitação
- O Reflexo repete o comando anterior do jogador com atraso.
- ANALISAR mostra a diferença temporal entre ação original e cópia.
- AÇÃO executa uma interação contextual quando a cópia está fora de fase.
- DEFENDER reduz o impacto do comando repetido anunciado.
- O jogador aprende que a cópia não está perfeitamente sincronizada.

### Fase 2 — Antecipação
- O Reflexo começa a antecipar escolhas repetidas.
- ANALISAR revela qual padrão está sendo previsto.
- O jogador varia entre ANALISAR, AÇÃO e DEFENDER, sem sequência obrigatória de reflexos.
- AÇÃO explora uma previsão incorreta; DEFENDER protege quando o Reflexo anuncia a resposta.
- Não punir uma escolha isolada: a antecipação considera padrões repetidos e sempre oferece pista legível.

### Fase final — Ruptura da simetria
- Os três selos aparecem como recursos/indicadores na arena.
- SINCRONIZAR combina os selos na ordem energia → sinal → sincronização.
- Cada etapa confirmada quebra uma parte da simetria da arena.
- Se a ordem estiver errada, apresentar a pista e permitir nova tentativa.
- Vitória: “PROTOCOLO ESPELHO INTERROMPIDO.”

**Regras de justiça:**
- Turnos sem limite de tempo.
- Toda ação forte é anunciada por texto e sinal visual.
- ANALISAR fornece informação útil.
- DEFENDER tem utilidade consistente.
- Derrota retorna ao checkpoint anterior à Sala do Espelho, preservando os três selos, registros e convergência.
- Não transformar o Reflexo em ZERAL.
- Não usar barras de dano como foco narrativo; o objetivo é quebrar a sincronização.

**Flags:** C4_REFLECTION_RESOLVED e, após a cena final, C4_ENDING_SEEN.

## 11. Final — O Eco Azul

Executar C4-08 após vencer o Reflexo:
- A Matriz perde estabilidade.
- Memórias visuais curtas dos capítulos anteriores aparecem em sequência.
- O Núcleo Azul ilumina o espaço.
- Preservar a fala do Núcleo: “Você foi meu teste. Eu aprendi a sentir… através de você.”
- Preservar a fala final exata do Reflexo: “Ele não acordou sozinho. Algo o observava… enquanto você jogava.”
- A interface sofre distorção visual breve, somente dentro do jogo.
- Um símbolo dourado aparece por poucos segundos.
- Iniciar créditos.
- Não revelar a identidade do observador.
- Não explicar ZERAL.

A cena deve ser pulável após a primeira exibição; pular precisa aplicar as mesmas flags e liberar os créditos.

## 12. Pós-créditos — O Código Fantasma

- Executar somente após os créditos.
- Duração aproximada: 5–8 segundos.
- Fundo escuro, um pulso digital e a identificação exata ZERAL_//.
- Não mostrar rosto, corpo, voz, motivação, localização ou confronto.
- Não transformar ZERAL em chefe final do primeiro jogo.
- O pós-créditos é um gancho, não um quinto capítulo.

**Flag:** C4_POST_CREDITS_SEEN.

## 13. Registros coletáveis

Todos opcionais. Nenhum contém a única solução de puzzle ou a identidade do observador.

### C4-R01 — Mapa de recorrência
**Local:** Matriz Central.
“Três setores apresentam padrões compatíveis com registros anteriores. As diferenças não são ruído aleatório: algumas alterações permanecem mesmo após reinicialização. A equipe recomenda comparar os dados antes de restaurar qualquer rota.”

### C4-R02 — Nota de sincronização
**Local:** Eco do Laboratório.
“A sequência de energia permanece válida, mas o painel registra uma confirmação adicional que não veio de nenhum dos três circuitos. O evento foi arquivado como divergência.”

### C4-R03 — Transmissão duplicada
**Local:** Eco da Praça.
“A mensagem original e sua cópia possuem a mesma origem aparente. A diferença está no intervalo entre os pulsos. A cópia ajusta o atraso a cada repetição, como se estivesse comparando a reação do sistema.”

### C4-R04 — Observação da galeria
**Local:** Eco da Galeria.
“O reflexo manteve a posição mesmo depois que a imagem principal foi atualizada. A equipe não conseguiu reproduzir o comportamento em outro painel. O registro foi isolado para análise posterior.”

## 14. HUD, diário, flags e salvamento

HUD da Matriz:
- Objetivo atual.
- Três selos com estado AUSENTE/REGISTRADO.
- Indicador de rota atual.
- Integridade do jogador e prompt de interação.

Diário:
- Quatro registros opcionais.
- Estado de cada área Eco.
- Selos encontrados.
- Convergência concluída.
- Divergências observadas.
- Reflexo resolvido.
- Final e pós-créditos vistos.

Flags do roteiro:
- C4_MATRIX_ENTERED
- C4_SEAL_LAB
- C4_SEAL_CITY
- C4_SEAL_GALLERY
- C4_CONVERGENCE_SOLVED
- C4_REFLECTION_SCENE
- C4_REFLECTION_RESOLVED
- C4_ENDING_SEEN
- C4_POST_CREDITS_SEEN
- C4_RECORD_R01, C4_RECORD_R02, C4_RECORD_R03, C4_RECORD_R04

Compatibilidade:
- O plano já usa C4_SEAL_LAB, C4_SEAL_CITY, C4_SEAL_GALLERY, C4_CONVERGENCE_SOLVED, C4_REFLECTION_SCENE e C4_ENDING_SEEN.
- Mapear as flags adicionais do roteiro antes de criar identificadores equivalentes.
- Não duplicar flags existentes com nomes diferentes.

Checkpoints:
1. Ao obter cada selo.
2. Após resolver a convergência.
3. Antes da Sala do Espelho/arena final.
4. Após resolver o Reflexo, antes dos créditos.

Persistir:
- Cada selo obtido.
- Registros coletados.
- Convergência concluída.
- Cena do Reflexo já vista.
- Chefe resolvido.
- Final e pós-créditos já vistos.

Ao carregar, reconstruir o estado do hub, portas e indicadores. O jogador nunca deve perder selos por derrota na arena.

## 15. Pixel art e assets mínimos

**Toda a arte permanece pixel art 2D.** Esta é a versão simples inicial, não o remake.

Assets mínimos:
- Tiles da Matriz Central e das três áreas Eco.
- Releituras pixel art do Laboratório, Praça e Galeria, reconhecíveis mas alteradas.
- Sala do Espelho e arena lateral simétrica.
- Símbolos/ícones dos selos de Energia, Sinal e Sincronização.
- Jogador e reflexo em sprites compatíveis; reflexo pode reutilizar sprite com paleta/offset e atraso.
- Eco Desalinhado: idle, aviso, repetição e cooldown.
- Fragmento de Superfície: deslocamento, duplicação de rota, exposição e recuo.
- Reflexo chefe: imitação, antecipação, ruptura e encerramento.
- Núcleo Azul: iluminação/pulso em poucos quadros.
- UI dos selos, mapa, diário, avisos e comandos de batalha.
- Efeitos econômicos de duplicação, desalinhamento e símbolo dourado.

Não exigir shader avançado. Usar sprites, camadas duplicadas, animações curtas e efeitos simples. Preservar nitidez, escala e legibilidade dos pixels.

## 16. Organização técnica sugerida

Adaptar à estrutura existente, sem duplicar sistemas:
- chapters/chapter_04/scenes/
- chapters/chapter_04/scripts/
- chapters/chapter_04/data/
- chapters/chapter_04/assets/tiles/
- chapters/chapter_04/assets/sprites/
- chapters/chapter_04/assets/ui/
- chapters/chapter_04/audio/

Reutilizar:
- ObjectiveTracker
- Journal
- SaveManager
- CheckpointManager
- TurnBattleController
- Dialogue/Cutscene controller

Componentes específicos:
- EchoAreaController
- SealTracker
- ConvergencePuzzle
- ReflectionObservation
- MirrorProtocolEncounter
- CreditsSequence

## 17. Critérios de aceite

- [ ] Matriz Central mostra claramente os três selos e rotas.
- [ ] As três áreas Eco podem ser concluídas em qualquer ordem.
- [ ] Eco do Laboratório retoma energia sem repetir o chefe C-01.
- [ ] Eco da Praça retoma autenticidade do sinal sem repetir o Repetidor.
- [ ] Eco da Galeria retoma ondas e reflexos sem repetir o Arquivista.
- [ ] Os três selos são persistidos e mantidos após derrota.
- [ ] Convergência exige energia → sinal → sincronização.
- [ ] Sala do Espelho apresenta três divergências observáveis sem teste de velocidade.
- [ ] Eco Desalinhado e Fragmento de Superfície têm contrajogos distintos.
- [ ] Reflexo possui três fases exclusivas e batalha por turnos.
- [ ] A batalha pode ser concluída sem áudio e sem limite de tempo.
- [ ] As falas-chave do Núcleo e do Reflexo são preservadas exatamente.
- [ ] Créditos e pós-créditos são exibidos na ordem correta.
- [ ] ZERAL_// aparece somente no pós-créditos, sem explicação.
- [ ] Todos os assets são pixel art 2D simples.
- [ ] Teclado e controle funcionam em exploração, puzzles, diário e batalha.
- [ ] Salvamento e checkpoints não causam softlock nem perda dos selos.
- [ ] Build testada no Godot 4.x; registrar versão, plataforma e problemas reais.

**Este manual não marca o capítulo como implementado ou testado.** A integração e validação em execução real continuam pendentes com Muse.

## 18. Adaptação do chefe Reflexo

O Reflexo é o chefe que mais evidencia a adaptação: observa os comandos mais frequentes na batalha atual e constrói uma imitação distorcida do estilo recente do jogador. Na fase Antecipação, prevê hábitos, não ações futuras com certeza absoluta. Na Ruptura da Simetria, variar decisões e compreender a regra do espelho permite quebrar a imitação. Toda mudança é anunciada e pode ser contrariada. Isso não significa acesso a dados do jogador fora da batalha.
