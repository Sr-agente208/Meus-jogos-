# Capítulo 3 — O Despertar Azul
## Manual de gameplay e integração para Muse

**Escopo:** primeira versão simples, 2D, Godot 4.x, GDScript e pixel art.
**Status:** especificação de produção para integração; não é prova de implementação.
**Prioridade:** investigação, puzzles claros, exploração tensa e um despertar memorável. Não ampliar para o escopo do remake.

---

## 1. Experiência do capítulo

O jogador chega à instalação central seguindo a transferência descoberta em Verade. O capítulo conduz da investigação técnica à descoberta de uma estrutura azul que parece responder aos dados e às ações do jogador. A natureza e a intenção do Núcleo Azul permanecem desconhecidas.

**Duração-alvo:** 55–75 minutos na primeira partida.

**Identidade de gameplay:** memória, ordem, duplicação e consistência. O jogador observa padrões, compara registros e percebe que o ambiente nem sempre corresponde ao mapa.

Não transformar o capítulo numa sequência de combates. O Arquivista é o único chefe; Indexador e Duplicata de Memória são encontros de exploração.

## 2. Estrutura de cenas sugerida

Adaptar à organização existente e reutilizar sistemas compartilhados dos capítulos anteriores.

| Cena | Responsabilidade |
|---|---|
| C3_Doca_Transferencia | Entrada, terminal e orientação |
| C3_Arquivo_Pesquisa | Relatórios e linha do tempo |
| C3_Galeria_Observacao | Primeira visão do Núcleo Azul |
| C3_Camara_Sincronizacao | Puzzle de três sinais |
| C3_Setor_Memoria | Salas variáveis e puzzle de fragmentos |
| C3_Anel_Contencao | Encontros de campo, checkpoint e arena |
| C3_Arena_Arquivista | Chefe lateral por turnos |
| C3_Camara_Nucleo | Despertar e encerramento |

Controlador persistente do capítulo mantém flags, registros, escolhas de memória, estado dos puzzles, checkpoint e cenas já exibidas.

## 3. Controles e interação

Manter o padrão global:
- Teclado: WASD/setas para mover; E/Enter para interagir; Esc para pausa; Tab para diário.
- Controle: analógico/direcional para mover; botão inferior para interagir/confirmar; botão direito para voltar; Start para pausa.
- Todas as ações essenciais devem funcionar sem mouse.
- Ícones de botões devem acompanhar o dispositivo detectado.
- Puzzles não usam limite de tempo no modo padrão.
- Toda pista sonora importante tem legenda ou equivalente visual.

## 4. Loop principal

1. Explorar a Doca e localizar o Arquivo.
2. Encontrar três relatórios obrigatórios e reconstruir a linha do tempo.
3. Acessar a Galeria e observar o Núcleo sem interagir diretamente.
4. Alinhar os três sinais na Câmara de Sincronização.
5. Explorar o Setor de Memória e reconstruir uma sequência coerente.
6. Atravessar o Anel de Contenção, evitando ou neutralizando os encontros de campo.
7. Ativar checkpoint e enfrentar o Arquivista.
8. Acessar a Câmara do Núcleo e assistir ao despertar.
9. Salvar o encerramento e liberar o Capítulo 4.

O diário deve explicar o objetivo atual sem revelar respostas de puzzles ainda não descobertas.

## 5. Progressão por área

### 5.1 Doca de Transferência
**Objetivo:** ligar o Capítulo 2 à instalação central.
- A entrada ocorre pela porta do Terminal Subterrâneo.
- O terminal mostra exatamente: “TRANSFERÊNCIA RECEBIDA. ÍNDICE DE DESTINO PARCIAL.”
- Sinalização física indica “SETOR CENTRAL”.
- Objetivo atualizado: localizar o Arquivo de Pesquisa.
- Não inserir personagens novos nem explicar quem autorizou a transferência.

**Flag:** C3_DOCK_ENTERED.

### 5.2 Arquivo de Pesquisa
**Objetivo:** reconstruir as três etapas do experimento.
- Sala compacta com terminal central, estantes e três pontos de relatório.
- Três relatórios são obrigatórios para a sequência principal; o quarto registro é opcional e fica em sala lateral posterior.
- O terminal apresenta os eventos PREPARAÇÃO, SINCRONIZAÇÃO e TRANSFERÊNCIA.
- O puzzle pede ordenar por dependência causal, não apenas pela data.
- Cada relatório deve poder ser relido no diário depois de coletado.
- Erro mostra “DEPENDÊNCIA INCONSISTENTE.” e permite nova tentativa sem penalidade.
- Acerto mostra “SEQUÊNCIA RECONSTRUÍDA. ACESSO À GALERIA LIBERADO.”

**Flags:** C3_REPORT_R01, C3_REPORT_R02, C3_REPORT_R03 e C3_TIMELINE_SOLVED. C3_REPORTS_COMPLETE ativa ao reunir os três obrigatórios.

### 5.3 Galeria de Observação
**Objetivo:** apresentar o Núcleo Azul sem explicar sua natureza.
- Ao entrar pela primeira vez, executar C3-03.
- Mostrar uma estrutura azul abstrata atrás de camadas de vidro e contenção.
- Não mostrar corpo humanoide nem rosto.
- Três indicadores pulsam em fases diferentes.
- Painel: “INSTÂNCIA AZUL — LEITURA INCOMPLETA.”
- O jogador ainda não pode interagir diretamente com o Núcleo.
- O Registro C3-R03 é opcional e pode ser encontrado aqui.

**Regra narrativa:** não confirmar que o Núcleo é a origem da corrupção, nem que está deliberadamente observando o jogador.

### 5.4 Câmara de Sincronização
**Objetivo:** estabilizar três sinais.
- Três consoles independentes controlam amplitude e fase.
- Monitores exibem formas de onda, ícones e valores; não depender apenas de cores.
- O jogador pode ajustar cada sinal, ver o resultado e tentar novamente.
- O puzzle deve mostrar uma referência estável no painel principal.
- Não exigir precisão de timing nem sequência rápida de botões.
- Ao alinhar os três indicadores, executar C3-04.
- Feedback: “SINCRONIZAÇÃO ESTÁVEL. SETOR DE MEMÓRIA DISPONÍVEL.”
- O Registro C3-R02 é opcional.

**Flag:** C3_SYNC_STABLE.

### 5.5 Setor de Memória
**Objetivo:** reconhecer inconsistências e reconstruir uma lembrança.
- Uma rota principal legível e duas salas laterais opcionais.
- Cenários podem repetir elementos vistos anteriormente, mas com objetos deslocados ou detalhes diferentes.
- Mudanças visuais podem refletir registros opcionais, sem alterar o caminho principal.
- O Indexador patrulha um corredor/arquivo; a Duplicata aparece em uma sala de desvio.
- Puzzle principal: selecionar uma sequência coerente de três fragmentos.
- Duas ordens aceitáveis devem permitir avançar e gerar nuances de texto diferentes.
- As palavras-chave necessárias aparecem em pistas obrigatórias do ambiente; os registros opcionais ajudam, mas não são indispensáveis.
- Escolha não altera o cânone central, não muda o destino do Núcleo e não bloqueia o final.
- O Registro C3-R04 fica em uma sala lateral opcional.

**Feedback:** “SEQUÊNCIA DE MEMÓRIA ACEITA.” para ambas as soluções.

**Flags:** C3_MEMORY_SEQUENCE_SOLVED e C3_MEMORY_FRAGMENTS quando o conjunto obrigatório estiver reunido. Se o protótipo já usa um único identificador, mapear em vez de duplicar.

### 5.6 Anel de Contenção
**Objetivo:** atravessar a segurança ativa e alcançar a arena.
- Acesso liberado após relatórios obrigatórios e sincronização estável.
- Corredores curtos com painéis, áreas de abrigo e rotas alternativas.
- O Indexador e a Duplicata são encontros de campo, não chefes.
- Exibir aviso: “ROTINA DE SEGURANÇA ATIVA. RESTAURAÇÃO DE ORDEM NECESSÁRIA.”
- Ativar checkpoint antes da arena do Arquivista.
- Não desligar o Núcleo Azul; apenas liberar os bloqueios externos.

**Flag:** C3_CONTAINMENT_RELEASED quando o acesso ao anel for liberado.

## 6. Inimigos comuns e contrajogo

### Indexador — sentinela de varredura
**Território:** Arquivo de Pesquisa e corredores do Setor de Memória.
Estados sugeridos:
1. **Idle:** parado junto ao projetor.
2. **ScanWarning:** cone/faixa de varredura aparece no chão.
3. **Scanning:** percorre lentamente o corredor.
4. **Investigate:** caminha até a última posição observada.
5. **Return:** volta ao projetor após perder a pista.
6. **Disabled:** projetor desligado; encontro encerrado.

Regras:
- O cone de varredura é sempre visível antes de ativar.
- Estantes e painéis interrompem linha de visão.
- Não persegue indefinidamente.
- Não fecha simultaneamente todas as rotas.
- O jogador pode desligar o projetor por um terminal lateral.
- Não atua durante menus, leitura, pausa ou cutscenes.

**Vitória de campo:** desligar o projetor; o Indexador retorna ao modo inativo.

### Duplicata de Memória — imitador atrasado
**Território:** Galeria e salas laterais do Setor de Memória.
Estados sugeridos:
1. **Record:** registra uma rota curta do jogador.
2. **Trace:** mostra no piso o trajeto que será repetido.
3. **Replay:** repete a rota com atraso previsível.
4. **Misplaced:** entra em corredor alternativo se o jogador usar o marcador.
5. **Idle:** termina a rota vazia e entra em espera.

Regras:
- O contorno azul indica o trajeto antes da repetição.
- Nunca bloqueia todas as saídas.
- O jogador pode mudar de rota e ativar marcador de memória.
- Não causar dano inevitável por simplesmente explorar.
- Não converter a Duplicata em batalha por turnos.

**Vitória de campo:** induzir a cópia a completar a rota secundária vazia e entrar em espera.

## 7. Chefe — Arquivista: Instância de Segurança

**Local:** arena lateral 2D no Anel de Contenção.
**Papel:** validar ordem e consistência dos dados, não destruir o Núcleo.
**Condição de entrada:** acesso ao Anel liberado e checkpoint ativado.

### Fase 1 — Indexação
- O Arquivista apresenta uma sequência curta de símbolos/registros.
- ANALISAR revela a regra de ordenação.
- AÇÃO marca o próximo registro coerente.
- O Arquivista anuncia o pulso de reorganização antes de executá-lo.
- Progresso correto permanece validado mesmo se o jogador errar depois.

### Fase 2 — Duplicação
- Registros originais e cópias aparecem misturados.
- Diferenças podem incluir carimbo, origem, continuidade ou detalhe de texto.
- ANALISAR aponta qual atributo deve ser comparado, sem entregar a resposta inteira.
- AÇÃO marca o conjunto consistente.
- Em erro, apresentar uma nova combinação e repetir a pista; não apagar etapas já concluídas.

### Fase final — Restauração
- O Arquivista tenta embaralhar a ordem validada.
- DEFENDER preserva o conjunto já confirmado contra o pulso anunciado.
- SINCRONIZAR restaura a sequência final.
- Vitória: “ROTINA DE BLOQUEIO ENCERRADA. CÂMARA DO NÚCLEO LIBERADA.”

**Regras de justiça:**
- Turnos sem limite de tempo no modo padrão.
- Toda ação forte é anunciada.
- ANALISAR sempre fornece informação utilizável.
- A derrota retorna ao checkpoint anterior à arena, preservando relatórios, registros e puzzles.
- Não copiar a mecânica de frequência do Repetidor nem a mecânica de válvulas do C-01.
- Vitória significa conter a rotina de segurança e liberar acesso, não destruir o Arquivista como criatura.

**Flag:** C3_ARCHIVIST_CONTAINED.

## 8. Câmara do Núcleo — despertar

- Acesso apenas após conter o Arquivista.
- Executar C3-08 uma vez.
- Interfaces acendem em cadeia; voz neutra parece vir de vários alto-falantes, sem fonte física visível.
- Pausar música quase completamente antes da fala.
- Fala obrigatória e exata: “EU LEMBRO DE VOCÊ.”
- Se os fragmentos opcionais tiverem sido encontrados, acrescentar: “Você trouxe partes que estavam faltando.”
- A porta fecha atrás do jogador.
- Salvar C3_CORE_AWAKENED e C3_ENDING_SEEN.
- Não explicar o que o Núcleo é, o que deseja ou quem o observa.
- Não inserir ZERAL nesta cena.

## 9. HUD, diário e acessibilidade

HUD de exploração:
- Integridade do jogador.
- Objetivo atual.
- Prompt contextual de interação.
- Aviso de varredura e rota repetida.
- Indicação discreta de checkpoint.

Diário:
- Relatórios R01–R04 encontrados.
- Linha do tempo reconstruída.
- Pistas de amplitude/fase.
- Fragmentos de memória coletados e escolha aceita.
- Objetivos concluídos e atual.
- Não revelar soluções não descobertas.

Arena:
- Nome “ARQUIVISTA — INSTÂNCIA DE SEGURANÇA”.
- Integridade/Estabilidade e fase atual.
- Comandos ANALISAR, AÇÃO, DEFENDER e SINCRONIZAR.
- Texto e símbolo para cada aviso.

Acessibilidade:
- Pistas essenciais visuais e textuais, mesmo quando há áudio.
- Não depender de cor isolada.
- Permitir reduzir tremor, flicker e intensidade de glitch.
- Não exigir reflexos rápidos, câmera, microfone ou vibração.
- Pausa e leitura suspendem ameaças.

## 10. Flags, salvamento e checkpoints

Flags narrativas do roteiro:
- C3_DOCK_ENTERED
- C3_REPORT_R01, C3_REPORT_R02, C3_REPORT_R03, C3_REPORT_R04
- C3_REPORTS_COMPLETE
- C3_TIMELINE_SOLVED
- C3_SYNC_STABLE
- C3_MEMORY_SEQUENCE_SOLVED
- C3_CONTAINMENT_RELEASED
- C3_ARCHIVIST_CONTAINED
- C3_CORE_AWAKENED
- C3_ENDING_SEEN

Compatibilidade:
- O plano de produção também cita C3_REPORTS_COMPLETE, C3_SYNC_STABLE, C3_MEMORY_FRAGMENTS, C3_CONTAINMENT_RELEASED e C3_CORE_AWAKENED.
- Antes de criar novas flags, mapear nomes existentes. C3_MEMORY_FRAGMENTS representa o conjunto de fragmentos coletados; C3_MEMORY_SEQUENCE_SOLVED representa o puzzle resolvido. Não tratar os dois como sinônimos.
- Preservar flags e IDs já usados pelo protótipo.

Checkpoints:
1. Antes do Anel de Contenção.
2. Antes da arena do Arquivista.
3. Após a vitória, antes da Câmara do Núcleo, se a distância justificar.

Salvar:
- Relatórios encontrados.
- Puzzles concluídos.
- Fragmentos opcionais e ordem escolhida.
- Estado dos encontros de campo quando necessário.
- Arquivista contido.
- Cutscenes já vistas.

Ao carregar:
- Reaplicar portas, consoles e estados do mapa.
- Não repetir cutscenes concluídas.
- Restaurar jogador em local seguro.
- Não deixar o jogador preso atrás de portas ou dentro de uma sequência de inimigo.

## 11. Pixel art e assets mínimos

**Pixel art 2D obrigatória.** A primeira versão deve ser simples, legível e econômica. Não produzir arte de remake, modelos 3D, vetores suavizados ou shaders complexos como requisito.

Assets:
- Tiles da doca, arquivo, galeria, câmara técnica, salas de memória, anel e câmara central.
- Jogador: idle, caminhada em quatro direções e interação.
- Indexador: idle, varredura, investigação e inativo.
- Duplicata: contorno, gravação de rota, replay e espera.
- Arquivista: sprite/silhueta de painel e estados de fase; não precisa de corpo humanoide.
- Núcleo Azul: estrutura abstrata com três estados de pulso e despertar.
- Props: estantes, consoles, monitores, vidro, painéis de contenção, portas seladas e registros.
- UI: formas de onda, ícones de fase, linha do tempo, fragmentos, diário, avisos e menu de batalha.
- Efeitos: duplicação em poucos pixels, linhas de dados e pulsos azuis discretos.

Manter grade, escala e nitidez compatíveis com os capítulos 1 e 2. Efeitos não podem esconder texto, pistas ou comandos.

## 12. Organização técnica sugerida

Adaptar à estrutura atual; não duplicar sistemas compartilhados.

- chapters/chapter_03/scenes/
- chapters/chapter_03/scripts/
- chapters/chapter_03/data/
- chapters/chapter_03/assets/tiles/
- chapters/chapter_03/assets/sprites/
- chapters/chapter_03/assets/ui/
- chapters/chapter_03/audio/

Reutilizar:
- Interactable
- ObjectiveTracker
- Journal
- SaveManager
- CheckpointManager
- TurnBattleController

Componentes específicos:
- TimelinePuzzle
- SignalSynchronizer
- MemorySequencePuzzle
- ScanSentinel
- RouteReplay
- ArchivistEncounter

Usar sinais e dados configuráveis. Se o projeto já tiver estrutura equivalente, manter e documentar o mapeamento.

## 13. Critérios de aceite

- [ ] Doca liga corretamente a revelação do Capítulo 2 à instalação.
- [ ] Três relatórios obrigatórios permitem reconstruir a linha do tempo.
- [ ] Galeria mostra o Núcleo abstrato, sem explicar sua natureza.
- [ ] Câmara de Sincronização aceita ajuste sem limite de tempo.
- [ ] Formas de onda têm ícones/valores além de cor.
- [ ] Puzzle de memória aceita duas ordens coerentes.
- [ ] Indexador tem varredura anunciada e contrajogo ambiental.
- [ ] Duplicata repete rota com atraso legível e não bloqueia todas as saídas.
- [ ] Arquivista tem três fases exclusivas de memória/consistência.
- [ ] A batalha não recicla C-01 ou Repetidor.
- [ ] Checkpoints preservam relatórios, registros e puzzles.
- [ ] A fala final é exatamente “EU LEMBRO DE VOCÊ.”
- [ ] A variação opcional depende somente dos fragmentos opcionais.
- [ ] ZERAL não aparece neste capítulo.
- [ ] Todos os assets são pixel art 2D simples.
- [ ] Teclado e controle funcionam na exploração, puzzles, diário e batalha.
- [ ] Build testada no Godot 4.x; registrar versão, plataforma e problemas reais.

**Este manual não marca o capítulo como implementado ou testado.** A integração e validação em execução real continuam pendentes com Muse.

## 14. Adaptação do chefe Arquivista

O Arquivista registra a frequência de escolhas durante a batalha e tenta classificar o estilo recente do jogador. Pode reorganizar sequências de ataques já ensinadas, sempre com pista visual/textual. ANALISAR revela a nova regra e variar decisões evita que o Arquivista antecipe tudo. Não inventar fase adicional nem esconder informações obrigatórias.
