# QA — Checklist de validação do Capítulo 1

**Capítulo:** O Primeiro Contato  
**Engine:** Godot 4.x / GDScript  
**Tipo:** roteiro de testes manuais para o protótipo e para a versão integrada.  
**Status inicial:** pendente de execução e registro de evidências.

> Este documento descreve o que deve ser testado. A existência deste checklist não significa que os testes já foram executados ou aprovados.

## 1. Preparação do teste

Antes de iniciar:

- [ ] Abrir o projeto na versão Godot 4.x definida para o desenvolvimento.
- [ ] Confirmar que a cena principal abre sem erros de parser ou recursos ausentes.
- [ ] Executar o projeto pelo editor.
- [ ] Registrar versão/commit testado, sistema operacional, dispositivo e método de controle.
- [ ] Começar com um save novo e, depois, repetir os testes com um save existente.
- [ ] Verificar a saída de depuração e anotar erros e avisos relevantes.

## 2. Movimento e exploração

- [ ] O jogador aparece no ponto inicial correto.
- [ ] Movimento funciona nas quatro direções.
- [ ] Movimento diagonal não fica mais rápido que o movimento cardinal.
- [ ] Colisões impedem atravessar paredes, móveis e limites do cenário.
- [ ] O jogador não fica preso em cantos ou entre objetos.
- [ ] A câmera acompanha o jogador sem tremer ou mostrar áreas fora do mapa.
- [ ] Mudanças de sala/área preservam posição e estado esperados.
- [ ] Teclado e controle funcionam; toque deve ser testado se fizer parte da build móvel.
- [ ] Pausa, menus e leitura de documentos interrompem corretamente ações de gameplay.

## 3. Interações e objetivos

- [ ] O indicador de interação aparece apenas quando existe algo interativo próximo.
- [ ] A mesma interação não dispara várias vezes por um único acionamento.
- [ ] O jogador recebe feedback ao interagir com objeto bloqueado.
- [ ] Documentos abrem, podem ser lidos e fechados sem travar o movimento.
- [ ] O diário registra os documentos coletados.
- [ ] Objetivos concluídos são atualizados de forma consistente.
- [ ] O jogador consegue identificar o próximo objetivo sem depender de uma pista exclusivamente sonora.

## 4. Puzzles

### P1 — Quadro de energia

- [ ] A pista de ordem baixo → médio → alto está disponível antes da solução.
- [ ] A ordem correta ativa a energia.
- [ ] Ordem incorreta reinicia a combinação sem penalidade injusta.
- [ ] O estado da energia atualiza portas, luzes e objetivos relacionados.
- [ ] Recarregar o save não desfaz indevidamente a energia restaurada.

### P2 — Arquivo de incidente

- [ ] Os registros necessários podem ser encontrados.
- [ ] Horários e códigos são legíveis.
- [ ] A organização cronológica aceita a sequência correta.
- [ ] Erros têm feedback compreensível.
- [ ] A solução revela a credencial/código esperado.
- [ ] Não é possível perder permanentemente um registro essencial.

### P3 — Pressão da contenção

- [ ] O diagrama de segurança pode ser consultado.
- [ ] Símbolos são distinguíveis sem depender apenas de cor.
- [ ] A sequência correta libera a observação da contenção.
- [ ] A sequência incorreta permite nova tentativa.
- [ ] A cutscene C1-02 pode ser acionada uma única vez ou repetida de forma segura, conforme o design final.

## 5. Encontros de campo

### Vigia de Serviço

- [ ] O jogador recebe sinal visual/sonoro antes da aproximação.
- [ ] A entidade patrulha dentro do território definido.
- [ ] Linha de visão e investigação de ruído funcionam como esperado.
- [ ] Quebrar linha de visão permite encerrar a perseguição após o tempo previsto.
- [ ] Armários e portas corta-fogo funcionam como contrajogo.
- [ ] O Vigia não ataca durante menus, documentos, pausa ou cutscenes.
- [ ] A entidade não bloqueia todas as saídas nem causa dano inevitável.
- [ ] O Vigia continua sendo um inimigo de exploração, nunca uma batalha de chefe por turnos.

### Faísca Errante

- [ ] O aviso luminoso antecede cada pulso.
- [ ] A faixa de perigo corresponde à área que causa dano.
- [ ] O ciclo de pulso é consistente e previsível.
- [ ] O jogador pode aguardar o ciclo ou usar a rota segura.
- [ ] O disjuntor auxiliar neutraliza a ameaça conforme o design.
- [ ] O estado neutralizado persiste após salvar e carregar.
- [ ] A Faísca não causa dano quando está visualmente inativa.

## 6. Chefe — Protocolo de Contenção C-01

- [ ] A entrada na arena tem gatilho claro.
- [ ] A arena é integralmente 2D e apresenta os quatro comandos.
- [ ] ANALISAR revela informação concreta.
- [ ] AÇÃO executa apenas a interação contextual esperada.
- [ ] DEFENDER reduz o impacto do pulso anunciado.
- [ ] SINCRONIZAR conclui a etapa final depois que as condições são atendidas.
- [ ] Ações fora de ordem recebem explicação e permitem nova tentativa.
- [ ] Não existe limite de tempo obrigatório para escolher.
- [ ] A derrota retorna a um estado consistente.
- [ ] A vitória estabiliza a contenção e atualiza a flag do capítulo.
- [ ] A saída da arena devolve o jogador à exploração no local correto.
- [ ] Teclado, controle e toque (se suportado pela build) permitem concluir a luta.

## 7. Portas, esconderijos e persistência

- [ ] Porta corta-fogo exige energia restaurada para operar.
- [ ] Abrir/fechar a porta atualiza colisão e estado visual juntos.
- [ ] O ruído da porta é emitido apenas quando previsto.
- [ ] A porta fechada bloqueia corretamente visão e deslocamento do Vigia.
- [ ] Entrar e sair de esconderijos funciona sem prender o jogador.
- [ ] O jogador não pode ser visto pelo Vigia enquanto o esconderijo estiver ativo.
- [ ] Carregar um save não coloca o jogador escondido ou dentro de colisão.
- [ ] Estado da porta, energia, puzzle, Faísca e documentos persiste corretamente.
- [ ] Checkpoint restaura o jogador em posição segura.
- [ ] Morrer/reiniciar não duplica itens, flags ou documentos.

## 8. Final do capítulo

- [ ] O elevador só ativa após os objetivos obrigatórios.
- [ ] A cutscene C1-03 não pode ser interrompida de forma que corrompa o progresso.
- [ ] O indicador desce além do nível esperado.
- [ ] A segunda luz de conexão acende.
- [ ] O texto aparece exatamente: **CONEXÃO LOCAL: 02 USUÁRIOS**.
- [ ] A sequência termina sem explicar quem é o segundo usuário.
- [ ] O jogador chega ao fim do capítulo e a transição para o Capítulo 2 funciona.

## 9. Acessibilidade e estabilidade

- [ ] Texto legível em resoluções suportadas.
- [ ] Contraste suficiente em menus, objetivos e pistas.
- [ ] Toda pista sonora essencial possui equivalente visual/textual.
- [ ] Flash, tremor e distorção podem ser reduzidos/desativados quando aplicável.
- [ ] Nenhum puzzle depende apenas de distinguir cores.
- [ ] Não há softlocks em rotas, portas, puzzles ou arenas.
- [ ] Não há crash ao salvar, carregar, pausar ou trocar de cena.
- [ ] Desempenho permanece estável no dispositivo-alvo definido pela produção.
- [ ] Controle de jogo permanece funcional após abrir/fechar menus e cutscenes.

## 10. Testes de regressão após correções

Sempre que uma correção tocar em movimento, interação, flags, save/load ou IA, repetir os testes relacionados e também:

- [ ] Iniciar nova partida.
- [ ] Carregar save anterior à mudança.
- [ ] Carregar save posterior à mudança, se compatível.
- [ ] Completar o fluxo principal do início ao elevador.
- [ ] Verificar que o Capítulo 2 continua acessível.
- [ ] Confirmar que nenhuma correção quebrou teclado, controle ou toque suportado.

## 11. Modelo de registro de bug

Copiar este bloco para cada problema encontrado:

### BUG — [ID curto e título]
- **Build/commit:**
- **Dispositivo e sistema:**
- **Cena/área:**
- **Controle utilizado:**
- **Pré-condições:**
- **Passos para reproduzir:**
  1.
  2.
  3.
- **Resultado esperado:**
- **Resultado observado:**
- **Frequência:** sempre / às vezes / uma vez
- **Severidade:** bloqueador / alta / média / baixa
- **Evidência:** captura, vídeo ou trecho do log
- **Status:** aberto / em correção / corrigido / retestado

## 12. Critério de aprovação do capítulo

O Capítulo 1 só deve ser considerado **testado** quando:

1. O fluxo principal puder ser concluído do início ao elevador sem softlock.
2. Os três puzzles funcionarem com pistas claras.
3. O Vigia, a Faísca e o C-01 tiverem seus contrajogos validados.
4. Save, load e checkpoints preservarem os estados importantes.
5. A conclusão e a transição para o Capítulo 2 funcionarem.
6. Os bugs bloqueadores e de alta severidade estiverem resolvidos ou formalmente aceitos pela produção.

**Regra de status:** marcar cada item somente após executar o teste na build correspondente e registrar evidência. Não marcar como aprovado com base apenas em leitura de código ou no fato de existir uma cena.

## Verificação visual obrigatória — pixel art 2D

- [ ] Todos os personagens, inimigos, chefes, objetos, tiles, cenários, partículas, efeitos, ícones e elementos de interface usam pixel art.
- [ ] Nenhum asset apresenta suavização, interpolação borrada ou aparência vetorial/3D incompatível com a direção visual.
- [ ] Sprites e tiles mantêm escala e nitidez coerentes entre tamanho nativo e escala de jogo.
- [ ] Animações preservam a leitura dos pixels e não escondem pistas, comandos ou texto.
- [ ] A interface mantém legibilidade sem abandonar a linguagem pixel art.
- [ ] O capítulo foi revisado em captura da build e no dispositivo/plataforma-alvo.

**Referência:** [Diretrizes globais de arte pixel art](DIRETRIZES_ARTE_PIXEL_ART.md). A resolução-base e a grade exatas devem seguir a configuração confirmada no projeto Godot; não inventar valores durante o QA.
