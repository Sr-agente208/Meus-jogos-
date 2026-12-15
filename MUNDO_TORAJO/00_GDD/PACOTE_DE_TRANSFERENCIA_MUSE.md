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
3. **Não usar Godot.** A decisão anterior foi manter o projeto sem essa engine.
4. O protótipo existente usa HTML, CSS e JavaScript puros, sem engine ou bibliotecas externas. É uma referência funcional inicial, não o jogo completo.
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
- Protótipo web inicial em 05_PROTOTIPO_WEB/, com HTML/CSS/JavaScript.
- O protótipo inclui movimento por teclado, colisões, terminal com código 208, dois registros coletáveis, perseguição de entidade, medidor de integridade, porta final e tela de conclusão.
- Novos documentos de produção: plano de implementação, especificação de controles mobile e roteiro da cutscene de abertura. São planos, não recursos implementados.

### Limitações conhecidas do protótipo
- Formas geométricas provisórias em vez de arte final.
- Sem áudio, salvamento persistente, controles mobile ou suporte a controle físico.
- O progresso reinicia ao atualizar a página.
- É uma prova de conceito do primeiro capítulo, não os quatro capítulos completos.
- Testar no navegador real antes de declarar qualquer correção ou recurso como validado.

Abrir: [index.html](../05_PROTOTIPO_WEB/index.html) · [CSS](../05_PROTOTIPO_WEB/style.css) · [JavaScript](../05_PROTOTIPO_WEB/game.js) · [Instruções e planejamento](../05_PROTOTIPO_WEB/README.md)

## 6. Ordem recomendada para continuar
1. Ler este pacote, o GDD, a diretriz 2D e os quatro planos de capítulo.
2. Inspecionar o protótipo atual antes de modificar sua arquitetura.
3. Listar o que está implementado, parcialmente implementado e apenas planejado.
4. Corrigir bugs e estabilizar o ciclo principal do Capítulo 1.
5. Evoluir a apresentação com sprites, tilesets, animações e efeitos 2D consistentes.
6. Implementar áudio original, controles para teclado e telas menores, checkpoints e salvamento, com testes.
7. Expandir os capítulos mantendo continuidade de puzzles, entidades, pistas e evolução narrativa.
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
