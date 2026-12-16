# Capítulo 4 — O Eco Azul
**Documento de produção | Status: planejado**

## Objetivo do capítulo
Concluir o primeiro jogo com uma resolução emocional e um mistério maior: o reflexo do jogador não está apenas repetindo seus movimentos. ZERAL permanece somente como pista pós-créditos.

**Duração-alvo:** 50–70 minutos.  
**Ritmo:** instabilidade → revisita de lugares → integração de mecânicas → confronto de ideias → epílogo.

## Fluxo de áreas
1. **Matriz central:** hub de transição e mapa dos setores em colapso.
2. **Eco do laboratório:** versão alterada de uma área do Capítulo 1.
3. **Eco da praça:** versão alterada da praça do Capítulo 2.
4. **Eco da galeria:** versão alterada da Galeria do Capítulo 3.
5. **Câmara de convergência:** puzzle final com as três mecânicas centrais.
6. **Sala do espelho:** cena final.
7. **Pós-créditos:** sinal breve e enigmático.

## Mapa de navegação
```text
             [Eco do Laboratório]
                    |
[Matriz] -- [Câmara de Convergência] -- [Eco da Praça]
                    |
              [Eco da Galeria]
                    |
               [Sala do Espelho]
                    |
                  [Final]
```
As três áreas Eco podem ser visitadas em qualquer ordem. Cada uma fornece um selo de sincronização.

## Objetivos
- Investigar a Matriz central.
- Recuperar três selos em áreas revisitadas.
- Resolver a convergência.
- Encontrar o reflexo na sala final.
- Concluir o arco e assistir ao pós-créditos.

## Puzzles
### P1 — Três ecos
Cada área revisitada retoma uma habilidade:
- Laboratório: sequência lógica de energia.
- Praça: identificação de sinal confiável.
- Galeria: alinhamento de ondas.

**Solução:** concluir um desafio curto em cada área e recuperar um selo. A ordem é livre.

### P2 — Câmara de convergência
**Objetivo:** combinar os três selos na sequência indicada por símbolos recorrentes dos capítulos anteriores.  
**Solução:** energia → sinal → sincronização.  
**Feedback:** a Matriz estabiliza temporariamente e abre a Sala do Espelho.

### P3 — Reflexo independente
**Objetivo:** observar três diferenças entre o ambiente e o reflexo.  
**Solução:** interagir com os pontos em que o reflexo apresenta informação que não existe no cenário físico.  
**Regra:** não é um teste de velocidade; o jogador pode observar com calma.

## Presença proposta: O Reflexo
- **Papel:** manifestação narrativa ligada ao Protocolo Espelho.
- **Visual:** reflexo com atraso variável; depois, movimento independente e postura distinta.
- **Estados:** imita → atrasa → antecipa → age por conta própria → fala.
- **Regra de justiça:** os sinais de mudança são visíveis e graduais; nenhuma ação obrigatória depende de reação instantânea.
- **Nota de continuidade:** não identificar o Reflexo como ZERAL.

## Cutscenes
### C4-01 — Matriz em colapso
**Gatilho:** ativar o painel central.  
**Duração:** 20 s.  
**Ação:** mapa de Verade aparece em camadas e algumas áreas ficam fora de sincronia.

### C4-02 — A sala do espelho
**Gatilho:** entrar na sala.  
**Duração:** 15 s.  
**Ação:** o reflexo repete o movimento do jogador, para por um instante e então olha diretamente para a câmera.

### C4-03 — O Eco Azul
**Gatilho:** concluir a sequência final.  
**Duração:** 35–45 s.  
**Ação:** o Núcleo Azul ilumina a sala. O reflexo fala.  
**Fala principal:** “Ele não acordou sozinho. Algo o observava… enquanto você jogava.”  
**Ação final:** a interface perde sincronização; surge um símbolo dourado por poucos segundos.

### Pós-créditos — O Código Fantasma
**Duração:** 5–8 s.  
**Tela:** fundo escuro, ruído breve e a identificação `ZERAL_//`.  
**Regra:** não mostrar rosto, corpo, voz ou motivação de ZERAL neste jogo.

## Plano de áudio
- Matriz: camadas de ambientes dos três capítulos, filtradas.
- Ecos: temas antigos com notas ausentes e ritmo alterado.
- Convergência: três motivos musicais se unem.
- Sala do espelho: silêncio antes da fala.
- Pós-créditos: um único pulso digital e corte seco.

## Assets necessários
- Releituras dos cenários dos capítulos 1, 2 e 3.
- Matriz central, sala do espelho e interfaces de sincronização.
- Shader de reflexo com estados configuráveis.
- Símbolos dos três selos e sequência final.
- Áudio adaptativo, voz final e stinger pós-créditos.

## Flags e checkpoints
- `C4_SEAL_LAB`
- `C4_SEAL_CITY`
- `C4_SEAL_GALLERY`
- `C4_CONVERGENCE_SOLVED`
- `C4_REFLECTION_SCENE`
- `C4_ENDING_SEEN`
- Checkpoint ao obter cada selo e antes da Sala do Espelho.

## Critérios de conclusão
- As revisitas recompensam memória do jogador e não parecem repetição vazia.
- A ordem livre das áreas é preservada.
- A fala final permanece clara e central.
- O pós-créditos provoca curiosidade sem revelar a sequência.


## Confronto final — Reflexo: Protocolo Espelho
**Status:** proposta de confronto narrativo por turnos; ainda não implementada.

- **Formato:** arena 2D lateral na Sala do Espelho, com composição simétrica que muda gradualmente.
- **Fase 1 — Imitação:** o Reflexo repete o comando anterior com atraso. ANALISAR mostra a diferença de tempo.
- **Fase 2 — Antecipação:** o Reflexo passa a antecipar escolhas repetidas. O jogador deve variar entre ANALISAR, DEFENDER e AÇÃO, usando pistas dos capítulos anteriores.
- **Fase final — Ruptura da simetria:** SINCRONIZAR combina os três selos recuperados; a sequência correta interrompe o protocolo.
- **Condição de vitória:** quebrar a sincronização e concluir o arco do Núcleo Azul. Não é uma luta para destruir o Reflexo.
- **Recompensa narrativa:** iniciar a cutscene final “O Eco Azul” e ativar `C4_REFLECTION_RESOLVED`.

O encontro segue o [Sistema de batalhas por turnos](../../../03_SISTEMAS/SISTEMA_DE_BATALHAS_POR_TURNOS.md). Não há limite de tempo nem teste de reflexo; a tensão vem da leitura de padrões e da narrativa. ZERAL continua restrito ao pós-créditos.


## Combate e inimigos — especificação adicionada
**Identidade do capítulo:** atraso, antecipação, escolhas e quebra de simetria.

- **Eco Desalinhado:** Eco do Laboratório e Eco da Praça. Repete a última direção/interação com atraso; variar a sequência e esperar a cópia executar a ação antiga abre uma janela segura.
- **Fragmento de Superfície:** Eco da Galeria e corredores espelhados da Matriz Central. Cria passagens refletidas falsas; comparar diferenças persistentes e alinhar painéis revela a rota real.
- **Chefe final — Reflexo:** Sala do Espelho, arena lateral por turnos. Imita comandos com atraso, antecipa escolhas repetidas e exige combinar os três selos para quebrar a simetria.
- **Limite narrativo:** Reflexo não é ZERAL. ZERAL continua restrito ao pós-créditos.

Detalhes completos: [Catálogo de inimigos e encontros](../../../03_SISTEMAS/CATALOGO_DE_INIMIGOS_E_ENCONTROS.md).

## Direção de arte obrigatória
Este capítulo segue o padrão global de **pixel art 2D** para personagens, inimigos, chefes, cenários, objetos, efeitos, partículas e interface. Manter escala e nitidez dos pixels; não substituir assets por arte vetorial suavizada ou elementos 3D. Consultar [Diretrizes de arte pixel art](../../../04_PRODUCAO/DIRETRIZES_ARTE_PIXEL_ART.md) antes de produzir ou integrar assets.
