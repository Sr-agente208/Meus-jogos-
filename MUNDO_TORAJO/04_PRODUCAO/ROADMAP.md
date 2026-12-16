# Plano de produção — Algorithomus

## Etapa 1 — Organização e pré-produção
- [x] Criar índice do projeto Mundo Torajo.
- [x] Separar os quatro capítulos por pastas.
- [x] Registrar lore e regras de continuidade.
- [x] Indexar documentos técnicos existentes.
- [x] Criar planos de produção dos quatro capítulos.
- [x] Definir puzzles, cutscenes, entidades e áudio em nível de design.
- [x] Criar especificação compartilhada e plano de testes.
- [ ] Revisar os conceitos com o usuário.
- [x] Confirmar Godot 4.x como engine oficial; jogo integralmente 2D.

## Etapa 2 — Design detalhado
- [x] Criar mapas esquemáticos e fluxo de áreas.
- [x] Especificar puzzles e soluções.
- [x] Criar fichas iniciais de entidades e estados de IA.
- [x] Definir um chefe e dois inimigos comuns exclusivos por capítulo, com território e contrajogo.
- [x] Separar batalhas de chefe por turnos de encontros de campo top-down.
- [x] Planejar cutscenes com IDs e gatilhos.
- [x] Criar matriz de áudio e assets.
- [ ] Produzir e validar mapas de greybox em Godot 2D, incluindo os territórios de cada inimigo e as quatro arenas de chefe.
- [ ] Escrever diálogos e documentos coletáveis definitivos. (Capítulo 2: roteiro narrativo e quatro coletáveis já estruturados; falta revisão final e implementação.)
- [x] Criar pacote narrativo inicial do Capítulo 2 — [roteiro e coletáveis](../01_CAPITULOS/CAPITULO_02_ECOS_DE_VERADE/ROTEIRO_NARRATIVO_E_COLETAVEIS.md).
- [ ] Criar fichas visuais finais das entidades.
- [x] Definir briefings visuais e identidade dos pôsteres dos quatro capítulos.
- [ ] Gerar/exportar as quatro artes finais e adicioná-las ao repositório.

## Etapa 3 — Protótipo técnico Godot 2D
- [x] Criar estrutura inicial do projeto Godot 4.x.
- [x] Criar cena modular do jogador e script de movimento 2D.
- [x] Criar primeira sala esquemática com colisões, terminal, dois registros, entidade perseguidora, integridade e saída.
- [ ] Abrir o projeto no Godot e corrigir erros de importação/parser.
- [ ] Testar movimento, colisões, interação, sequência do terminal e saída em execução real.
- [ ] Separar sistemas em cenas e scripts modulares.
- [x] Criar uma primeira arena de teste por turnos para o Protocolo C-01 (validação no Godot ainda pendente).
- [ ] Evoluir a arena C-01 para controlador compartilhado de batalhas por turnos e integração narrativa.
- [x] Implementar protótipos iniciais do Vigia e da Faísca Errante no mapa de teste do Capítulo 1.
- [ ] Evoluir os protótipos para máquinas de estados completas, colisões de navegação e contrajogos do mapa final.
- [ ] Criar testes de padrões, avisos, contrajogos, checkpoint e acessibilidade antes de avançar aos capítulos 2–4.
- [x] Criar arquivo/diário básico para consultar registros coletados.
- [ ] Criar inventário de itens e recursos.
- [ ] Criar HUD e configurações básicas.
- [x] Implementar salvamento local manual (F5/F9) e checkpoint local.
- [ ] Testar save/load em execução real e ampliar persistência para todos os estados de capítulo.

## Etapa 4 — Produção por capítulo
- [ ] Capítulo 1 — O Primeiro Contato.
- [ ] Capítulo 2 — Ecos de Verade.
- [ ] Capítulo 3 — O Despertar Azul.
- [ ] Capítulo 4 — O Eco Azul.

## Material de validação

- [x] Criar [checklist de QA do Capítulo 1](QA_CHECKLIST_CAPITULO_01.md). A criação do roteiro está concluída; os testes em build continuam pendentes.
- [x] Criar [checklist de QA do Capítulo 2](QA_CHECKLIST_CAPITULO_02.md). A criação do roteiro está concluída; os testes em build continuam pendentes.
- [x] Criar [checklist de QA do Capítulo 3](QA_CHECKLIST_CAPITULO_03.md). A criação do roteiro está concluída; os testes em build continuam pendentes.
- [x] Criar [checklist de QA do Capítulo 4](QA_CHECKLIST_CAPITULO_04.md). A criação do roteiro está concluída; os testes em build continuam pendentes.
- [x] Criar [checklist de integração geral](QA_CHECKLIST_INTEGRACAO_GERAL.md) para continuidade, sistemas compartilhados, controles, acessibilidade, pixel art e campanha completa. A execução em build continua pendente.
- [x] Registrar [diretrizes de arte pixel art](DIRETRIZES_ARTE_PIXEL_ART.md) como padrão visual global do jogo.
- [x] Auditar a continuidade dos quatro capítulos, alinhar o chefe tutorial C-01 com o sistema de batalhas e vincular a regra de pixel art ao guia Muse, ao GDD e aos planos dos capítulos.
- [x] Criar [relatório de consistência geral](RELATORIO_DE_CONSISTENCIA_GERAL.md) com decisões confirmadas e pendências de validação.

## Nova funcionalidade de menu — seleção de capítulo e perfil de sinal
- [x] Especificar o fluxo, os três perfis temáticos, os desbloqueios e a proteção do save principal ([documento de seleção](../06_JOGO_GODOT/SELECAO_DE_CAPITULO_E_PERFIL_DE_SINAL.md)).
- [ ] Implementar no Godot a seleção de capítulo e os perfis Sinal Estável, Sinal Oscilante e Sinal Crítico, conforme a [especificação](../06_JOGO_GODOT/SELECAO_DE_CAPITULO_E_PERFIL_DE_SINAL.md); validar desbloqueios, replay separado e save/load.
- [ ] Integrar telas e navegação por teclado, gamepad e touch.

## Etapa 5 — Testes e finalização
- [x] Definir plano de testes.
- [ ] Testar progressão e checkpoints.
- [ ] Testar acessibilidade e legibilidade.
- [ ] Balancear áudio e efeitos visuais.
- [ ] Validar builds exportadas para as plataformas escolhidas.
- [ ] Corrigir bugs e softlocks.
- [ ] Validar o final e a sequência pós-créditos.
- [ ] Preparar build de teste.

## Critério de status
- **Ideia:** conceito em discussão.
- **Planejado:** escopo descrito, sem implementação.
- **Em desenvolvimento:** existe implementação em andamento.
- **Implementado:** funcionalidade existe no projeto.
- **Testado:** funcionalidade foi verificada em build.

Não marcar como implementado ou testado sem evidência no código ou em uma build.


## Pacotes narrativos para Muse

- [x] Criar roteiro de integração e coletáveis do Capítulo 1 — quatro registros, cenas, mensagens e flags.
- [x] Criar roteiro de integração e coletáveis do Capítulo 3 — quatro registros, cenas, puzzles e despertar do Núcleo.
- [x] Criar roteiro de integração e coletáveis do Capítulo 4 — quatro registros, áreas Eco, selos, confronto final e pós-créditos.
- [x] Confirmar que o roteiro do Capítulo 2 já existe e vinculá-lo ao guia de transferência.
- [ ] Integrar os quatro pacotes narrativos no projeto Godot.
- [ ] Validar gatilhos, flags, salvamento, legendas e cenas em execução real.



## Manuais de gameplay para Muse — produção incremental

- [x] Capítulo 1 — manual de gameplay, progressão por área, IA de encontros, chefe, HUD, diário, salvamento, checkpoints e critérios de aceite.
- [x] Capítulo 2 — manual de gameplay detalhado.
- [x] Capítulo 3 — manual de gameplay detalhado.
- [x] Capítulo 4 — manual de gameplay detalhado.
- [ ] Integração e validação dos manuais no projeto Godot pelo Muse.



- [x] Capítulo 2 — manual de gameplay detalhado para Muse: áreas, rotas, puzzles, inimigos, chefe, mapa, diário, persistência, checkpoints e critérios de aceite.
- [ ] Integrar o manual do Capítulo 2 no projeto Godot e validar em execução real.


- [x] Capítulo 3 — manual de gameplay detalhado para Muse: áreas, puzzles, inimigos, chefe, despertar, diário, persistência, checkpoints e critérios de aceite.
- [ ] Integrar o manual do Capítulo 3 no projeto Godot e validar em execução real.


- [x] Capítulo 4 — manual de gameplay detalhado para Muse: Matriz Central, três áreas Eco, selos, convergência, inimigos, chefe Reflexo, final e pós-créditos.
- [ ] Integrar o manual do Capítulo 4 no projeto Godot e validar em execução real.

## Nova mecânica de combate — adaptação dos chefes
- [x] Especificar adaptação limitada e legível para os quatro chefes, com contrajogo e memória restrita à batalha atual ([documento do sistema](../03_SISTEMAS/SISTEMA_DE_ADAPTACAO_DOS_CHEFES.md)).
- [ ] Integrar respostas adaptativas exclusivas de C-01, Repetidor, Arquivista e Reflexo no Godot.
- [ ] Testar os três perfis de sinal, reinício de batalha, acessibilidade e prevenção de loops/dano inevitável.


## Escopo e integração da versão base

- [x] Registrar a decisão de produzir primeiro o jogo original simples, integralmente 2D em pixel art; remake permanece como etapa futura.
- [x] Documentar limites da versão base, preparação modular e critérios de aceite ([escopo e integração dos sistemas](ESCOPO_VERSAO_BASE_E_INTEGRACAO_DE_SISTEMAS.md)).
- [ ] Consolidar exploração, câmera, colisões e transições de área.
- [ ] Padronizar interação com objetos, terminais, portas, personagens e itens.
- [ ] Integrar inventário enxuto com itens-chave e progressão.
- [ ] Integrar diário/coletáveis com flags de descoberta.
- [ ] Consolidar flags nomeadas para puzzles, eventos, chefes e capítulos.
- [ ] Integrar save/load e checkpoints com inventário, diário e flags.
- [ ] Integrar o ciclo de batalha ao mapa sem perda de estado.
- [ ] Validar navegação por teclado e gamepad em menus e gameplay.
- [ ] Executar os critérios de aceite do documento de escopo no Godot e registrar evidências.

**Regra de produção:** os itens marcados como concluídos acima indicam documentação/decisão concluída, não sistemas de jogo implementados. A versão base não deve receber requisitos exclusivos do remake.
