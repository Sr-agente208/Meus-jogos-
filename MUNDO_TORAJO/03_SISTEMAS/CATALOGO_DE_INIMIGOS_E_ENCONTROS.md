# Catálogo de inimigos e encontros — ALGORTHOMUS.EXE

**Status:** design aprovado para orientar a implementação; os encontros ainda não estão implementados/testados no Godot.
**Regra visual:** 100% 2D. Cada capítulo tem identidade própria, chefe exclusivo e inimigos comuns com padrões distintos.

## 1. Filosofia de combate

### Confronto de campo — inimigos comuns
Acontece diretamente nas áreas top-down. Não abre a arena de chefe. Cada inimigo tem território, padrão de movimento, sinal de preparação, contrajogo ambiental e condição clara para escapar ou neutralizar o encontro. Não há perseguição infinita nem dano inevitável.

### Batalha de chefe — encontros especiais
Muda para arena lateral 2D por turnos, com ANALISAR, AÇÃO, DEFENDER e SINCRONIZAR. Cada chefe altera a regra central da batalha. Os confrontos têm 2–3 fases, ataques telegrafados, tempo ilimitado para escolher e checkpoint próximo.

### Regras para evitar repetição
- Inimigos comuns não usam a mesma arena/menu dos chefes.
- Chefes não são inimigos comuns com mais Integridade.
- Fugir, enganar, conter ou estabilizar também podem ser vitórias.
- O jogador aprende cada regra antes de ela ser exigida em situação difícil.
- Registros opcionais facilitam a leitura, mas não são obrigatórios.

## 2. Capítulo 1 — O Primeiro Contato

**Identidade:** energia, espaço apertado e sistemas de segurança industrial.

### Inimigo comum — Vigia de Serviço
- **Local:** Corredor de Serviço e passagens entre Laboratório de Contenção e Elevador.
- **Estilo:** perseguidor de pressão; não é chefe e não entra em batalha por turnos.
- **Comportamento:** patrulha curta, percebe movimento em linha de visão, investiga ruídos e procura o jogador por alguns segundos após perdê-lo.
- **Ameaça:** aproxima-se e reduz Integridade Digital se alcançar o jogador; nunca causa derrota instantânea.
- **Contrajogo:** quebrar linha de visão, fechar porta corta-fogo, usar armário técnico como cobertura e esperar a busca terminar.
- **Sinal:** passos metálicos e luz de inspeção antes de entrar na área.
- **Regra:** não ataca durante leitura de documentos, menus ou cutscenes.

### Inimigo comum — Faísca Errante
- **Local:** Sala de Energia e canaletas eletrificadas do Laboratório.
- **Estilo:** ameaça de área, não perseguidor.
- **Comportamento:** percorre cabos em pulsos previsíveis; indicadores do chão piscam antes de ativar um trecho.
- **Ameaça:** atravessar a área energizada reduz Integridade.
- **Contrajogo:** observar o ciclo, desligar disjuntor auxiliar ou atravessar pelo trecho isolado.
- **Variação:** após restaurar energia, um trajeto adicional fica ativo; pode ser desligado no painel lateral.

### Chefe — Protocolo de Contenção C-01
- **Local:** Laboratório de Contenção, arena ao redor do painel principal e das três válvulas.
- **Natureza:** chefe ambiental/sistema automatizado; não é um novo monstro e não substitui o Vigia.
- **Objetivo:** interromper a rotina de bloqueio e estabilizar a contenção.
- **Fase 1 — Bloqueio:** o painel ativa uma válvula. ANALISAR revela a ordem pelo indicador de pressão; AÇÃO seleciona a válvula segura.
- **Fase 2 — Sobrecarga:** alterna dois circuitos e anuncia qual ficará instável. DEFENDER protege contra o pulso enquanto o jogador identifica o circuito correto.
- **Fase final — Estabilização:** SINCRONIZAR confirma a sequência das válvulas e interrompe o protocolo.
- **Assinatura:** chefe tutorial, curto e simples; ensina leitura de pistas, defesa e ferramenta contextual.
- **Vitória:** contenção estabilizada e corredor de serviço liberado. O Vigia continua sendo ameaça de exploração.

## 3. Capítulo 2 — Ecos de Verade

**Identidade:** informação falsa, direção do som e controle de rotas urbanas.

### Inimigo comum — Eco Isca
- **Local:** Mercado Coberto e becos ligados à Praça Central.
- **Estilo:** desorientador que imita avisos, passos e chamadas de equipamentos.
- **Comportamento:** emite um sinal falso e muda de entrada, tentando conduzir o jogador a um beco sem saída.
- **Ameaça:** seguir sinais sem conferir pode levar o jogador à zona de pressão de outro perigo.
- **Contrajogo:** comparar ícone/ritmo visual do sinal com a placa de referência da praça; seguir apenas sinais confirmados.
- **Sinal:** cada emissão falsa tem inconsistência visual e pista sonora legendada.
- **Vitória de campo:** identificar a origem real e ativar o alto-falante correto, fazendo o Eco Isca recuar.

### Inimigo comum — Nó Parasita
- **Local:** Passagem Pluvial e sala secundária de roteadores.
- **Estilo:** controlador de território.
- **Comportamento:** cria pulsos de interferência em faixas do chão e alterna as faixas em padrão legível.
- **Ameaça:** limita a travessia e embaralha temporariamente o mapa local.
- **Contrajogo:** redirecionar o pulso por caixas de distribuição e atravessar a faixa inativa.
- **Sinal:** linhas no piso mostram a próxima faixa afetada.
- **Vitória de campo:** desconectar o nó por terminal lateral e recuperar a rota segura.

### Chefe — Repetidor: Núcleo de Transmissão
- **Local:** Central de Comunicações, arena lateral com antenas, alto-falantes e painéis de roteamento.
- **Identidade:** falsificação e troca de frequência.
- **Fase 1 — Eco:** apresenta três sinais; ANALISAR identifica o padrão legítimo.
- **Fase 2 — Falsificação:** mistura mensagem real e cópia atrasada. AÇÃO encaminha o sinal verificado; DEFENDER reduz pulso anunciado.
- **Fase final — Redirecionamento:** escolher a rota entre antenas e usar SINCRONIZAR para fixar a frequência.
- **Assinatura:** frequência, direção e autenticidade; não usar sequência de símbolos como mecânica principal.
- **Vitória:** interromper a transmissão e abrir o terminal subterrâneo.

## 4. Capítulo 3 — O Despertar Azul

**Identidade:** memória, ordem, duplicação e leitura de padrões.

### Inimigo comum — Indexador
- **Local:** Arquivo de Pesquisa e corredores do Setor de Memória.
- **Estilo:** sentinela de varredura.
- **Comportamento:** faz varreduras em cone, marca a última posição observada e caminha até lá; não persegue indefinidamente.
- **Ameaça:** fecha temporariamente uma porta de arquivo e força uma rota alternativa.
- **Contrajogo:** esconder-se atrás de estantes/painéis, mover-se entre varreduras e desligar o projetor de índice.
- **Sinal:** faixa de varredura aparece no chão antes da leitura.
- **Vitória de campo:** interromper o projetor; o Indexador volta ao modo inativo.

### Inimigo comum — Duplicata de Memória
- **Local:** Galeria de Observação e salas laterais do Setor de Memória.
- **Estilo:** imitador de movimento.
- **Comportamento:** registra uma rota curta do jogador e a repete com atraso, ocupando os mesmos corredores.
- **Ameaça:** tenta encurralar em espaços estreitos, mas nunca bloqueia todas as saídas.
- **Contrajogo:** mudar a rota, usar sala de desvio e ativar marcador de memória para atrair a cópia a um caminho secundário.
- **Sinal:** contorno azul no piso indica a rota que será repetida.
- **Vitória de campo:** fazer a cópia completar a rota vazia e entrar em espera.

### Chefe — Arquivista: Instância de Segurança
- **Local:** Anel de Contenção, arena lateral cercada por painéis de memória.
- **Identidade:** ordenação e consistência; testa interpretação, não velocidade.
- **Fase 1 — Indexação:** ANALISAR revela regra de ordenação; AÇÃO marca o próximo registro correto.
- **Fase 2 — Duplicação:** mistura registros legítimos e cópias com diferenças sutis; comparar origem, carimbo e continuidade.
- **Fase final — Restauração:** DEFENDER preserva a ordem validada e SINCRONIZAR restaura a memória.
- **Assinatura:** quebra-cabeça de memória e consistência; não repetir a mecânica de frequência do Repetidor.
- **Vitória:** desativar a rotina de bloqueio e liberar a Câmara do Núcleo.

## 5. Capítulo 4 — O Eco Azul

**Identidade:** atraso, antecipação, escolha e quebra de simetria.

### Inimigo comum — Eco Desalinhado
- **Local:** Eco do Laboratório e Eco da Praça.
- **Estilo:** imitador temporal.
- **Comportamento:** repete a última direção ou interação do jogador com atraso curto e previsível.
- **Ameaça:** tenta fechar passagem ou ocupar o ponto em que o jogador pretende interagir.
- **Contrajogo:** variar sequência, esperar o eco executar a ação antiga e usar rota alternativa.
- **Sinal:** silhueta translúcida mostra a ação que será repetida.
- **Vitória de campo:** induzir o eco a repetir movimento inútil e atravessar enquanto está fora de posição.

### Inimigo comum — Fragmento de Superfície
- **Local:** Eco da Galeria e corredores espelhados da Matriz Central.
- **Estilo:** controlador de rota e reflexos.
- **Comportamento:** desloca-se entre superfícies refletoras e cria cópia visual de porta/passagem.
- **Ameaça:** conduz a rotas falsas e pressiona o jogador a confirmar o cenário.
- **Contrajogo:** comparar reflexo com cenário real e girar painéis para expor a superfície verdadeira.
- **Sinal:** o reflexo apresenta diferença persistente de iluminação ou posição.
- **Vitória de campo:** alinhar dois espelhos e revelar a rota verdadeira; o Fragmento recua.

### Chefe final — Reflexo: Protocolo Espelho
- **Local:** Sala do Espelho, arena lateral simétrica que se altera conforme as escolhas.
- **Identidade:** confronto narrativo; não é criatura convencional e não deve ser identificado como ZERAL.
- **Fase 1 — Imitação:** repete o comando anterior com atraso; ANALISAR mostra a diferença entre ação real e cópia.
- **Fase 2 — Antecipação:** reage a escolhas repetidas; variar comandos e usar pistas de energia, sinal e memória.
- **Fase final — Ruptura:** combinar os três selos recuperados; SINCRONIZAR interrompe o Protocolo Espelho sem destruir o Núcleo Azul.
- **Assinatura:** o padrão de escolha do jogador é a mecânica; barras de dano não são o foco narrativo.
- **Vitória:** interromper a sincronização e iniciar “O Eco Azul”. ZERAL permanece apenas no pós-créditos.

## 6. Justiça e acessibilidade
- Todo ataque, varredura, pulso ou mudança de rota tem aviso visual; pistas sonoras importantes têm legenda/indicador equivalente.
- Não exigir audição perfeita, fones, vibração, câmera, microfone ou reflexos rápidos.
- Não atacar durante leitura, pausa, inventário ou cutscene.
- Não criar corredores sem saída durante perseguições.
- Dano reduz Integridade gradualmente; nunca elimina o jogador instantaneamente.
- Registros opcionais facilitam a leitura, mas a pista essencial também existe no ambiente.
- Opções: reduzir velocidade, reduzir penalidade de Integridade, simplificar padrões e desligar tremor/flicker.
- Derrota em chefe retorna ao checkpoint e preserva registros/selos.
- Cada inimigo tem preparação, silhueta e efeito próprios.

## 7. Diretrizes de implementação Godot
- Chefes: uma cena de arena por capítulo, controlador compartilhado de turnos e dados específicos por chefe.
- Inimigos comuns: cenas CharacterBody2D ou Area2D com máquina de estados própria e limites de território.
- Pistas: Area2D, AnimationPlayer e sinais; nunca depender apenas de áudio.
- Separar atributos, padrão, território, aviso e contrajogo em dados por inimigo.
- Não criar um único script gigante. Reutilizar componentes de percepção, aviso, dano de Integridade e retorno ao estado seguro.
- IDs: C1_VIGIA_SERVICO, C1_FAISCA_ERRANTE, C1_PROTOCOLO_C01; C2_ECO_ISCA, C2_NO_PARASITA, C2_REPETIDOR; C3_INDEXADOR, C3_DUPLICATA_MEMORIA, C3_ARQUIVISTA; C4_ECO_DESALINHADO, C4_FRAGMENTO_SUPERFICIE, C4_REFLEXO.

## 8. Critérios de aceite
- [ ] Cada capítulo tem chefe com arena e mecânica exclusivas.
- [ ] Cada capítulo tem ao menos dois inimigos comuns com comportamentos diferentes.
- [ ] Cada inimigo tem território, aviso e contrajogo.
- [ ] Inimigos comuns funcionam no mapa top-down sem abrir arena de chefe.
- [ ] Chefes usam batalhas laterais por turnos e não reciclam a mesma sequência.
- [ ] Padrões podem ser aprendidos sem tentativa cega.
- [ ] Pistas continuam legíveis com áudio desligado e efeitos reduzidos.
- [ ] Nenhum encontro causa softlock ou apaga progresso.
- [ ] Tudo permanece 2D e só é marcado como concluído após teste no Godot.


## 9. Adaptação dos quatro chefes

A adaptação é uma característica exclusiva dos chefes principais, não dos inimigos comuns. C-01 recalcula contenção; Repetidor cria ecos de hábitos; Arquivista classifica e reorganiza padrões já ensinados; Reflexo imita de forma distorcida o estilo recente do jogador. Cada resposta precisa de aviso e contrajogo. Consulte [Sistema de adaptação dos chefes](SISTEMA_DE_ADAPTACAO_DOS_CHEFES.md). Não adicionar fases novas nem alterar o cânone.
