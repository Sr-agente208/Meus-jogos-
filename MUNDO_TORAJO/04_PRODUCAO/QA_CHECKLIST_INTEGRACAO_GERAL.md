# QA de integração geral — ALGORTHOMUS.EXE

**Finalidade:** validar a integração dos quatro capítulos como um único jogo 2D simples em Godot 4.x.
**Responsável pela integração e execução:** Muse / produção.
**Status:** roteiro preparado; nenhum item abaixo está aprovado até ser executado numa build identificada.
**Regra visual:** todo o jogo é pixel art 2D. O remake é futuro e não faz parte desta entrega.

> Este checklist complementa os quatro checklists individuais. Não substitui testes por capítulo nem comprova que as funcionalidades já existem.

## 1. Preparação da build

- [ ] Registrar commit, versão do Godot 4.x, plataforma e data da build.
- [ ] Abrir o projeto no editor sem erros de importação ou parser.
- [ ] Executar a cena inicial e confirmar que a janela abre e fecha corretamente.
- [ ] Registrar avisos e erros do console.
- [ ] Confirmar resolução-base, viewport, escala inteira quando possível e filtro nearest/sem suavização para pixel art.
- [ ] Confirmar que todos os assets usados na build estão incluídos e carregam sem erro.

## 2. Continuidade entre capítulos

- [ ] Novo jogo inicia no Capítulo 1 — O Primeiro Contato.
- [ ] A conclusão do Capítulo 1 libera o Capítulo 2 — Ecos de Verade.
- [ ] A conclusão do Capítulo 2 libera o Capítulo 3 — O Despertar Azul.
- [ ] O despertar do Núcleo Azul encerra o Capítulo 3 e prepara a entrada no Capítulo 4.
- [ ] O Capítulo 4 — O Eco Azul conclui a campanha principal.
- [ ] Registros, flags, itens-chave e estados narrativos necessários atravessam as transições.
- [ ] Nenhum capítulo exige que o jogador tenha coletado um item opcional para continuar.
- [ ] Carregar um save de cada transição não duplica cutscenes, recompensas ou flags.
- [ ] O final e os créditos ocorrem uma vez; ZERAL_// aparece apenas no pós-créditos.

## 3. Sistemas compartilhados

- [ ] Movimento top-down, colisões e interação funcionam em todas as áreas.
- [ ] Diálogos, legendas e registros podem ser abertos, fechados e revisitados sem travar o jogo.
- [ ] HUD, integridade, inventário e diário mantêm estados consistentes.
- [ ] Checkpoints e save/load preservam progresso e não geram softlocks.
- [ ] Pausa, retorno ao menu e encerramento funcionam durante exploração e batalha.
- [ ] Transições entre exploração top-down e arenas laterais 2D funcionam sem cenas 3D.
- [ ] Os quatro comandos de chefe (ANALISAR, AÇÃO, DEFENDER e SINCRONIZAR) têm comportamento consistente e explicações contextuais.
- [ ] Inimigos comuns continuam sendo encontros de campo; somente os quatro chefes abrem batalhas por turnos.

## 4. Teclado, controle e toque

- [ ] Teclado funciona na exploração, menus, puzzles, diálogos e batalhas.
- [ ] Controle funciona na exploração, menus, puzzles, diálogos e batalhas.
- [ ] Toque funciona onde estiver previsto na plataforma-alvo.
- [ ] Foco selecionado é sempre visível e a navegação não depende exclusivamente de mouse.
- [ ] Nenhum comando exige pressionamento rápido ou sequência de reflexos.
- [ ] Remapear ou alternar dispositivo não deixa entradas presas nem perde o foco.

## 5. Acessibilidade e clareza

- [ ] Toda informação importante de áudio também possui alternativa visual ou textual.
- [ ] Nenhum puzzle obrigatório depende apenas de cor ou som.
- [ ] Texto, HUD e comandos têm contraste e tamanho legíveis.
- [ ] Flashes, tremor, distorção e volume podem ser reduzidos conforme opções disponíveis.
- [ ] Pistas importantes podem ser revistas no diário ou na interface correspondente.
- [ ] Ataques de chefes são telegrafados e há tempo ilimitado para escolher no modo padrão.

## 6. Auditoria visual — pixel art

- [ ] Todos os assets do jogo são pixel art: sprites, tiles, cenários, objetos, animações, efeitos, partículas, ícones e UI.
- [ ] Não há modelos 3D, vetores suavizados ou filtros que borrem os pixels.
- [ ] A escala, densidade de pixels, contornos e paletas são coerentes entre os quatro capítulos.
- [ ] Sprites permanecem nítidos no tamanho nativo e na escala de jogo.
- [ ] Glitches e efeitos não ocultam texto, comandos, pistas ou indicadores.
- [ ] Capturas de cada capítulo foram revisadas em resolução e escala reais.
- [ ] A resolução-base e a grade foram registradas a partir da configuração real do projeto, sem suposições.

**Referência visual:** [Diretrizes de arte pixel art](DIRETRIZES_ARTE_PIXEL_ART.md).

## 7. Desempenho, estabilidade e regressão

- [ ] A build mantém desempenho estável na plataforma-alvo escolhida.
- [ ] Não há travamentos ao trocar de cena, abrir menus, carregar saves ou iniciar batalhas.
- [ ] Não há softlocks em rotas alternativas, puzzles ou após derrotas.
- [ ] Repetir os testes afetados depois de cada correção.
- [ ] Verificar logs e erros após concluir cada capítulo.
- [ ] Testar uma campanha completa do início ao pós-créditos.

## 8. Registro da rodada

| Campo | Registro |
|---|---|
| Data | |
| Commit/build | |
| Versão Godot | |
| Plataforma/dispositivo | |
| Controles testados | |
| Responsável | |
| Resultado | Não iniciado / Aprovado / Aprovado com ressalvas / Reprovado |
| Bugs bloqueadores | |
| Evidências (capturas/logs/vídeos) | |

### Modelo de bug

- **ID:** INT-QA-###
- **Capítulo/cena:** 
- **Build/commit:** 
- **Pré-condições:** 
- **Passos para reproduzir:** 
- **Resultado esperado:** 
- **Resultado observado:** 
- **Frequência:** Sempre / Às vezes / Uma vez
- **Severidade:** Bloqueador / Alta / Média / Baixa
- **Plataforma e controle:** 
- **Evidência:** 
- **Status:** Aberto / Em correção / Corrigido / Retestado

## 9. Critério de aprovação global

A campanha só pode ser declarada integrada e testada quando:

1. Os quatro capítulos forem concluídos em sequência numa build identificada.
2. Save/load, flags e checkpoints preservarem a continuidade.
3. Teclado e controle funcionarem nos fluxos principais.
4. Os quatro chefes e os encontros comuns tiverem seus contrajogos validados.
5. A acessibilidade e as alternativas a áudio/cor forem verificadas.
6. A direção pixel art 2D estiver consistente em todos os capítulos.
7. Não houver bugs bloqueadores ou softlocks conhecidos.
8. O final, os créditos e o pós-créditos forem validados.

**Importante:** preencher este documento não significa aprovação. Marcar cada item somente após execução real e evidência.


## 10. Seleção de capítulo e perfil de sinal

- [ ] Iniciar abre seleção de capítulo; Continuar retoma diretamente o save.
- [ ] Capítulo 1 começa desbloqueado e cada capítulo seguinte só libera após concluir o anterior.
- [ ] Capítulos bloqueados aparecem com aviso textual e não aceitam confirmação.
- [ ] Selecionar capítulo abre a tela de perfis: Sinal Estável, Sinal Oscilante e Sinal Crítico.
- [ ] Os nomes não são substituídos por Fácil/Normal/Difícil.
- [ ] Cada perfil altera os parâmetros previstos sem remover conteúdo narrativo ou solução de puzzle.
- [ ] Chefes mantêm avisos claros e tempo suficiente para decidir nos três perfis.
- [ ] O perfil selecionado persiste na sessão/save e é exibido no resumo/pausa.
- [ ] Replay de capítulo não sobrescreve o save principal nem duplica recompensas/flags.
- [ ] Teclado, gamepad e touch navegam nas telas; foco visível em todos.
- [ ] Layout e textos são legíveis em retrato e paisagem, em pixel art 2D.
- [ ] Bloqueios, desbloqueios, replay e save/load foram testados em build identificada.

**Referência:** [Especificação de seleção de capítulo e perfil de sinal](../06_JOGO_GODOT/SELECAO_DE_CAPITULO_E_PERFIL_DE_SINAL.md).

## 11. Adaptação dos chefes

- [ ] Os quatro chefes reconhecem padrões repetidos somente dentro da batalha atual.
- [ ] Uma escolha isolada não dispara adaptação.
- [ ] Cada chefe apresenta uma resposta distinta e coerente com sua identidade.
- [ ] A mudança é anunciada antes do efeito, com pista visual/textual.
- [ ] O jogador pode contrariar a adaptação variando comandos ou usando ANALISAR.
- [ ] Nenhum comando é invalidado e nenhuma ação confirmada é cancelada.
- [ ] Sinal Estável, Oscilante e Crítico ajustam a pressão sem remover contrajogo.
- [ ] Reiniciar a batalha limpa os contadores adaptativos.
- [ ] Não há perfil pessoal permanente nem coleta de dados fora da batalha.
- [ ] Pistas funcionam sem áudio e sem depender apenas de cor.
- [ ] Não existem loops de adaptação, dano inevitável ou softlocks.
- [ ] A apresentação permanece em pixel art 2D.

**Referência:** [Sistema de adaptação dos chefes](../03_SISTEMAS/SISTEMA_DE_ADAPTACAO_DOS_CHEFES.md).
