# Sistema de adaptação dos chefes — ALGORTHOMUS.EXE

**Status:** design aprovado para implementação; ainda não implementado nem testado no Godot.  
**Escopo:** somente os quatro chefes principais da campanha.  
**Formato:** batalhas laterais 2D por turnos, em pixel art.  
**Princípio:** o chefe observa padrões repetidos durante o confronto atual e adapta sua próxima estratégia de forma limitada, legível e justa.

## 1. Fantasia central

Os chefes não são máquinas com sequências totalmente fixas. Eles observam as decisões do jogador e tentam responder a hábitos que se repetem. O jogador deve perceber essa mudança, entender a pista e poder variar sua estratégia.

A adaptação deve produzir a sensação de que o chefe está aprendendo, não a sensação de que o jogo está lendo a mente do jogador ou trapaceando.

## 2. O que o chefe observa

O sistema só considera escolhas feitas na batalha atual:

- Comando mais usado: ANALISAR, AÇÃO, DEFENDER ou SINCRONIZAR.
- Repetição do mesmo comando em turnos consecutivos ou em sequência curta.
- Resposta do jogador a um padrão de ataque já apresentado.
- Uso recorrente de uma mesma abordagem quando há alternativas viáveis.

Não observar dados fora do jogo. Não acessar microfone, câmera, arquivos, histórico de outros jogos, conta, dispositivo ou comportamento em outras sessões. Não criar perfil pessoal do jogador. A memória adaptativa existe apenas na instância da batalha.

## 3. Modelo simples e implementável

Manter contadores pequenos por batalha, sem machine learning ou sistemas complexos:

- command_counts: quantidade de vezes que cada comando foi escolhido.
- last_commands: últimas 3 escolhas relevantes.
- adaptation_level: estágio atual da resposta do chefe.
- last_adaptation: última resposta usada, para impedir repetição injusta.
- telegraph_state: aviso visual/textual da próxima ação adaptada.

Regras sugeridas:
1. O chefe só considera um padrão relevante depois de pelo menos 3 turnos de observação.
2. Um padrão pode ser reconhecido quando o mesmo comando aparece 2 ou 3 vezes em uma janela curta, ou domina claramente as escolhas.
3. Ao reconhecer um padrão, o chefe escolhe uma resposta temática de sua própria identidade.
4. O chefe anuncia a mudança antes de executá-la, com texto, pose ou efeito pixel art.
5. Depois de adaptar, não pode escolher a mesma resposta em turnos consecutivos.
6. A adaptação é uma pressão moderada ou uma mudança de padrão, nunca uma anulação completa do comando do jogador.
7. O jogador sempre conserva pelo menos uma resposta viável e legível.
8. O chefe também pode ser enganado quando o jogador varia suas decisões.

A implementação deve usar tabelas de resposta e estados simples, adequados a GDScript. Não é necessário criar IA generativa ou aprendizado de máquina.

## 4. Exemplos de leitura e contrajogo

| Hábito observado | Resposta permitida | Contrajogo do jogador |
|---|---|---|
| DEFENDER repetidamente | Preparar ataque de pressão com aviso claro | Alternar defesa com análise ou ação no momento adequado |
| AÇÃO repetidamente | Adotar postura de contenção ou proteção temporária | Analisar a postura e escolher outro momento para agir |
| ANALISAR repetidamente | Acelerar a mudança de padrão, sem ocultar informações essenciais | Usar a informação obtida e agir |
| SINCRONIZAR repetidamente | Introduzir interferência ou uma janela de sincronização diferente | Observar a pista e ajustar o momento/ordem |
| Repetir sempre a mesma sequência | Apresentar uma variação de fase ou sequência | Quebrar o padrão e testar outra abordagem |

Essas respostas são exemplos de design. Muse deve ajustá-las ao kit de cada chefe, sem tornar nenhum comando inútil.

## 5. Identidade adaptativa de cada chefe

### Capítulo 1 — Protocolo de Contenção C-01

**Natureza:** sistema ambiental automatizado, não criatura.

- Observa comandos repetidos e altera a configuração de contenção da arena.
- Se o jogador insiste em AÇÃO, ativa uma postura de bloqueio claramente anunciada.
- Se o jogador se apoia demais em DEFENDER, prepara uma onda de pressão ambiental com aviso prévio.
- Se o jogador analisa e varia, abre breves janelas de estabilização do sistema.
- A adaptação deve parecer um protocolo de segurança recalculando riscos, não uma personalidade humana.

### Capítulo 2 — Repetidor: Núcleo de Transmissão

- Observa padrões e tenta reproduzir ou atrasar a resposta do jogador.
- Pode criar um eco de um comando recorrente, anunciado antes de produzir efeito.
- A repetição do jogador alimenta a falsificação do sinal; variar comandos reduz a previsibilidade.
- A adaptação reforça as fases Eco, Falsificação e Redirecionamento.
- O eco não pode copiar o comando e punir o jogador sem aviso ou contrajogo.

### Capítulo 3 — Arquivista: Instância de Segurança

- Registra a frequência das escolhas e tenta classificá-las.
- Pode reorganizar a ordem de uma sequência de ataques já ensinada, sempre com pista observável.
- Se o jogador repete a mesma abordagem, o Arquivista prepara uma resposta de indexação correspondente.
- Variar ações e usar ANALISAR revela a nova regra.
- A adaptação reforça Indexação, Duplicação e Restauração, sem inventar uma quarta fase.

### Capítulo 4 — Reflexo: Protocolo Espelho

- É o chefe que mais claramente demonstra adaptação.
- Observa os comandos mais frequentes e cria uma imitação distorcida do estilo recente do jogador.
- A imitação é anunciada e pode ser quebrada por uma decisão diferente, leitura correta ou uso oportuno de SINCRONIZAR.
- Na fase Antecipação, prevê hábitos, não escolhas futuras com certeza absoluta.
- Na Ruptura da Simetria, o jogador vence ao variar e compreender a regra do espelho.
- A adaptação deve reforçar o tema de reflexo e observação sem afirmar que o jogo acessa dados reais do jogador fora da batalha.

## 6. Relação com os perfis de sinal

Os perfis Sinal Estável, Sinal Oscilante e Sinal Crítico alteram a rapidez e a pressão da adaptação, não a inteligência de forma injusta.

- **Sinal Estável:** o chefe precisa observar por mais tempo; avisos são mais explícitos; respostas adaptativas têm menor pressão e mais janelas de recuperação.
- **Sinal Oscilante:** comportamento de referência, com adaptação gradual e avisos padrão.
- **Sinal Crítico:** o chefe reconhece padrões com um pouco mais de rapidez e pode variar respostas com maior frequência, mas sempre respeita os avisos, o contrajogo e o tempo de decisão.

Não fixar multiplicadores ou valores finais sem playtest. O ajuste precisa ser medido no Godot.

## 7. Justiça, acessibilidade e anti-frustração

- A adaptação nunca cancela uma ação já confirmada pelo jogador.
- Não criar contra-ataque inevitável nem dano inevitável por usar um comando favorito.
- Não tornar um comando inútil; todos os quatro continuam relevantes.
- Nunca esconder a pista que permite compreender a adaptação.
- Não usar limite de tempo para forçar a decisão.
- Não depender exclusivamente de áudio, cor, vibração ou reflexos.
- Toda mudança adaptativa tem aviso visual/textual antes do efeito.
- Após uma adaptação, oferecer oportunidade real de resposta.
- Não aumentar vida/dano do chefe infinitamente.
- Não adaptar a cada turno; evitar comportamento errático.
- Derrota e reinício devem permitir reaprender o padrão; não guardar punições ocultas entre tentativas.
- A adaptação não deve bloquear progressão nem criar softlock.

## 8. Interface e apresentação pixel art

- Pequena mudança de pose, animação ou indicador de estado no sprite do chefe.
- Mensagem curta, por exemplo: PADRÃO DETECTADO, RESPOSTA RECALCULADA ou frase própria do chefe.
- Mostrar a pista antes do ataque ou alteração.
- Evitar excesso de partículas e glitch sobre comandos ou texto.
- Todos os sprites, efeitos, indicadores e textos devem manter a direção pixel art 2D.

## 9. Dados e persistência

- Contadores e memória adaptativa são temporários e pertencem à instância atual da batalha.
- Limpar contadores ao iniciar um novo confronto ou reiniciar a tentativa.
- Não salvar hábitos do jogador em perfil permanente.
- O save pode registrar apenas o resultado normal da batalha e a progressão já prevista.
- Não alterar o save principal nem a seleção de capítulo/perfil por causa da adaptação.

## 10. Critérios de aceite

- [ ] Cada um dos quatro chefes reconhece pelo menos um padrão repetido do jogador.
- [ ] Cada chefe responde de acordo com sua identidade, sem copiar a mesma lógica visual/mecânica.
- [ ] O reconhecimento só ocorre após observação suficiente; não reage a uma escolha isolada.
- [ ] A resposta adaptativa é anunciada antes de acontecer.
- [ ] O jogador consegue contrariar a adaptação variando decisões ou usando ANALISAR.
- [ ] Nenhum comando fica inútil.
- [ ] Os três perfis de sinal alteram a pressão de forma coerente e testada.
- [ ] A adaptação é reiniciada em nova tentativa e não cria memória pessoal permanente.
- [ ] Teclado e controle funcionam normalmente durante as mudanças.
- [ ] Pistas permanecem acessíveis sem áudio e sem depender apenas de cor.
- [ ] Não há softlocks, dano inevitável ou loops de adaptação.
- [ ] Todos os efeitos e indicadores são pixel art 2D.
- [ ] Testes reais são registrados com versão Godot, build, plataforma e evidências.

**Regra de status:** esta especificação descreve o comportamento desejado. Não declarar o sistema implementado ou aprovado até integração e testes reais no Godot.
