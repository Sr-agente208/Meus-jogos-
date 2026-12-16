# Checklist de QA — Capítulo 3: O Despertar Azul

**Tipo:** roteiro de validação manual  
**Status:** documento criado; nenhum teste de execução é declarado como concluído.  
**Escopo:** instalação central, arquivo de pesquisa, galeria, sincronização, setor de memória, anel de contenção, Arquivista e despertar do Núcleo Azul.

> Marque um item somente depois de reproduzi-lo numa build Godot. Registre versão/commit, plataforma, método de entrada e evidência. A existência deste checklist não comprova implementação nem aprovação.

## 1. Preparação e entrada no capítulo

- [ ] A transição a partir do Terminal Subterrâneo do Capítulo 2 chega à Doca de Transferência.
- [ ] O registro de transferência do capítulo anterior permanece consultável.
- [ ] A entrada e a posição inicial do jogador não causam queda, colisão inválida ou softlock.
- [ ] O jogador recebe orientação suficiente para localizar o Arquivo de Pesquisa.
- [ ] O mapa/placas da instalação ajudam a distinguir as áreas principais.
- [ ] A flag de entrada do Capítulo 3, caso usada na implementação, é gravada apenas no gatilho correto.
- [ ] Recarregar o save não repete indevidamente a introdução nem pula conteúdo obrigatório.

## 2. Áreas e navegação

### Doca de Transferência
- [ ] A área conecta corretamente com o Arquivo de Pesquisa.
- [ ] O registro de transferência aponta para o Setor Central sem contradizer o Capítulo 2.
- [ ] Portas, elevadores e limites do cenário têm colisões corretas.

### Arquivo de Pesquisa
- [ ] Os três registros de pesquisa podem ser encontrados.
- [ ] Os registros apresentam preparação, sincronização e transferência com informações suficientes para reconstruir a ordem causal.
- [ ] O puzzle da linha do tempo aceita a sequência correta mesmo que os registros sejam coletados em outra ordem.
- [ ] A solução revela o código/setor previsto.
- [ ] O Indexador aparece apenas nos territórios definidos para ele.
- [ ] O registro opcional não é requisito para avançar.
- [ ] O jogador consegue sair e retornar sem perder progresso.

### Galeria de Observação
- [ ] A estrutura azul pulsante é visível através das camadas de contenção.
- [ ] A apresentação mantém ambígua a natureza do Núcleo Azul: origem, resultado ou parte do fenômeno.
- [ ] A cutscene C3-01 só ocorre no gatilho correto e não bloqueia o controle após terminar.
- [ ] A Duplicata de Memória tem aviso visual distinto de outros inimigos.
- [ ] Salas laterais opcionais podem ser visitadas sem bloquear a rota principal.

### Câmara de Sincronização
- [ ] Os três sinais apresentam forma, valor ou ícone além de cor.
- [ ] O jogador entende quais parâmetros podem ser ajustados.
- [ ] A solução estabiliza os três indicadores simultaneamente.
- [ ] Feedback visual confirma cada ajuste e a conclusão do puzzle.
- [ ] Reiniciar o puzzle não cria estado inconsistente.
- [ ] A cutscene C3-02 ocorre após a solução, sem repetir indevidamente.

### Setor de Memória
- [ ] Existe uma rota principal legível até o Anel de Contenção.
- [ ] As duas salas laterais opcionais contêm fragmentos narrativos sem se tornarem obrigatórias.
- [ ] Mudanças de cenário associadas às flags são perceptíveis, consistentes e não alteram a navegação essencial sem aviso.
- [ ] O puzzle de memórias incompletas aceita as duas ordens previstas.
- [ ] As duas ordens levam a nuances diferentes, mas ambas permitem progressão.
- [ ] A escolha altera somente a fala opcional prevista, não o acesso ao capítulo seguinte.
- [ ] A Duplicata de Memória pode ser desviada usando mudança de rota e marcador de memória.
- [ ] O jogador consegue distinguir sua rota real da rota repetida.

### Anel de Contenção
- [ ] O checkpoint anterior ao trecho de risco é ativado corretamente.
- [ ] Rotas de abrigo são visíveis e alcançáveis.
- [ ] A sinalização obrigatória nunca é alterada sem uma segunda pista persistente.
- [ ] O Indexador pode marcar a última posição sem manter perseguição infinita.
- [ ] O jogador consegue neutralizar a ameaça usando cobertura e desligando o projetor.
- [ ] O acesso à arena do Arquivista só é liberado após os requisitos narrativos.

### Câmara do Núcleo
- [ ] O acesso permanece bloqueado até a rotina de segurança ser contida.
- [ ] A entrada inicia a cutscene C3-03 uma única vez.
- [ ] A sequência de interfaces acendendo é legível e não encobre a fala.
- [ ] A fala principal aparece exatamente: “EU LEMBRO DE VOCÊ.”
- [ ] A fala opcional “Você trouxe partes que estavam faltando.” aparece somente quando os fragmentos extras previstos foram encontrados.
- [ ] A porta fecha no momento narrativo correto, sem prender o jogador em estado jogável.
- [ ] O capítulo termina no despertar do Núcleo Azul, sem explicar completamente sua natureza ou intenção.

## 3. Puzzles, registros e memória

### Linha do tempo do experimento
- [ ] Os três registros necessários estão disponíveis e podem ser consultados novamente.
- [ ] A solução depende das relações causais entre os eventos, não de adivinhação de datas.
- [ ] O terminal informa claramente quando a ordem está incorreta.
- [ ] A solução correta revela o código/setor esperado.
- [ ] Coletar os registros em ordem diferente não altera a resposta correta.

### Alinhamento de sinais
- [ ] Os três sinais podem ser ajustados individualmente.
- [ ] Amplitude e fase têm feedback claro e compreensível.
- [ ] Os indicadores estáveis são reconhecíveis sem depender de cor.
- [ ] É possível corrigir uma tentativa sem reiniciar toda a área.
- [ ] A solução continua possível com áudio desligado.

### Memórias incompletas
- [ ] Os três fragmentos necessários têm palavras-chave encontradas nos relatórios.
- [ ] As duas sequências aceitas são reconhecidas pelo puzzle.
- [ ] Uma ordem inválida gera orientação útil e permite nova tentativa.
- [ ] Nenhuma escolha opcional bloqueia a campanha.
- [ ] A fala opcional do Núcleo corresponde à condição realmente cumprida.

## 4. Inimigos comuns — encontros de campo

### Indexador
- [ ] Surge no Arquivo de Pesquisa e nos corredores do Setor de Memória, conforme o plano.
- [ ] A varredura em cone tem indicador visual claro.
- [ ] A marcação da última posição do jogador é consistente.
- [ ] O fechamento temporário de uma porta não bloqueia a única saída.
- [ ] Painéis oferecem cobertura legível.
- [ ] Desligar o projetor neutraliza a ameaça conforme o contrajogo previsto.
- [ ] O Indexador não abre arena de chefe nem usa o menu de turnos.
- [ ] A ameaça não atua durante leitura, pausa, inventário ou cutscene.

### Duplicata de Memória
- [ ] Surge na Galeria de Observação e nas salas laterais do Setor de Memória, conforme a implementação.
- [ ] A cópia repete a rota anterior com atraso previsível.
- [ ] A silhueta/aviso diferencia a duplicata de objetos e personagens do cenário.
- [ ] Mudar a rota e usar o marcador de memória conduz a cópia para um caminho vazio.
- [ ] A cópia não bloqueia permanentemente a rota principal.
- [ ] O encontro não depende de reflexos rápidos nem de áudio.
- [ ] A Duplicata não abre arena de chefe nem usa o menu de turnos.

## 5. Chefe — Arquivista: Instância de Segurança

**Local previsto:** Anel de Contenção, arena lateral 2D.  
**Condição de vitória:** desativar a rotina de bloqueio e estabilizar o setor; não destruir o Arquivista.

- [ ] Existe ponto de observação e checkpoint antes da arena.
- [ ] A transição da exploração top-down para a arena lateral 2D funciona corretamente.
- [ ] O Arquivista é apresentado como manifestação ligada a painéis, linhas de texto e organização de dados, sem exigir aparência de monstro convencional.
- [ ] O HUD identifica chefe, Integridade/Estabilidade, fase e condição.
- [ ] ANALISAR, AÇÃO, DEFENDER e SINCRONIZAR têm explicação contextual.
- [ ] Fase 1 — Indexação: sequência curta de símbolos é apresentada com regra identificável.
- [ ] ANALISAR revela a regra de ordenação de forma concreta.
- [ ] Fase 2 — Duplicação: registros originais e cópias podem ser diferenciados por inconsistências observáveis.
- [ ] AÇÃO marca registros consistentes somente quando a análise necessária foi feita.
- [ ] A fase final permite restaurar a sequência com SINCRONIZAR.
- [ ] DEFENDER protege contra a tentativa anunciada de embaralhar comandos.
- [ ] O chefe não exige decorar sequências longas ou acertar por tentativa cega.
- [ ] Toda mudança de fase e ação forte tem aviso visual/textual.
- [ ] O jogador tem tempo ilimitado para escolher no modo padrão.
- [ ] Registros opcionais ajudam a análise, mas não são obrigatórios para vencer.
- [ ] Comandos incorretos fornecem feedback útil e permitem recuperação.
- [ ] A vitória ativa \`C3_ARCHIVIST_CONTAINED\` (ou a flag equivalente acordada na integração) e libera a Câmara do Núcleo.
- [ ] Derrota retorna ao checkpoint e preserva registros, fragmentos e progresso anterior.
- [ ] Sair do jogo durante a batalha não corrompe o save nem cria estado impossível.
- [ ] O retorno à exploração restaura controles, câmera e HUD corretamente.

## 6. Salvamento, flags e continuidade

Validar as flags previstas no plano de produção:

- [ ] \`C3_REPORTS_COMPLETE\` é ativada somente após os três registros necessários.
- [ ] \`C3_SYNC_STABLE\` é ativada somente após estabilizar os três sinais.
- [ ] \`C3_MEMORY_FRAGMENTS\` representa corretamente os fragmentos obtidos, sem confundir itens obrigatórios e opcionais.
- [ ] \`C3_CONTAINMENT_RELEASED\` só é ativada após a condição de contenção correspondente.
- [ ] \`C3_CORE_AWAKENED\` só é ativada após a cena de despertar.
- [ ] Flags permanecem corretas após salvar, fechar e carregar o jogo.
- [ ] Salvar durante puzzle, encontro, menu ou transição não cria softlock.
- [ ] Derrota no Arquivista não apaga registros nem exige repetir áreas opcionais.
- [ ] Carregar um save anterior à batalha não concede vitória ou acesso antecipado.
- [ ] A conclusão do capítulo preserva a continuidade para o Capítulo 4.

## 7. Acessibilidade e controles

- [ ] Toda fala e mensagem sonora importante tem legenda.
- [ ] Pistas de sinais e memória têm equivalentes visuais/textuais.
- [ ] Nenhum puzzle exige audição perfeita, fones ou volume ligado.
- [ ] Formas de onda e estados não são comunicados apenas por cor.
- [ ] Texto e ícones permanecem legíveis em telas pequenas.
- [ ] Opções para reduzir tremor, flashes, distorção e volume funcionam.
- [ ] O jogador pode reler instruções e registros importantes.
- [ ] Teclado funciona na exploração, puzzles, menus e batalha.
- [ ] Controle físico funciona na exploração, puzzles, menus e batalha.
- [ ] Toque funciona onde a plataforma oferecer suporte.
- [ ] Foco de seleção é visível e não se perde ao trocar de área.
- [ ] Não há ataques durante leitura, pausa, inventário ou cutscene.
- [ ] Não há exigência de microfone, câmera, vibração ou tempo de reação.

## 8. Estabilidade e desempenho

- [ ] Todas as áreas carregam sem travamentos ou erros visíveis.
- [ ] Trocar entre áreas e entrar/sair da arena não duplica jogador, inimigos ou HUD.
- [ ] Colisões não bloqueiam portas, rotas de abrigo ou interações obrigatórias.
- [ ] Inimigos não ficam presos em paredes nem entram em ciclos sem saída.
- [ ] Efeitos de distorção não escondem pistas, textos, comandos ou objetivos.
- [ ] A taxa de quadros permanece estável na plataforma-alvo.
- [ ] Reiniciar a aplicação e carregar o save mantém a progressão.

## 9. Critérios de aprovação do capítulo

O Capítulo 3 só pode ser considerado validado quando:

- [ ] Os três registros permitem reconstruir a linha do tempo.
- [ ] A Câmara de Sincronização é solucionável sem depender de áudio ou cor.
- [ ] As duas ordens válidas do puzzle de memória permitem progressão.
- [ ] Indexador e Duplicata de Memória têm comportamentos e contrajogos distintos.
- [ ] O Arquivista possui fases legíveis e mecânica própria de consistência/ordenação.
- [ ] A Câmara do Núcleo apresenta “EU LEMBRO DE VOCÊ” no momento correto.
- [ ] A natureza e a intenção do Núcleo Azul permanecem suficientemente ambíguas.
- [ ] Save/load, checkpoints, controles e acessibilidade passam nos testes.
- [ ] Não há softlock, perda indevida de progresso ou bug bloqueador conhecido.
- [ ] Os testes foram realizados numa build identificada e os bugs críticos foram resolvidos.

## 10. Registro de execução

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

- **ID:** C3-QA-###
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
**Nota de status:** este arquivo define o que testar. A criação do checklist não comprova implementação, execução de testes ou aprovação do capítulo.

## Verificação visual obrigatória — pixel art 2D

- [ ] Todos os personagens, inimigos, chefes, objetos, tiles, cenários, partículas, efeitos, ícones e elementos de interface usam pixel art.
- [ ] Nenhum asset apresenta suavização, interpolação borrada ou aparência vetorial/3D incompatível com a direção visual.
- [ ] Sprites e tiles mantêm escala e nitidez coerentes entre tamanho nativo e escala de jogo.
- [ ] Animações preservam a leitura dos pixels e não escondem pistas, comandos ou texto.
- [ ] A interface mantém legibilidade sem abandonar a linguagem pixel art.
- [ ] O capítulo foi revisado em captura da build e no dispositivo/plataforma-alvo.

**Referência:** [Diretrizes globais de arte pixel art](DIRETRIZES_ARTE_PIXEL_ART.md). A resolução-base e a grade exatas devem seguir a configuração confirmada no projeto Godot; não inventar valores durante o QA.
