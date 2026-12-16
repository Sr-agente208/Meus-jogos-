# PACOTE DE TRANSFERÊNCIA — MUSE

Este documento é o ponto de entrada para qualquer pessoa ou assistente que vá continuar o desenvolvimento de **Mundo Torajo — ALGORTHOMUS.EXE**. Leia-o antes de alterar código, história ou estrutura.

## 1. Identidade do projeto
- **Gênero:** terror psicológico e tecnológico, com mistério, exploração, puzzles e perseguição.
- **Estrutura narrativa:** quatro capítulos.
- **Universo:** interpretação de fã do universo Mundo Torajo; separar fatos do material de referência de ideias originais criadas para este jogo.
- **Idioma de produção:** português brasileiro.
- **Direção visual obrigatória:** jogo inteiramente **2D**, do início ao fim.
- **Paleta:** roxo, azul, preto e tons frios. Vermelho e dourado são acentos narrativos.
- **Prioridade:** atmosfera, legibilidade, tensão crescente, exploração e coerência narrativa.

## 2. Decisões que não devem ser alteradas sem autorização
1. O jogo é **100% 2D**. Não criar modelos, cenários ou fases 3D, nem converter o projeto para 3D.
2. Personagens em sprites/rigs 2D, tilesets, planos, partículas, iluminação, sombras, parallax, interface e cutscenes 2D.
3. **Godot 4.x é a engine oficial do jogo principal.** Todo o jogo será desenvolvido em GDScript e cenas 2D. Não usar outra engine para a implementação principal.
4. O protótipo HTML/CSS/JS existente é legado e deve ser preservado como referência de mecânicas. A implementação principal está em `06_JOGO_GODOT/`.
5. Não transformar ZERAL no antagonista principal deste primeiro jogo. ZERAL está reservado para a sequência e deve aparecer apenas como mistério/gancho pós-créditos.
6. Não apagar nem reescrever lore, capítulos ou sistemas sem comparar com os documentos de referência e registrar a mudança.
7. Não afirmar que algo está implementado, testado ou jogável sem verificar o código/build correspondente.

Documentos de decisão: [Diretriz visual 2D](DIRETRIZ_VISUAL_2D.md) · [Resumo geral / GDD](RESUMO_GERAL.md) · [Guia de conteúdo](GUIA_DE_CONTEUDO.md)

## 3. História e capítulos
### Capítulo 1 — O Primeiro Contato
Complexo de pesquisas, pátio, recepção, arquivo, sala de energia, laboratório de contenção, corredor de serviço e elevador. Inclui puzzle de energia, arquivo e contenção. Entidade: Vigia de Serviço. Gancho final: **CONEXÃO LOCAL: 02 USUÁRIOS**.

### Capítulo 2 — Ecos de Verade
Cidade de Verade, com praça como hub, biblioteca, central de comunicações, mercado, passagem pluvial e terminal subterrâneo. Inclui puzzles de frequência, roteador e mensagem falsa. Entidade: Repetidor, que imita sons. Revelação: **O EXPERIMENTO NÃO FOI INTERROMPIDO. ELE FOI TRANSFERIDO.**

### Capítulo 3 — O Despertar Azul
Instalação central, doca, arquivo, galeria, sincronização, setor de memória, anel de contenção e Câmara do Núcleo. Puzzles de linha do tempo, ondas e memórias. Entidade: Arquivista. Fala-chave do Núcleo: **EU LEMBRO DE VOCÊ.**

### Capítulo 4 — O Eco Azul
Matriz central e ecos dos capítulos anteriores, convergindo para a sala do espelho. Os puzzles retomam mecânicas anteriores. A presença Reflexo age de forma independente. Final: **Ele não acordou sozinho. Algo o observava… enquanto você jogava.** Pós-créditos: **ZERAL_//**.

Planos completos: [Índice dos capítulos](../01_CAPITULOS/README.md) · [Capítulo 1](../01_CAPITULOS/CAPITULO_01_O_PRIMEIRO_CONTATO/PLANO_DE_PRODUCAO.md) · [Capítulo 2](../01_CAPITULOS/CAPITULO_02_ECOS_DE_VERADE/PLANO_DE_PRODUCAO.md) · [Capítulo 3](../01_CAPITULOS/CAPITULO_03_O_DESPERTAR_AZUL/PLANO_DE_PRODUCAO.md) · [Capítulo 4](../01_CAPITULOS/CAPITULO_04_O_ECO_AZUL/PLANO_DE_PRODUCAO.md)

## 4. Sistemas e atmosfera
- HUD conceitual: C.O.R. Meter (Corruption %), BPM, Echo Field e Interface Viva.
- Sanidade Algorítmica em faixas: Estável (0–25%), Fragmentado (25–60%), Corrompido (60–90%) e Assimilado (90–100%). Conferir a especificação compartilhada antes de implementar para evitar divergências de nomenclatura.
- IA conceitual com modos Observador, Mimetizador e Dominante.
- Progressão conceitual: Offline, Handshake, Sync, Merge e Upload.
- A tensão deve vir de som, ritmo, luz, composição e comportamento das entidades; jumpscares não devem substituir construção de atmosfera.
- O jogo não precisa de microfone. Não gravar, transmitir ou acessar áudio do jogador. Recursos que envolvam dados do dispositivo exigem transparência e autorização explícita.

Referências: [Sistemas técnicos](../03_SISTEMAS/README.md) · [Especificação compartilhada](../03_SISTEMAS/ESPECIFICACAO_COMPARTILHADA.md) · [Matriz de áudio e assets](../03_SISTEMAS/MATRIZ_DE_AUDIO_E_ASSETS.md) · [Mapa macro de Verade](MAPA_MACRO_VERADE.md) · [Lore e continuidade](../02_LORE/LORE_E_CONTINUIDADE.md)

## 5. Estado real do desenvolvimento
### Já existe no repositório
- Documentação de pré-produção e planos dos quatro capítulos.
- Diretriz visual 2D, mapa macro, lore, especificações, roadmap e plano de testes.
- Fundação inicial do projeto Godot 4.x em `06_JOGO_GODOT/`, com `project.godot`, cenas 2D e scripts GDScript.
- Protótipo web anterior em `05_PROTOTIPO_WEB/`, preservado como referência legada.
- O protótipo inclui movimento por teclado, colisões, terminal com código 208, dois registros coletáveis, perseguição de entidade, medidor de integridade, porta final e tela de conclusão.
- Novos documentos de produção: plano de implementação, especificação de controles mobile e roteiro da cutscene de abertura. São planos, não recursos implementados.

### Limitações conhecidas do protótipo
- Formas geométricas provisórias em vez de arte final.
- Sem áudio, salvamento persistente, controles mobile ou suporte a controle físico.
- O progresso reinicia ao atualizar a página.
- É uma prova de conceito do primeiro capítulo, não os quatro capítulos completos.
- Abrir o projeto no editor Godot 4.x e testar em execução real antes de declarar qualquer correção ou recurso como validado.

Abrir o projeto principal: [README Godot](../06_JOGO_GODOT/README.md) · [project.godot](../06_JOGO_GODOT/project.godot) · [Cena principal](../06_JOGO_GODOT/scenes/main.tscn) · [Script principal](../06_JOGO_GODOT/scripts/main.gd). Referência legada: [protótipo web](../05_PROTOTIPO_WEB/README.md).

## 6. Ordem recomendada para continuar
1. Ler este pacote, o GDD, a diretriz 2D e os quatro planos de capítulo.
2. Abrir e validar `06_JOGO_GODOT/` no Godot 4.x antes de ampliar o projeto.
3. Listar o que está implementado, parcialmente implementado e apenas planejado.
4. Estabilizar o ciclo principal do Capítulo 1 em GDScript e cenas 2D.
5. Substituir formas provisórias por sprites, tilesets, animações e efeitos 2D consistentes.
6. Implementar áudio original, controles touch, checkpoints e salvamento, com testes.
7. Migrar e expandir os capítulos mantendo continuidade de puzzles, entidades, pistas e evolução narrativa.
8. Atualizar os READMEs e este documento sempre que uma decisão estrutural mudar.

## 7. Regras de colaboração e entrega
- Trabalhar em alterações pequenas e verificáveis.
- Antes de substituir arquivos, ler a versão atual.
- Não remover conteúdo só porque parece repetido; verificar se é referência de lore ou decisão de design.
- Ao concluir uma tarefa, informar arquivos alterados, funcionalidades realmente implementadas, testes executados e limitações restantes.
- Manter nomes de arquivos e pastas em português, seguindo o padrão atual.
- Registrar decisões novas no GDD e nos documentos afetados.
- Não publicar chaves de API, senhas, tokens ou dados pessoais.
- O GitHub guarda arquivos e histórico; não concede automaticamente acesso a outro assistente. Para o Muse usar este material, o responsável deve fornecer o link do repositório/documento ou conectar a ferramenta adequada.

## 8. Repositório
Projeto: https://github.com/Sr-agente208/Meus-jogos-

Este arquivo é o índice de transferência. Em caso de conflito, decisões explícitas do responsável e documentos de decisão mais recentes prevalecem sobre ideias antigas ou sugestões ainda não aprovadas.


## 9. Novo padrão de chefes — batalhas 2D por turnos
Foi definido um sistema de confrontos inspirado na estrutura de RPGs portáteis clássicos: arena lateral 2D, sprites, menu de comandos e turnos. É apenas referência de formato; não copiar personagens, interface, efeitos, sons ou regras específicas de outra franquia.

Comandos-base: **ANALISAR**, **AÇÃO**, **DEFENDER** e **SINCRONIZAR**. O jogador escolhe sem limite de tempo no modo padrão. Chefes anunciam ataques, têm fases com padrões aprendíveis e podem ser contidos ou estabilizados em vez de destruídos.

- Capítulo 1: Vigia de Serviço continua como encontro de observação/perseguição, não chefe de batalha.
- Capítulo 2: Repetidor — Núcleo de Transmissão.
- Capítulo 3: Arquivista — Instância de Segurança.
- Capítulo 4: Reflexo — Protocolo Espelho, confronto narrativo final.

Documento central: [Sistema de batalhas por turnos](../03_SISTEMAS/SISTEMA_DE_BATALHAS_POR_TURNOS.md). Os planos dos capítulos 2, 3 e 4 detalham seus respectivos confrontos.

**Status:** documentação de design criada e sincronizada; o sistema ainda não foi implementado no código do jogo.


## 10. Tecnologia oficial — Godot 2D
A decisão mais recente do responsável pelo projeto substitui a orientação antiga: **Godot 4.x é a engine oficial do jogo principal**. Todo o conteúdo jogável, incluindo exploração, puzzles, cutscenes, interfaces e batalhas por turnos, deve ser implementado em Godot e permanecer 2D.

- Projeto: [06_JOGO_GODOT](../06_JOGO_GODOT/README.md)
- Controles: [CONTROLES_E_ACESSIBILIDADE.md](../06_JOGO_GODOT/CONTROLES_E_ACESSIBILIDADE.md)
- Diretriz técnica: [DIRETRIZ_TECNICA_GODOT.md](DIRETRIZ_TECNICA_GODOT.md)
- Protótipo web: manter em `05_PROTOTIPO_WEB/` como referência, sem tratá-lo como versão principal.
- Estado atual: existe uma fundação inicial de projeto, cena principal, cena do jogador e scripts básicos. Ainda precisa ser aberta e validada no editor Godot; não declarar como build testada antes disso.


## 11. Diretriz obrigatória — inimigos e chefes com identidade própria
O catálogo central agora define **um chefe por capítulo e dois inimigos comuns por capítulo**, cada um com local de gameplay, comportamento, sinal de preparação e contrajogo exclusivos.

- Chefes: batalhas laterais 2D por turnos, com regras próprias.
- Inimigos comuns: encontros de campo top-down integrados ao mapa, sem abrir a arena de chefe.
- Capítulo 1: Protocolo de Contenção C-01; Vigia de Serviço e Faísca Errante.
- Capítulo 2: Repetidor; Eco Isca e Nó Parasita.
- Capítulo 3: Arquivista; Indexador e Duplicata de Memória.
- Capítulo 4: Reflexo; Eco Desalinhado e Fragmento de Superfície.

Leia [Catálogo de inimigos e encontros](../03_SISTEMAS/CATALOGO_DE_INIMIGOS_E_ENCONTROS.md) e [Sistema de batalhas](../03_SISTEMAS/SISTEMA_DE_BATALHAS_POR_TURNOS.md) antes de criar novos inimigos. Não reutilizar a mesma mecânica apenas trocando nome, velocidade ou sprite. Os documentos são especificações; só marcar como implementado depois de criar e testar cenas/scripts no Godot.


## Seleção de capítulo e dificuldade temática

Implementar o fluxo **Iniciar → Selecionar capítulo → Definir estabilidade do sinal**. O jogador escolhe primeiro um dos capítulos desbloqueados e depois um perfil: **SINAL ESTÁVEL** (mais assistência e recuperação), **SINAL OSCILANTE** (balanceamento padrão recomendado) ou **SINAL CRÍTICO** (maior pressão e menor margem para erro). Não usar Fácil/Normal/Difícil como títulos.

O Capítulo 1 começa desbloqueado; os capítulos seguintes liberam ao concluir o anterior. **Continuar** retoma o save sem reabrir a seleção. Replay de capítulo precisa usar ramo/slot separado para não apagar a campanha principal. Os três perfis preservam conteúdo, lógica dos puzzles, pistas obrigatórias e ataques de chefe telegrafados.

Leia e siga a especificação completa: [Seleção de capítulo e perfil de sinal](../06_JOGO_GODOT/SELECAO_DE_CAPITULO_E_PERFIL_DE_SINAL.md). Esta funcionalidade está especificada, mas ainda não deve ser considerada implementada ou testada.

## Mecânica adicional — chefes que aprendem durante a batalha

Implementar adaptação de comportamento nos quatro chefes principais. Eles observam padrões repetidos apenas durante o confronto atual e respondem com estratégias próprias, anunciadas e com contrajogo. C-01 recalcula a contenção; Repetidor cria ecos de hábitos; Arquivista classifica padrões e reorganiza ataques já ensinados; Reflexo imita o estilo recente do jogador.

A adaptação nunca deve anular um comando, punir uma escolha isolada, esconder pistas ou acessar dados fora da batalha. Reiniciar o confronto limpa os contadores. Os perfis Sinal Estável, Oscilante e Crítico ajustam a pressão e a rapidez de resposta sem tornar o combate injusto.

Leia a especificação integral: [Sistema de adaptação dos chefes](../03_SISTEMAS/SISTEMA_DE_ADAPTACAO_DOS_CHEFES.md). A mecânica está documentada, mas ainda depende de implementação e testes no Godot.
