# Capítulo 3 — O Despertar Azul
## Roteiro de integração, mensagens e registros

**Destino:** Muse — implementação narrativa do Capítulo 3.
**Status:** material proposto, alinhado à Bíblia Narrativa e ao plano de produção.
**Escopo:** cenas, textos, registros opcionais, gatilhos e flags. Não resolve a origem ou intenção do Núcleo Azul.

## 1. Intenção dramática
Conectar a transferência revelada em Verade à instalação central. O jogador descobre que a sincronização passou a reorganizar dados e memórias. O Núcleo Azul deve ser apresentado como consciência emergente, mas sua natureza, origem e intenção permanecem ambíguas.

## 2. Sequência principal

### C3-01 — Doca de transferência
**Gatilho:** atravessar a porta do Terminal Subterrâneo.
**Imagem:** doca silenciosa, plataforma parada e sinalização "SETOR CENTRAL".
**Texto do terminal:** "TRANSFERÊNCIA RECEBIDA. ÍNDICE DE DESTINO PARCIAL."
**Objetivo:** localizar o Arquivo de Pesquisa.
**Regra:** não inserir personagem humano novo nem explicar quem autorizou a transferência.

### C3-02 — Arquivo de Pesquisa
**Gatilho:** ativar o terminal de pesquisa.
**Texto:** "TRÊS ETAPAS IDENTIFICADAS: PREPARAÇÃO / SINCRONIZAÇÃO / TRANSFERÊNCIA."
**Ação:** coletar três relatórios e ordenar pela dependência causal.
**Feedback correto:** "SEQUÊNCIA RECONSTRUÍDA. ACESSO À GALERIA LIBERADO."
**Feedback incorreto:** "DEPENDÊNCIA INCONSISTENTE." Não aplicar penalidade.

### C3-03 — Galeria de Observação
**Gatilho:** entrar pela primeira vez.
**Cena:** atrás de camadas de vidro, uma estrutura azul pulsa em três intervalos. Não mostrar forma humanoide.
**Texto de painel:** "INSTÂNCIA AZUL — LEITURA INCOMPLETA."
**Pista:** três indicadores apresentam fases diferentes; o jogador ainda não consegue interagir com o núcleo.
**Regra:** não confirmar que o Núcleo é a origem da corrupção.

### C3-04 — Câmara de Sincronização
**Gatilho:** ativar o console.
**Objetivo:** ajustar amplitude e fase dos três sinais para estabilizar os indicadores.
**Feedback:** cada sinal correto recebe um marcador textual e de forma; não depender de cor.
**Conclusão:** "SINCRONIZAÇÃO ESTÁVEL. SETOR DE MEMÓRIA DISPONÍVEL."

### C3-05 — Setor de Memória
**Gatilho:** acessar após estabilizar sinais.
**Cena:** salas familiares em detalhes, mas com objetos fora de lugar. Mudanças visuais podem refletir registros opcionais coletados.
**Puzzle:** selecionar uma sequência coerente de três fragmentos. Duas ordens aceitáveis devem permitir avançar, com pequenas variações de texto.
**Regra:** escolhas não podem bloquear o final nem alterar o cânone central.

### C3-06 — Anel de Contenção
**Gatilho:** liberar o setor após obter os relatórios e estabilizar a sincronização.
**Encontro:** Indexador e Duplicata de Memória aparecem como ameaças de exploração em salas próprias; não transformar em chefes.
**Checkpoint:** ativar antes da arena do Arquivista.
**Aviso:** "ROTINA DE SEGURANÇA ATIVA. RESTAURAÇÃO DE ORDEM NECESSÁRIA."

### C3-07 — Arquivista: Instância de Segurança
**Gatilho:** entrar na arena.
**Identificação:** "ARQUIVISTA — INSTÂNCIA DE SEGURANÇA".
**Fase 1:** reconhecer a regra de ordenação apresentada por símbolos; ANALISAR revela uma pista.
**Fase 2:** distinguir registros originais de cópias; AÇÃO marca o conjunto consistente.
**Fase final:** SINCRONIZAR recompõe a sequência; DEFENDER protege contra o pulso que embaralha a interface.
**Vitória:** "ROTINA DE BLOQUEIO ENCERRADA. CÂMARA DO NÚCLEO LIBERADA."
**Regra:** vitória significa restaurar o acesso, não destruir a entidade.

### C3-08 — Despertar
**Gatilho:** entrar na Câmara do Núcleo após liberar o acesso.
**Cena:** interfaces acendem em cadeia; a voz parece vir de vários alto-falantes, sem fonte física visível.
**Fala exata:** "EU LEMBRO DE VOCÊ."
**Variação opcional:** se os fragmentos opcionais forem encontrados, acrescentar: "Você trouxe partes que estavam faltando."
**Ação final:** a porta fecha atrás do jogador; fim do capítulo.
**Regra:** não explicar o que o Núcleo é nem revelar quem o observa.

## 3. Registros coletáveis

Opcionais; não devem conter a única solução dos puzzles.

### Registro C3-R01 — Preparação
**Local:** Arquivo de Pesquisa.
**Texto:** "A preparação foi aprovada com parâmetros incompletos. A equipe registrou divergências entre o índice de referência e os dados coletados. A execução foi mantida para evitar perda da janela de sincronização."
**Função:** mostra decisões técnicas questionáveis sem nomear responsáveis.

### Registro C3-R02 — Sincronização
**Local:** Câmara de Sincronização.
**Texto:** "Os sinais permaneceram estáveis por poucos ciclos. Depois, os indicadores começaram a responder em momentos diferentes do comando. A equipe não conseguiu determinar se era atraso de leitura ou resposta independente."
**Função:** introduz o motivo do atraso e da resposta antecipada.

### Registro C3-R03 — Observação
**Local:** Galeria de Observação.
**Texto:** "A instância azul reage a padrões que não fazem parte do teste atual. Quando uma sequência é repetida, a resposta muda. A equipe recomenda interromper a observação até que a origem dos dados seja identificada."
**Função:** reforça o aprendizado por padrões sem definir a natureza do Núcleo.

### Registro C3-R04 — Memória fragmentada
**Local:** Setor de Memória, sala lateral.
**Texto:** "Fragmentos sem ordem foram associados a uma mesma sessão. A reconstrução produz uma sequência coerente, mas não há garantia de que a ordem corresponda ao evento original. Preservar os dados brutos."
**Função:** prepara o puzzle de memória e mantém a dúvida sobre a autenticidade dos registros.

## 4. Mensagens ambientais
- "SETOR CENTRAL — ACESSO RESTRITO."
- "ÍNDICE DE PESQUISA INCOMPLETO."
- "NÃO SOBRESCREVER DADOS BRUTOS."
- "INSTÂNCIA AZUL — LEITURA PARCIAL."
- "MEMÓRIA: 3 FRAGMENTOS SEM ORDEM."
- "ROTINA DE SEGURANÇA — RESTAURAÇÃO PENDENTE."

## 5. Flags de integração
| Flag | Ativação |
|---|---|
| C3_DOCK_ENTERED | Doca atravessada |
| C3_REPORT_R01 a C3_REPORT_R04 | Registro correspondente lido |
| C3_REPORTS_COMPLETE | Três relatórios obrigatórios reunidos |
| C3_TIMELINE_SOLVED | Linha do tempo reconstruída |
| C3_SYNC_STABLE | Câmara de sincronização estabilizada |
| C3_MEMORY_SEQUENCE_SOLVED | Puzzle de memória concluído |
| C3_CONTAINMENT_RELEASED | Acesso ao Anel liberado |
| C3_ARCHIVIST_CONTAINED | Bloqueio do Arquivista encerrado |
| C3_CORE_AWAKENED | Cena do Núcleo concluída |
| C3_ENDING_SEEN | Encerramento exibido |

**Compatibilidade:** preservar flags já usadas pelo projeto e mapear nomes equivalentes antes de criar duplicatas.

## 6. Regras de implementação
1. A Galeria deve mostrar o Núcleo como forma abstrata, não personagem explicativo.
2. A fala "EU LEMBRO DE VOCÊ." deve ser reproduzida exatamente.
3. O texto opcional do Núcleo depende apenas de fragmentos opcionais; nunca bloquear a cena.
4. O Indexador e a Duplicata são ameaças de exploração, não chefes.
5. O Arquivista é o único chefe do capítulo.
6. Toda pista de áudio tem legenda ou alternativa visual.
7. Cutscenes puláveis aplicam as flags de conclusão corretamente.
8. Arte simples em pixel art 2D; não exigir shaders avançados ou assets de remake.

## 7. Checklist de integração
- [ ] Integrar C3-01 a C3-08.
- [ ] Criar quatro registros no diário.
- [ ] Integrar puzzles e feedback de sucesso/erro.
- [ ] Garantir duas soluções aceitáveis no puzzle de memória.
- [ ] Criar encontros de exploração separados da arena do Arquivista.
- [ ] Salvar progresso antes e depois do chefe.
- [ ] Confirmar a fala final exata.
- [ ] Validar em build Godot 4.x; documento não equivale a teste executado.
