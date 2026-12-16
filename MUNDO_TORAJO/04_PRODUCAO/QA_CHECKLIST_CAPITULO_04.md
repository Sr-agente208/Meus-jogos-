# Checklist de QA — Capítulo 4: O Eco Azul

**Tipo:** roteiro de validação manual. **Status:** documento criado; testes em build pendentes.
**Regra visual obrigatória:** ALGORTHOMUS.EXE é um jogo integralmente 2D cuja arte é em pixel art. Este checklist valida também a consistência dos sprites, cenários, animações e interface em pixels.

> Marque itens somente após reproduzi-los numa build Godot identificada. A existência deste roteiro não comprova implementação ou aprovação.

## 1. Entrada e Matriz Central
- [ ] A transição do Capítulo 3 preserva registros e flags.
- [ ] A cutscene C4-01 ocorre ao ativar o painel central.
- [ ] A Matriz funciona como hub e apresenta claramente as três áreas Eco.
- [ ] O jogador entende que pode visitar as áreas em qualquer ordem.
- [ ] Retornar à Matriz atualiza o estado de cada área.
- [ ] Salvar/carregar na Matriz preserva o progresso.
- [ ] Nenhuma rota obrigatória fica bloqueada pela ordem escolhida.

## 2. Três áreas Eco e selos

### Eco do Laboratório — energia
- [ ] O cenário é reconhecível como uma revisita do Capítulo 1, mas está alterado.
- [ ] O desafio retoma a lógica de energia sem copiar exatamente o puzzle original.
- [ ] Pistas visuais permitem entender a sequência.
- [ ] O Eco Desalinhado mostra qual ação/direção repetirá e com qual atraso.
- [ ] Variar a sequência e esperar a cópia executar a ação antiga abre uma janela segura.
- [ ] Concluir a área concede C4_SEAL_LAB.
- [ ] O selo persiste após salvar e carregar.

### Eco da Praça — sinal
- [ ] O cenário retoma a Praça Central de Verade com alterações coerentes.
- [ ] O desafio exige identificar um sinal confiável com pistas já ensinadas.
- [ ] A solução não depende apenas de áudio.
- [ ] O Eco Desalinhado não bloqueia a única rota nem persegue infinitamente.
- [ ] Concluir a área concede C4_SEAL_CITY.
- [ ] O selo persiste após salvar e carregar.

### Eco da Galeria — sincronização
- [ ] O cenário retoma a Galeria de Observação do Capítulo 3.
- [ ] O desafio de alinhamento apresenta símbolos/valores além de cor.
- [ ] O Fragmento de Superfície cria passagens falsas distinguíveis por diferenças persistentes.
- [ ] Alinhar os painéis revela a rota verdadeira.
- [ ] Concluir a área concede C4_SEAL_GALLERY.
- [ ] O selo persiste após salvar e carregar.

### Ordem e persistência
- [ ] Testar as seis ordens possíveis das três áreas.
- [ ] Todas as ordens permitem obter os três selos.
- [ ] Cada selo ativa seu checkpoint.
- [ ] Não há selo duplicado, perdido ou resetado ao retornar à Matriz.
- [ ] Áreas concluídas continuam concluídas após recarregar.

## 3. Inimigos comuns — encontros de campo

### Eco Desalinhado
- [ ] Surge no Eco do Laboratório e no Eco da Praça.
- [ ] A silhueta indica a ação que será repetida.
- [ ] O atraso é previsível e pode ser aprendido.
- [ ] Variar a sequência permite evitar a repetição.
- [ ] Há rota alternativa/janela segura.
- [ ] Não abre arena de chefe nem usa batalha por turnos.
- [ ] Não causa dano inevitável ou bloqueio permanente.

### Fragmento de Superfície
- [ ] Surge no Eco da Galeria e nos corredores espelhados da Matriz.
- [ ] Passagens falsas têm diferenças persistentes em relação às reais.
- [ ] A diferença não depende apenas de cor ou áudio.
- [ ] O jogador pode comparar reflexo e cenário com calma.
- [ ] Alinhar dois espelhos revela a rota real.
- [ ] O Fragmento recua após o contrajogo.
- [ ] Sair e retornar não bloqueia o encontro.

## 4. Câmara de Convergência
- [ ] A Câmara só libera a sequência após os três selos.
- [ ] Cada selo é reconhecível por ícone, forma e texto.
- [ ] A ordem é exatamente energia → sinal → sincronização.
- [ ] A ordem é indicada por símbolos recorrentes dos capítulos anteriores.
- [ ] O feedback confirma cada etapa sem depender apenas de cor.
- [ ] Uma ordem incorreta permite tentar novamente com orientação útil.
- [ ] A conclusão ativa C4_CONVERGENCE_SOLVED.
- [ ] A Matriz estabiliza temporariamente e abre a Sala do Espelho.
- [ ] Salvar/carregar após a convergência não permite pular etapas indevidamente.

## 5. Sala do Espelho
- [ ] C4-02 ocorre ao entrar na sala.
- [ ] O Reflexo inicialmente acompanha o jogador, pausa e então olha para a câmera.
- [ ] As três diferenças entre ambiente e reflexo são observáveis.
- [ ] As diferenças surgem gradualmente e não exigem reação instantânea.
- [ ] O jogador pode observar com calma.
- [ ] Interagir com os pontos corretos avança a cena.
- [ ] A cena não identifica o Reflexo como ZERAL.
- [ ] C4_REFLECTION_SCENE é ativada no momento correto.

## 6. Chefe final — Reflexo: Protocolo Espelho
**Objetivo:** interromper a sincronização e quebrar a simetria, não destruir o Reflexo.

- [ ] Há checkpoint antes da Sala do Espelho.
- [ ] A transição da exploração top-down para a arena lateral 2D funciona.
- [ ] A composição simétrica muda gradualmente e mantém legibilidade.
- [ ] O Reflexo não é confundido visual ou narrativamente com ZERAL.
- [ ] HUD, comandos e estados permanecem legíveis durante os efeitos.
- [ ] ANALISAR, AÇÃO, DEFENDER e SINCRONIZAR têm explicação contextual.
- [ ] Fase 1 — Imitação: repete o comando anterior com atraso.
- [ ] ANALISAR revela a diferença temporal de forma concreta.
- [ ] Fase 2 — Antecipação: reage a escolhas repetidas.
- [ ] Variar comandos usando pistas anteriores é uma estratégia válida.
- [ ] Fase final exige combinar os três selos.
- [ ] SINCRONIZAR interrompe o Protocolo Espelho sem destruir o Núcleo Azul.
- [ ] A batalha não transforma barra de dano no foco narrativo.
- [ ] Nenhuma regra obrigatória surge sem pista prévia.
- [ ] Não há limite de tempo para escolher.
- [ ] Ações fortes são telegrafadas visualmente/textualmente.
- [ ] Derrota retorna ao checkpoint e preserva os selos.
- [ ] Sair durante a batalha e carregar novamente não corrompe o estado.
- [ ] A vitória ativa C4_REFLECTION_RESOLVED ou flag equivalente acordada.
- [ ] A vitória inicia a cutscene final.

## 7. Encerramento — O Eco Azul
- [ ] C4-03 ocorre após resolver o confronto.
- [ ] O Núcleo Azul ilumina a sala sem encobrir personagens ou texto.
- [ ] A fala aparece exatamente: “Ele não acordou sozinho. Algo o observava… enquanto você jogava.”
- [ ] O Reflexo fala no momento previsto.
- [ ] O símbolo dourado aparece por poucos segundos e permanece legível.
- [ ] A interface perde sincronização conforme o plano.
- [ ] O encerramento conclui o arco sem explicar totalmente a presença observadora.
- [ ] C4_ENDING_SEEN só é ativada após a sequência final.
- [ ] Rever/pular cutscene, se permitido, não impede a gravação da conclusão.

## 8. Pós-créditos — O Código Fantasma
- [ ] O pós-créditos ocorre após o encerramento e os créditos.
- [ ] A sequência dura aproximadamente 5–8 segundos.
- [ ] Fundo escuro, ruído breve e identificação exata ZERAL_//.
- [ ] Não mostrar rosto, corpo, voz ou motivação de ZERAL neste jogo.
- [ ] ZERAL não vira chefe e não é confundido com o Reflexo.
- [ ] O pós-créditos não é apresentado como quinto capítulo.
- [ ] O gancho provoca curiosidade sem revelar detalhes ainda não definidos.

## 9. Direção de arte — pixel art obrigatória
- [ ] Personagens, inimigos, chefes, NPCs, cenários, tiles, objetos, partículas, efeitos e interface seguem pixel art 2D.
- [ ] A Matriz e as áreas Eco mantêm escala de pixel e densidade visual compatíveis com os capítulos anteriores.
- [ ] Não misturar sprites pixel art com personagens vetoriais suavizados, modelos 3D ou pinturas digitais de alta resolução.
- [ ] Pixels permanecem nítidos; evitar filtros bilinear/trilinear que borram contornos.
- [ ] Usar escala inteira sempre que possível; validar nitidez caso a tela exija escala não inteira.
- [ ] Proporções, contornos e perspectiva dos sprites permanecem coerentes.
- [ ] Paletas das áreas são distintas, mas pertencem à mesma identidade visual.
- [ ] Glitch, reflexo e transparência respeitam a grade de pixels e não escondem pistas.
- [ ] Animações mantêm cadência e alinhamento; evitar interpolação que borre os pixels.
- [ ] O Reflexo mantém a mesma grade, escala e silhueta mesmo quando atrasa ou antecipa movimentos.
- [ ] UI, ícones e fontes são legíveis em tamanho nativo e em telas pequenas.
- [ ] Os três selos têm silhuetas distintas e são reconhecíveis em tamanho reduzido.
- [ ] O símbolo dourado e ZERAL_// são legíveis na estética pixel art.
- [ ] Capturas são conferidas em resolução nativa e no dispositivo/plataforma-alvo.
- [ ] Tremor, flashes e distorções não prejudicam leitura; opções de acessibilidade funcionam.

Consultar DIRETRIZES_ARTE_PIXEL_ART.md antes de aprovar assets finais.

## 10. Salvamento, flags e continuidade
- [ ] C4_SEAL_LAB, C4_SEAL_CITY e C4_SEAL_GALLERY registram cada selo corretamente.
- [ ] C4_CONVERGENCE_SOLVED só é ativada após a sequência correta.
- [ ] C4_REFLECTION_SCENE só é ativada após o gatilho da sala.
- [ ] C4_REFLECTION_RESOLVED (ou equivalente) corresponde à vitória real.
- [ ] C4_ENDING_SEEN só é ativada após o encerramento.
- [ ] Todas as seis ordens de exploração preservam progresso.
- [ ] Cada checkpoint persiste após salvar/carregar.
- [ ] Derrota no chefe não apaga selos.
- [ ] O pós-créditos não é registrado como capítulo adicional.
- [ ] O final não contradiz revelações anteriores.

## 11. Acessibilidade, controles e estabilidade
- [ ] Pistas sonoras têm equivalentes visuais/textuais.
- [ ] Nenhum puzzle depende apenas de cor ou áudio.
- [ ] Não há teste de velocidade ou reflexos rápidos.
- [ ] Registros e instruções podem ser relidos.
- [ ] Redução de flashes, tremor, distorção e volume funciona.
- [ ] Teclado, controle e toque funcionam conforme suporte da plataforma.
- [ ] Foco de seleção permanece visível.
- [ ] Não há ataques durante leitura, pausa, inventário ou cutscene.
- [ ] Não há softlock em nenhuma ordem de exploração.
- [ ] Transições não duplicam HUD, jogador ou entidades.
- [ ] Não há perda indevida de progresso ou crash bloqueador conhecido.

## 12. Critérios de aprovação
- [ ] As três áreas funcionam em qualquer ordem.
- [ ] Selos, convergência e checkpoints têm persistência correta.
- [ ] Os dois inimigos comuns têm comportamentos e contrajogos distintos.
- [ ] O Reflexo possui confronto narrativo próprio.
- [ ] O encerramento mantém a fala e o mistério definidos.
- [ ] ZERAL aparece somente no pós-créditos e não é confundido com o Reflexo.
- [ ] Toda a apresentação visual mantém pixel art 2D consistente.
- [ ] Controles, acessibilidade e save/load passam numa build identificada.
- [ ] Não há bugs bloqueadores ou softlocks conhecidos.

## 13. Registro de execução

| Campo | Registro |
|---|---|
| Data | |
| Versão/commit da build | |
| Plataforma/dispositivo | |
| Entrada testada | Teclado / controle / toque |
| Responsável | |
| Resultado geral | Aprovado / Com ressalvas / Reprovado |
| Ordem das áreas testada | |
| Verificação de pixel art | |
| Bugs bloqueadores | |
| Evidências | |

### Modelo de bug
- **ID:** C4-QA-###
- **Área/etapa:**
- **Pré-condições e save usado:**
- **Passos para reproduzir:**
- **Resultado esperado:**
- **Resultado observado:**
- **Frequência:** Sempre / Às vezes / Uma vez
- **Severidade:** Bloqueador / Alta / Média / Baixa
- **Plataforma, resolução e escala:**
- **Evidência:** captura, vídeo ou log

---
**Nota:** este arquivo define o que testar. Não comprova implementação, execução de testes ou aprovação do capítulo.
