# Capítulo 1 — O Primeiro Contato
## Manual de gameplay e integração para Muse

**Escopo:** primeira versão simples, 2D, Godot 4.x, GDScript e pixel art.
**Tipo:** especificação de implementação. Complementa o plano de produção e o roteiro narrativo; não os substitui.
**Prioridade:** construir uma fase jogável completa, legível e estável antes de adicionar polimento de remake.

---

## 1. Experiência que o capítulo deve entregar

O jogador chega a um complexo de pesquisa sem comunicação, aprende a explorar, encontra registros contraditórios, restaura energia, observa a corrupção, estabiliza o sistema C-01 e escapa do Vigia até o elevador.

A progressão deve ser compreensível sem marcadores excessivos. O ambiente e o diário ensinam o que fazer.

**Duração-alvo já definida:** 45–60 minutos na primeira partida. Não alongar artificialmente com corredores vazios.

## 2. Estrutura de cenas sugerida

Organizar em cenas pequenas para facilitar manutenção:

| Cena | Responsabilidade |
|---|---|
| C1_Patio | Entrada, tutorial de movimento e portão |
| C1_Recepcao | Terminal, mapa e primeiro registro |
| C1_Arquivo | Registros e puzzle cronológico |
| C1_Energia | Disjuntores, Faísca e porta corta-fogo |
| C1_Laboratorio | Válvulas, janela de observação e acesso à contenção |
| C1_Arena_C01 | Confronto lateral por turnos |
| C1_Corredor_Servico | Perseguição curta do Vigia |
| C1_Elevador | Cena final e transição |

Criar uma cena persistente de capítulo ou controlador de progresso para flags, diário e estado de checkpoints. Evitar copiar lógica de progresso em cada sala.

## 3. Controles e interação

**Teclado:**
- WASD ou setas: mover.
- E ou Enter: interagir.
- Esc: pausa.
- Tab: diário/objetivos.

**Controle:**
- Analógico esquerdo ou direcional: mover.
- A / botão inferior: interagir e confirmar.
- B / botão direito: voltar.
- Start: pausa.
- Menu/Back: diário, se disponível no mapeamento da plataforma.

**Regra:** todas as ações essenciais devem funcionar sem mouse. Exibir os ícones corretos conforme o dispositivo detectado. Permitir remapeamento se a estrutura atual já suportar.

**Interação contextual:** mostrar um pequeno ícone pixelado e texto curto quando o jogador estiver perto de um objeto utilizável. Não exigir precisão milimétrica.

## 4. Loop de exploração

1. Entrar numa área e reconhecer saídas, objetos e sinais.
2. Ler uma pista ambiental ou documento.
3. Interagir com terminal, painel ou objeto.
4. Resolver uma tarefa curta.
5. Atualizar diário e estado do mundo.
6. Liberar uma rota ou apresentar uma nova informação.

O jogador deve conseguir rever objetivos e registros. Não esconder uma informação obrigatória em texto opcional.

## 5. Progressão por área

### 5.1 Pátio de recepção
**Objetivo:** ensinar movimento e interação.
- Começar com espaço seguro e poucos objetos.
- A primeira placa interativa explica o botão de interação.
- A cutscene C1-01 termina e devolve o controle.
- O portão atrás do jogador fecha como evento narrativo, sem bloquear uma rota necessária.
- Saída principal leva à recepção.

**Condição de saída:** terminal da recepção localizado, não é necessário coletável.

### 5.2 Recepção administrativa
**Objetivo:** ensinar terminal, mapa e diário.
- Um terminal obrigatório fornece mapa parcial.
- O Registro C1-R01 é opcional e fica em local fácil de notar.
- O terminal aponta para o Arquivo Técnico.
- Uma porta sem energia apresenta mensagem clara; não parecer bug.

**Condição de progressão:** C1_MAP_RECEIVED.

### 5.3 Arquivo técnico
**Objetivo:** ensinar investigação e ordenação.
- Três registros obrigatórios para a sequência principal; o quarto documento do conjunto pode ser opcional se já estiver posicionado conforme o roteiro.
- Cada registro mostra carimbo/identificador legível em texto e símbolo, nunca só por cor.
- O terminal permite reabrir registros encontrados.
- O puzzle ordena os três registros relevantes; erro não causa dano nem consome item.
- Ao resolver, o terminal entrega a credencial/código do laboratório e atualiza o diário.

**Feedback:** “TRÊS REGISTROS LOCALIZADOS. ORDEM CRONOLÓGICA RESTAURADA.” Não revelar a solução antes da tentativa.

**Condição de progressão:** C1_ARCHIVE_SOLVED e C1_LAB_ACCESS.

### 5.4 Sala de energia
**Objetivo:** restaurar alimentação auxiliar e aprender a ler perigos de área.
- O painel apresenta três circuitos: baixa, média e alta carga.
- A pista escrita indica menor consumo para maior.
- Sequência correta: baixa → média → alta.
- Erro reinicia apenas o painel.
- Ao completar, luzes de rota acendem e o mapa/diário atualiza.
- A Faísca Errante percorre canaletas em pulsos previsíveis. Um aviso luminoso antecede a zona perigosa.
- O disjuntor auxiliar opcional permite isolar a faixa; a ação emite som e pode alterar a atenção do Vigia em áreas conectadas, se essa ligação já existir no protótipo.
- A porta corta-fogo passa a responder ao painel após a energia ser restaurada.

**Condição de progressão:** C1_POWER_ON. Isolar a Faísca é opcional e nunca bloqueia o capítulo.

### 5.5 Laboratório de contenção
**Objetivo:** mostrar a corrupção e preparar o encontro C-01.
- Exigir credencial e energia auxiliar.
- O puzzle de válvulas usa três símbolos e um diagrama próximo.
- Cada válvula selecionada recebe feedback textual e visual.
- Erro permite nova tentativa sem penalidade.
- Ao resolver, executar C1-05: a corrupção reage à luz e o reflexo no vidro acompanha com atraso.
- O jogador pode observar pelo tempo que quiser.
- Ativar checkpoint antes da arena de C-01.

**Condição de progressão:** C1_CONTAINMENT_OPEN.

### 5.6 Arena C-01
**Objetivo:** ensinar combate por turnos sem transformar o sistema em teste de reflexo.
- Transição 2D top-down para arena lateral 2D.
- Exibir nome, estabilidade, fase, pistas e quatro comandos.
- ANALISAR revela a regra atual.
- AÇÃO interage com válvula/painel indicado.
- DEFENDER reduz o impacto da sobrecarga anunciada.
- SINCRONIZAR conclui a sequência depois que as pistas necessárias foram observadas.
- Ações do C-01 devem ter aviso antes da resolução.
- Não exigir combinação rápida de botões ou limite de tempo.
- Derrota retorna ao checkpoint e preserva documentos e puzzles já resolvidos.

**Fases de C-01:**
1. **Bloqueio:** o painel aponta uma válvula; ANALISAR revela o indicador de pressão e AÇÃO seleciona a válvula segura.
2. **Sobrecarga:** o sistema anuncia qual circuito ficará instável; DEFENDER reduz o pulso e AÇÃO confirma o circuito correto.
3. **Estabilização:** após validar a ordem, SINCRONIZAR encerra o protocolo.

**Vitória:** “CONTENÇÃO ESTABILIZADA. BLOQUEIO LOCAL LIBERADO.”

**Regra de identidade:** C-01 é uma rotina automatizada ambiental. Não criar corpo de monstro nem tratá-lo como criatura independente.

### 5.7 Corredor de serviço
**Objetivo:** uma sequência curta de tensão e fuga.
- O Vigia aparece ao fundo antes de iniciar o movimento de perseguição.
- Dar ao jogador tempo para reconhecer o aviso.
- Usar armários, cobertura e porta corta-fogo já ensinados.
- A rota principal deve permanecer visível e não ter becos sem saída inevitáveis.
- O Vigia não atua durante pausa, leitura, inventário ou cutscene.
- Se o jogador falhar, reiniciar no checkpoint próximo, sem apagar registros ou puzzle.
- Não converter o Vigia em batalha por turnos.

**Condição de progressão:** C1_VIGIA_ESCAPED.

### 5.8 Elevador de carga
**Objetivo:** encerrar o capítulo e criar gancho.
- Painel só ativa depois da perseguição.
- Reproduzir C1-08 uma vez; permitir pular.
- Texto obrigatório e exato: “CONEXÃO LOCAL: 02 USUÁRIOS”.
- Salvar C1_ENDING_SEEN e liberar transição para Capítulo 2.
- Não explicar o segundo usuário, não revelar o Núcleo Azul e não inserir ZERAL.

## 6. Comportamento dos encontros

### Vigia de Serviço — perseguidor
Máquina de estados sugerida:
1. **Dormant:** fora de cena ou imóvel.
2. **DistantWatch:** visível ao fundo, sem perseguir.
3. **Investigate:** aproxima-se de um ruído ou posição conhecida.
4. **Pursue:** segue o jogador quando há linha de visão e condição narrativa ativa.
5. **Search:** verifica a última posição conhecida após perder visão.
6. **Blocked/Retreat:** encontra porta fechada ou perde a rota; recua e encerra a sequência.

Regras:
- Usar alcance e território limitados à sala/trecho.
- Mostrar aviso visual antes de bloquear uma rota.
- Armário e cobertura devem funcionar de forma consistente.
- Não permitir que o Vigia atravesse portas corta-fogo fechadas.
- Nunca iniciar perseguição em menus, leitura ou pausa.
- A IA deve parar em estado seguro se o jogador abrir menu ou a janela perder foco.

### Faísca Errante — ameaça de área
Estados sugeridos:
1. **Idle:** brilho fraco na canaleta.
2. **Warning:** pulso de aviso no piso.
3. **Active:** faixa perigosa por intervalo curto.
4. **Cooldown:** faixa desativada, permitindo travessia.
5. **Isolated:** circuito auxiliar desligado; ameaça neutralizada.

Regras:
- O ciclo é repetível e previsível.
- Não causar dano instantâneo.
- Não perseguir o jogador.
- Isolar o circuito é opcional.
- Mostrar forma/ícone além da cor para indicar perigo.

## 7. HUD e diário

HUD mínimo durante exploração:
- Indicador de Integridade.
- Objetivo atual em uma linha.
- Ícone de interação contextual.
- Indicação discreta de checkpoint ativado.

Diário:
- Objetivo atual e concluídos.
- Mapa parcial.
- Registros encontrados, com texto completo.
- Pistas de puzzles já descobertas.
- Sem revelar automaticamente respostas ainda não encontradas.

Na arena:
- Nome do chefe.
- Estabilidade/Integridade do encontro.
- Fase atual.
- Menu ANALISAR, AÇÃO, DEFENDER e SINCRONIZAR.
- Texto de aviso e resultado de turno.

## 8. Persistência e checkpoints

Salvar:
- Flags narrativas e de puzzle.
- Registros encontrados.
- Credencial/código obtido.
- Energia restaurada.
- Estado da porta corta-fogo.
- Estado opcional da Faísca isolada.
- C-01 estabilizado.
- Cena final vista.

Não salvar:
- Estado temporário de estar escondido dentro do armário.
- Animação em andamento ou posição intermediária de cutscene.

Checkpoints mínimos:
1. Após restaurar energia.
2. Antes do corredor de serviço (e antes da arena, conforme a ordem final da fase).

Ao carregar:
- Restaurar o jogador num ponto seguro.
- Reaplicar portas e painéis conforme as flags.
- Não repetir cutscene já concluída.
- Nunca deixar o jogador preso dentro de esconderijo ou atrás de porta.

## 9. Arte e áudio — escopo simples

**Pixel art 2D obrigatória.** A primeira versão usa sprites pequenos e legíveis, tiles simples, animações econômicas e fundos 2D. Não criar arte de remake agora.

Lista mínima de assets:
- Jogador: idle, caminhada em quatro direções e interação.
- Vigia: silhueta distante, caminhada e busca.
- Faísca: idle, aviso, pulso e cooldown.
- C-01: painel/indicadores/ícones de válvula, sem sprite de criatura.
- Tiles: pátio, recepção, arquivo, energia, laboratório, corredor e elevador.
- Props: terminais, armários, porta corta-fogo, disjuntores, válvulas, credencial e documentos.
- UI: prompt de interação, diário, objetivo, Integridade, botões e avisos.
- Efeitos: brilho pixelado, pulso, flicker moderado e transição simples.

Áudio essencial deve ter alternativa visual/textual. Não exigir câmera, microfone ou vibração.

## 10. Organização técnica sugerida

Estrutura de referência (adaptar à estrutura já existente; não duplicar cenas/scripts que já funcionam):

- chapters/chapter_01/scenes/
- chapters/chapter_01/scripts/
- chapters/chapter_01/data/
- chapters/chapter_01/assets/tiles/
- chapters/chapter_01/assets/sprites/
- chapters/chapter_01/assets/ui/
- chapters/chapter_01/audio/

Componentes compartilháveis:
- Interactable
- ObjectiveTracker
- Journal
- SaveManager
- CheckpointManager
- EnemyStateMachine
- TurnBattleController

Usar sinais e dados exportados em vez de referências rígidas entre todas as salas. Não criar um script monolítico. Se o protótipo atual já tiver nomes/estruturas diferentes, preservar o que funciona e documentar o mapeamento.

## 11. Critérios de aceite do capítulo

- [ ] Todas as oito sequências C1-01 a C1-08 estão integradas.
- [ ] O jogador consegue terminar o capítulo sem coletáveis opcionais.
- [ ] O diário mantém objetivos, mapa e registros.
- [ ] Os três puzzles têm pistas e feedback de erro/acerto.
- [ ] Faísca Errante é ameaça de área e pode ser evitada.
- [ ] Vigia é perseguidor de exploração, não chefe.
- [ ] C-01 é chefe ambiental em arena lateral por turnos.
- [ ] A batalha ensina os quatro comandos sem limite de tempo.
- [ ] Menus, pausa e leitura suspendem ameaças.
- [ ] Checkpoints preservam progresso e não criam softlock.
- [ ] Cutscenes puladas aplicam os mesmos estados finais.
- [ ] O final mostra exatamente “CONEXÃO LOCAL: 02 USUÁRIOS”.
- [ ] Todos os assets são pixel art 2D.
- [ ] Teclado e controle funcionam nos menus e na exploração.
- [ ] Build aberta e testada no Godot 4.x; registrar plataforma, versão e problemas encontrados.

**Não marcar como concluído apenas por existir o documento.** A implementação e os testes reais são responsabilidade da etapa de integração do Muse.

## 12. Adaptação do chefe C-01

O Protocolo de Contenção C-01 observa comandos repetidos durante a batalha atual e recalcula a contenção da arena. Se AÇÃO for repetida, pode anunciar uma postura de bloqueio; se DEFENDER dominar, pode preparar uma pressão ambiental telegrafada. Variar comandos e usar ANALISAR deve revelar janelas de estabilização. A adaptação é de sistema automatizado, não de criatura, e não pode anular ações ou causar dano sem aviso.
