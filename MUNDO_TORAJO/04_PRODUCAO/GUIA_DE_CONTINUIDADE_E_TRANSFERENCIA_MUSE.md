# Guia de continuidade e transferência — Muse

**Projeto:** Mundo Torajo — ALGORTHOMUS.EXE  
**Finalidade:** ponto de entrada para continuar o desenvolvimento sem perder decisões já tomadas.  
**Status:** guia de organização; os documentos técnicos e narrativos vinculados continuam sendo as fontes detalhadas.

## 1. Identidade confirmada do projeto

- O primeiro jogo chama-se **ALGORTHOMUS.EXE**.
- A campanha tem **quatro capítulos**, nesta ordem:
  1. O Primeiro Contato
  2. Ecos de Verade
  3. O Despertar Azul
  4. O Eco Azul
- **O Código Fantasma** é o gancho pós-créditos e o título provisório da sequência, não um quinto capítulo do primeiro jogo.
- **ZERAL_//** aparece apenas como identificação enigmática no pós-créditos. Não é o chefe final nem o Reflexo.
- O jogo é inteiramente **2D**, desenvolvido em **Godot 4.x com GDScript**.
- A exploração principal usa visão top-down. As batalhas de chefes acontecem em arenas 2D laterais por turnos.
- Inimigos comuns são encontros de campo integrados à exploração; não devem ser convertidos automaticamente em chefes.

## 2. Ordem de leitura recomendada

Leia nesta ordem para entender o projeto rapidamente:

1. [GDD — Resumo geral](../00_GDD/RESUMO_GERAL.md) — visão, escopo e pilares.
2. [Bíblia narrativa completa](../02_LORE/BIBLIA_NARRATIVA_COMPLETA_MUSE.md) — história, revelações, personagens e continuidade.
3. [Roadmap de produção](ROADMAP.md) — tarefas, andamento e critérios de status.
4. [Mapa macro de Verade](../00_GDD/MAPA_MACRO_VERADE.md) — organização espacial.
5. Planos de produção dos capítulos:
   - [Capítulo 1 — O Primeiro Contato](../01_CAPITULOS/CAPITULO_01_O_PRIMEIRO_CONTATO/PLANO_DE_PRODUCAO.md)
   - [Capítulo 2 — Ecos de Verade](../01_CAPITULOS/CAPITULO_02_ECOS_DE_VERADE/PLANO_DE_PRODUCAO.md)
   - [Capítulo 3 — O Despertar Azul](../01_CAPITULOS/CAPITULO_03_O_DESPERTAR_AZUL/PLANO_DE_PRODUCAO.md)
   - [Capítulo 4 — O Eco Azul](../01_CAPITULOS/CAPITULO_04_O_ECO_AZUL/PLANO_DE_PRODUCAO.md)
6. [Catálogo de inimigos e encontros](../03_SISTEMAS/CATALOGO_DE_INIMIGOS_E_ENCONTROS.md) e [Sistema de batalhas por turnos](../03_SISTEMAS/SISTEMA_DE_BATALHAS_POR_TURNOS.md).
7. [Diretriz visual 2D](../00_GDD/DIRETRIZ_VISUAL_2D.md), [diretrizes obrigatórias de pixel art](DIRETRIZES_ARTE_PIXEL_ART.md) e [Diretriz técnica Godot](../00_GDD/DIRETRIZ_TECNICA_GODOT.md). A pixel art é o padrão de todos os assets, incluindo sprites, cenários, efeitos e interface.

O roteiro e os coletáveis do Capítulo 2 também estão detalhados em [Roteiro narrativo e coletáveis](../01_CAPITULOS/CAPITULO_02_ECOS_DE_VERADE/ROTEIRO_NARRATIVO_E_COLETAVEIS.md).

## 3. Regras para preservar o cânone

- Não acrescentar capítulos ao primeiro jogo: são quatro.
- Não misturar elementos de outras franquias ou jogos com a história de Mundo Torajo.
- Não transformar teorias de fãs em fatos oficiais.
- Não revelar completamente a origem, a intenção ou a identidade do Núcleo Azul no Capítulo 3.
- Não revelar quem é o observador no final do Capítulo 4.
- Não explicar ZERAL no primeiro jogo.
- Preservar as falas e revelações identificadas como exatas na Bíblia Narrativa.
- Melhorias de ritmo, encenação, animação, interface e implementação são bem-vindas desde que não alterem os acontecimentos centrais.
- Quando uma ideia nova mudar o cânone, registrá-la como proposta e aguardar validação antes de substituir uma decisão confirmada.

## 4. Prioridades de produção

Use o [Roadmap](ROADMAP.md) como fonte oficial do andamento. Na última consolidação registrada, há estrutura inicial de Godot e protótipos, mas a validação no editor e em execução real ainda está pendente.

Ordem prática recomendada:

1. Abrir o projeto Godot 4.x e resolver erros de importação, parser e configuração.
2. Testar em execução o movimento, colisões, interações, terminais, registros, saída e salvamento.
3. Consolidar os sistemas reutilizáveis: interação, inventário, diário, checkpoints, HUD, integridade/corrupção e diálogos.
4. Finalizar o ciclo de gameplay do Capítulo 1 antes de expandir os demais: mapa, puzzles, perseguidor, ameaça de área e chefe ambiental.
5. Validar o controlador compartilhado de batalhas por turnos e a diferença entre batalhas de chefe e encontros comuns.
6. Produzir os capítulos 2, 3 e 4 reutilizando sistemas estáveis, sem apagar suas identidades próprias.
7. Criar/exportar as artes finais dos quatro capítulos e validar acessibilidade, progressão, checkpoints e build.

Essa ordem é uma recomendação de execução baseada nas pendências do Roadmap; não significa que tarefas não verificadas já estejam concluídas.

## 5. Critério obrigatório para declarar progresso

Use os estados definidos no Roadmap:

- **Ideia:** conceito em discussão.
- **Planejado:** escopo descrito, sem implementação.
- **Em desenvolvimento:** implementação em andamento.
- **Implementado:** funcionalidade presente no projeto.
- **Testado:** funcionalidade verificada em execução/build.

Não marcar algo como implementado ou testado apenas porque existe um documento, mockup ou script inicial. Registrar bugs, limitações e testes pendentes com clareza.

## 6. Limites técnicos e de experiência

- Não exigir microfone, câmera ou periféricos especiais.
- Toda pista importante de áudio deve ter alternativa visual ou textual.
- Efeitos meta devem acontecer somente dentro da janela do jogo.
- Não alterar arquivos, configurações ou dados reais do dispositivo do jogador.
- Não afirmar que o jogo acessou o aparelho.
- Priorizar legibilidade, controles consistentes, checkpoints justos e opções de acessibilidade.

## 7. Como manter este pacote atualizado

Quando uma decisão for confirmada:

1. Atualizar primeiro o documento específico responsável pelo assunto.
2. Atualizar a Bíblia Narrativa ou o GDD se a mudança afetar o cânone ou o escopo global.
3. Atualizar o Roadmap quando o estado de produção mudar.
4. Manter este guia como índice e resumo, sem duplicar roteiros inteiros.
5. Registrar o que foi realmente implementado e testado, sem confundir planejamento com entrega.

**Objetivo final:** permitir que Muse continue o desenvolvimento do ALGORTHOMUS.EXE com autonomia de produção, mantendo a história, os quatro capítulos e as decisões centrais consistentes.


## 8. Pacotes narrativos prontos para integração

Além dos planos de produção, cada capítulo possui um roteiro de integração para Muse:

- [Capítulo 1 — roteiro narrativo e coletáveis](../01_CAPITULOS/CAPITULO_01_O_PRIMEIRO_CONTATO/ROTEIRO_NARRATIVO_E_COLETAVEIS.md): cenas C1, textos de sistema, quatro registros e flags.
- [Capítulo 2 — roteiro narrativo e coletáveis](../01_CAPITULOS/CAPITULO_02_ECOS_DE_VERADE/ROTEIRO_NARRATIVO_E_COLETAVEIS.md): cenas C2, mensagens da cidade, quatro registros e revelação da transferência.
- [Capítulo 3 — roteiro narrativo e coletáveis](../01_CAPITULOS/CAPITULO_03_O_DESPERTAR_AZUL/ROTEIRO_NARRATIVO_E_COLETAVEIS.md): cenas C3, quatro registros, sincronização, Arquivista e despertar.
- [Capítulo 4 — roteiro narrativo e coletáveis](../01_CAPITULOS/CAPITULO_04_O_ECO_AZUL/ROTEIRO_NARRATIVO_E_COLETAVEIS.md): cenas C4, quatro registros, três selos, Reflexo e pós-créditos.

Esses pacotes complementam os planos, não os substituem. Em caso de conflito, preservar a Bíblia Narrativa e registrar a divergência antes de alterar o cânone.

## 9. Escopo visual da primeira versão

A primeira versão é um jogo simples, integralmente 2D em pixel art. O remake é uma etapa futura e não faz parte do escopo atual.

- Usar sprites, tiles, cenários, objetos e interface em pixel art.
- Priorizar animações curtas e legíveis, colisões simples e efeitos econômicos.
- O Reflexo pode usar uma camada/sprite duplicado com atraso; não exigir shader complexo.
- Não produzir modelos 3D, arte vetorial suavizada ou efeitos avançados como requisito.
- Manter a organização dos assets para permitir substituição visual futura sem reescrever os sistemas.



## 10. Manual de gameplay — produção capítulo por capítulo

O manual de gameplay do Capítulo 1 está disponível em:
[Mundo Torajo — Capítulo 1: Manual de gameplay para Muse](../01_CAPITULOS/CAPITULO_01_O_PRIMEIRO_CONTATO/MANUAL_DE_GAMEPLAY_PARA_MUSE.md).

Ele detalha cenas, controles de teclado e controle, progressão por área, comportamento do Vigia e da Faísca, chefe C-01, HUD, diário, persistência, checkpoints, assets mínimos e critérios de aceite.

A produção dos manuais seguirá um capítulo por vez. O escopo atual é a versão simples 2D em pixel art; o remake é futuro e não deve ampliar os requisitos desta entrega.


## 11. Manual de gameplay — Capítulo 2

[Mundo Torajo — Capítulo 2: Manual de gameplay para Muse](../01_CAPITULOS/CAPITULO_02_ECOS_DE_VERADE/MANUAL_DE_GAMEPLAY_PARA_MUSE.md).

O documento detalha a cidade como hub, rotas flexíveis, três fragmentos de frequência, puzzles, Eco Isca, Nó Parasita, chefe Repetidor, mapa, diário, flags, checkpoints e assets mínimos em pixel art 2D. Complementa o plano e o roteiro narrativo do capítulo.


## 12. Manual de gameplay — Capítulo 3

[Mundo Torajo — Capítulo 3: Manual de gameplay para Muse](../01_CAPITULOS/CAPITULO_03_O_DESPERTAR_AZUL/MANUAL_DE_GAMEPLAY_PARA_MUSE.md).

O manual detalha cenas, linha do tempo, galeria, sincronização, setor de memória, Indexador, Duplicata de Memória, chefe Arquivista, flags, checkpoints e assets mínimos. Preserva a ambiguidade do Núcleo Azul e o escopo simples 2D em pixel art.


## 13. Manual de gameplay — Capítulo 4

[Mundo Torajo — Capítulo 4: Manual de gameplay para Muse](../01_CAPITULOS/CAPITULO_04_O_ECO_AZUL/MANUAL_DE_GAMEPLAY_PARA_MUSE.md).

O manual detalha a Matriz Central, três áreas Eco em ordem livre, os selos de Energia/Sinal/Sincronização, a Câmara de Convergência, os inimigos comuns, a Sala do Espelho, o chefe final, encerramento, créditos, pós-créditos, flags, checkpoints e assets mínimos. Preserva ZERAL_// exclusivamente como gancho pós-créditos e mantém o escopo simples 2D em pixel art.


## 14. Validação integrada dos quatro capítulos

Antes de considerar a campanha pronta, usar o [Checklist de QA de integração geral](QA_CHECKLIST_INTEGRACAO_GERAL.md). Ele cobre continuidade entre capítulos, flags e salvamento, sistemas compartilhados, teclado/controle/toque, acessibilidade, estabilidade e consistência visual.

A regra de pixel art 2D vale para todos os capítulos e todos os tipos de asset. Os checklists individuais dos capítulos 1 a 4 também devem verificar essa regra. A existência dos roteiros de QA não significa que os testes tenham sido executados; Muse deve registrar build, plataforma, evidências e bugs reais.


## 15. Seleção de capítulo e perfil de sinal

A próxima funcionalidade de menu especificada é a seleção do capítulo antes do perfil de desafio. Os perfis são **Sinal Estável**, **Sinal Oscilante** e **Sinal Crítico**; não usar Fácil/Normal/Difícil como nomes principais. O capítulo 1 começa desbloqueado e os seguintes liberam ao concluir o anterior. **Continuar** retoma o save atual, enquanto replay usa progresso separado para proteger a campanha principal.

Muse deve implementar e validar conforme [especificação completa](../06_JOGO_GODOT/SELECAO_DE_CAPITULO_E_PERFIL_DE_SINAL.md), [controles e acessibilidade](../06_JOGO_GODOT/CONTROLES_E_ACESSIBILIDADE.md) e [QA de integração geral](QA_CHECKLIST_INTEGRACAO_GERAL.md). Esta é uma especificação documental; a funcionalidade ainda não está marcada como implementada.


## 16. Escopo oficial da versão base e integração

A decisão atual é concluir primeiro a versão original simples, integralmente 2D em pixel art. O remake fica para uma etapa futura, separada. Não ampliar a entrega atual com recursos visuais avançados.

Usar [Escopo da versão base e integração dos sistemas](ESCOPO_VERSAO_BASE_E_INTEGRACAO_DE_SISTEMAS.md) como referência para:
- limites do que entra na versão base;
- preparação modular sem sobreengenharia;
- ordem de integração entre exploração, interação, inventário, diário, flags, salvamento, checkpoints e batalhas;
- contratos mínimos entre sistemas e critérios de aceite.

A prioridade é integrar sistemas pequenos e confiáveis, validar cada etapa no Godot e só então conectá-los aos capítulos. Teclado e gamepad fazem parte da experiência-base. A especificação não significa que a implementação ou os testes já foram concluídos.
