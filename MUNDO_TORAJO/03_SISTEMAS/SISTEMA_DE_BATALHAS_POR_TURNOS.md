# Sistema de confrontos — Batalhas 2D por turnos

**Status:** regras gerais de design; protótipo inicial do chefe C-01 implementado em Godot 4.x, aguardando validação no editor/runtime.  
**Referência de sensação:** batalhas por turnos de RPGs portáteis clássicos, com enquadramento lateral, sprites 2D, comandos em menu e leitura clara de estados.  
**Identidade:** sistema original de ALGORTHOMUS.EXE. Não reproduzir interface, nomes, criaturas, animações, sons ou regras específicas de Pokémon.

## 1. Princípio central
Quando uma entidade for designada como chefe de combate, a exploração muda para uma arena 2D de confronto. O jogador e a entidade ficam em lados opostos da tela. A ação ocorre em turnos: o jogador escolhe um comando no menu, a ação é resolvida, a entidade responde e o ciclo continua.

Nem toda entidade é um chefe. Encontros de perseguição, observação e furtividade continuam existindo. O combate é reservado a momentos narrativos que realmente se beneficiem dele.

## 2. Apresentação visual
- Tela 2D com enquadramento lateral e composição simples.
- Sprite do jogador ou representação do seu avatar à esquerda; chefe à direita.
- Fundo ilustrado do local onde o encontro acontece.
- HUD com nome da entidade, Integridade/Estabilidade, fase atual e estado de condição.
- Menu inferior com quatro comandos principais, navegação por teclado e toque.
- Animações curtas de entrada, ação, impacto, mudança de fase e encerramento.
- Efeitos de glitch são pontuais e nunca escondem HP, texto ou comandos.
- A transição sai e retorna à exploração top-down sem qualquer cena 3D.

## 3. Menu de comandos
Os quatro espaços padrão são:

1. **ANALISAR** — revela padrão, fraqueza lógica ou pista sobre o próximo movimento. Não causa dano direto.
2. **AÇÃO** — executa uma ferramenta, dispositivo ou interação contextual obtida na exploração. O efeito depende do chefe.
3. **DEFENDER** — reduz o impacto da resposta inimiga e pode neutralizar uma condição.
4. **SINCRONIZAR** — comando especial que usa uma janela ou recurso obtido ao observar padrões e resolver pistas.

Os nomes e efeitos podem variar por encontro, mas cada comando deve ser explicado antes de ser necessário. Não criar um menu enorme nem depender de reflexos rápidos.

## 4. Loop de turno
1. Exibir a fase e uma pista visual do estado do chefe.
2. Jogador seleciona um comando.
3. Mostrar animação e resultado do comando.
4. Chefe executa resposta telegrafada.
5. Atualizar indicadores e verificar mudança de fase.
6. Repetir até atingir a condição de vitória ou derrota.

Ações são resolvidas por escolha, não por apertar botões freneticamente. A dificuldade vem de reconhecer padrões e escolher uma resposta coerente.

## 5. Regras de justiça
- Toda ação forte do chefe é anunciada por texto, animação, símbolo ou som legendado.
- O jogador recebe tempo ilimitado para escolher no modo padrão.
- Nenhum golpe pode retirar toda a Integridade de uma vez.
- Defender deve ser uma opção útil, não uma armadilha.
- Analisar fornece informação concreta e utilizável.
- A derrota reinicia no início do confronto ou no checkpoint próximo, sem apagar colecionáveis e progresso narrativo já conquistado.
- Opções de acessibilidade podem reduzir dano, simplificar padrões e permitir repetir instruções.
- Não exigir microfone, câmera, vibração ou periféricos.

## 6. Integridade e recursos
Usar **Integridade do Chefe** como indicador de progresso do encontro, não como representação gráfica de ferimentos. Para o jogador, manter Integridade Digital ou um medidor de estabilidade já estabelecido pelo jogo. Evitar gore ou representação corporal explícita.

O recurso de Sincronização é carregado por:
- analisar corretamente um padrão;
- defender no momento indicado;
- usar uma pista ou ferramenta encontrada na exploração.

Não recompensar repetição aleatória de comandos. Uma estratégia correta deve ser mais eficiente que escolher ações ao acaso.

## 7. Fases de chefe
Cada chefe deve ter 2 ou 3 fases no máximo:
- **Fase 1 — Leitura:** ensina o padrão principal.
- **Fase 2 — Variação:** combina padrões conhecidos ou muda a ordem.
- **Fase final — Ruptura:** apresenta uma última regra que o jogador já teve oportunidade de aprender.

A mudança de fase deve ter animação e texto curtos. Nunca introduzir uma regra obrigatória sem pista.

## 8. Derrota e vitória
**Vitória:** animação curta, entidade desativada/contida/transformada conforme a história, flag de progresso e retorno à exploração.

**Derrota:** mensagem clara, reinício no checkpoint do confronto e preservação de progresso não relacionado à batalha.

O jogador não deve matar necessariamente a entidade. O objetivo pode ser interromper transmissão, estabilizar uma memória, escapar do ciclo ou conter a anomalia.

## 9. Chefes e encontros por capítulo

### Capítulo 1 — O Primeiro Contato
**Chefe: Protocolo de Contenção C-01.** É o chefe ambiental tutorial na Sala de Contenção: ensina ANALISAR, AÇÃO, DEFENDER e SINCRONIZAR por meio de válvulas, circuitos e estabilização. O confronto só começa depois que o jogador teve oportunidade de aprender os comandos e observar as pistas.

**Vigia de Serviço:** não é chefe de combate. Continua como encontro de observação e perseguição curta durante a exploração top-down; nunca abre a arena de chefe.

### Capítulo 2 — Ecos de Verade
**Chefe proposto: Repetidor — Núcleo de Transmissão.**
- Arena: central de comunicações, com antenas e painéis ao fundo.
- Fase 1: imita sinais e alterna três padrões visuais.
- Fase 2: cria uma mensagem falsa; ANALISAR compara o padrão exibido com o registro legítimo encontrado na cidade.
- Fase final: o jogador usa AÇÃO para redirecionar o sinal e SINCRONIZAR para fixar a frequência correta.
- Vitória: interromper o ciclo de transmissão e abrir o acesso ao terminal subterrâneo.
- O Repetidor não precisa de corpo humanoide; o sprite pode ser um conjunto de alto-falantes, cabos e uma forma central abstrata.

### Capítulo 3 — O Despertar Azul
**Chefe proposto: Arquivista — Instância de Segurança.**
- Arena: anel de contenção com painéis de memória ao fundo.
- Fase 1: apresenta sequências de símbolos e tenta embaralhar a ordem.
- Fase 2: mistura registros verdadeiros e duplicados; ANALISAR identifica inconsistências.
- Fase final: AÇÃO ativa os painéis corretos e SINCRONIZAR restaura a sequência de memória.
- Vitória: desativar a rotina de bloqueio, não destruir o Arquivista. O caminho para a Câmara do Núcleo é liberado.
- A luta reforça a ideia de que memória e contexto são mais fortes que força bruta.

### Capítulo 4 — O Eco Azul
**Confronto final proposto: Reflexo — Protocolo Espelho.**
- Arena: sala do espelho, com duas metades simétricas e pequenas diferenças.
- Fase 1: o Reflexo repete comandos anteriores com atraso.
- Fase 2: começa a antecipar as escolhas; ANALISAR destaca diferenças entre cenário e reflexo.
- Fase final: o jogador escolhe comandos que quebram a simetria, usando as pistas dos três capítulos.
- Vitória: resolver o confronto e concluir a sequência narrativa. Não transformar o Reflexo em um inimigo convencional nem revelar ZERAL como chefe.
- O objetivo é interromper a sincronização e alcançar o final “O Eco Azul”.

## 10. Integração com a exploração
- A batalha começa apenas após um gatilho narrativo claro.
- Antes do confronto, oferecer um ponto de observação e um checkpoint.
- Ferramentas de AÇÃO devem ser obtidas ou explicadas no capítulo.
- Registros coletáveis podem facilitar ANALISAR, mas nunca ser obrigatórios para vencer.
- Após a vitória, atualizar flags do capítulo e abrir o caminho de volta à exploração.
- Se o jogador sair do jogo durante a batalha, o checkpoint deve permitir retomada sem estado corrompido.

## 11. Requisitos de interface e acessibilidade
- Fonte legível e caixas de texto com contraste.
- Navegação por teclado, toque e controle quando suportado.
- Foco visível no comando selecionado.
- Sem limite de tempo para escolher no padrão.
- Opção de reduzir tremor, flashes, distorção e volume.
- Indicadores por texto e símbolo, não apenas por cor.
- Mensagens importantes podem ser revistas no registro de batalha.

## 12. Diferença entre chefe e inimigo comum

O sistema por turnos é reservado aos quatro confrontos de chefe. Inimigos comuns usam confrontos de campo integrados à exploração top-down: perseguição, varredura, controle de território, imitação ou engano ambiental. Eles não abrem a arena lateral e não são versões menores dos chefes.

A lista oficial de territórios, padrões, avisos e contrajogos está em [Catálogo de inimigos e encontros](CATALOGO_DE_INIMIGOS_E_ENCONTROS.md).

### Implementação inicial — C-01 no Godot
A arena de teste já aplica uma sequência obrigatória de leitura e resposta, sem limite de tempo:
1. **Válvulas:** ANALISAR revela a válvula central II; AÇÃO só avança depois da análise.
2. **Sobrecarga:** ANALISAR identifica o circuito superior e avisa do pulso; DEFENDER absorve o pulso; AÇÃO isola o circuito. Agir sem defender causa perda moderada de Integridade Digital e permite tentar novamente.
3. **Estabilização:** ANALISAR confirma os três indicadores; SINCRONIZAR conclui o protocolo.

A arena usa teclado (1–4) e gamepad (A/X/B/Y). O comando não é aceito fora da sequência prevista. O protótipo ainda não implementa animações finais, resposta avançada do chefe, checkpoint de retorno ou integração completa das flags da exploração.

### Chefes por capítulo
- **Capítulo 1 — Protocolo de Contenção C-01:** chefe ambiental tutorial no Laboratório de Contenção; válvulas, circuitos e estabilização. O Vigia de Serviço continua como perseguidor, não chefe.
- **Capítulo 2 — Repetidor:** Central de Comunicações; autenticidade de sinal, frequência e roteamento.
- **Capítulo 3 — Arquivista:** Anel de Contenção; ordenação, consistência e restauração de memória.
- **Capítulo 4 — Reflexo:** Sala do Espelho; imitação, antecipação e quebra de simetria. ZERAL permanece fora da luta.

### Inimigos comuns por capítulo
- Capítulo 1: Vigia de Serviço e Faísca Errante.
- Capítulo 2: Eco Isca e Nó Parasita.
- Capítulo 3: Indexador e Duplicata de Memória.
- Capítulo 4: Eco Desalinhado e Fragmento de Superfície.

Cada inimigo comum precisa de território, sinal de preparação, padrão, contrajogo e condição de saída próprios. Não compartilhar o mesmo comportamento mudando apenas velocidade ou aparência.

## 13. Critérios de aceite
- [ ] A transição entre exploração e batalha funciona sem recarregar a página.
- [ ] Todos os comandos têm descrição contextual.
- [ ] O chefe telegrava ações e mudanças de fase.
- [ ] Analisar revela informação que ajuda a decidir.
- [ ] Defender tem utilidade consistente.
- [ ] Vitória e derrota atualizam corretamente flags e checkpoint.
- [ ] A batalha pode ser concluída por teclado e toque.
- [ ] Não há dependência de reflexos rápidos nem áudio obrigatório.
- [ ] O confronto permanece integralmente 2D.


## 14. Adaptação de comportamento dos chefes

Os quatro chefes principais observam padrões repetidos apenas durante a batalha atual e respondem com variações próprias. A adaptação precisa ser anunciada, ter contrajogo e nunca anular um comando. Não há perfil permanente do jogador nem leitura de dados fora do jogo.

A implementação deve seguir [Sistema de adaptação dos chefes](SISTEMA_DE_ADAPTACAO_DOS_CHEFES.md), incluindo diferenças entre C-01, Repetidor, Arquivista e Reflexo. Os perfis Sinal Estável, Sinal Oscilante e Sinal Crítico alteram apenas a rapidez/pressão da adaptação, sem remover pistas nem tempo de decisão.

