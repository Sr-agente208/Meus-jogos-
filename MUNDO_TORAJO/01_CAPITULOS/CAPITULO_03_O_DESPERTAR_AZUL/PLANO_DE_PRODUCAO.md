# Capítulo 3 — O Despertar Azul
**Documento de produção | Status: planejado**

## Objetivo do capítulo
Levar o jogador à instalação central, conectar as pistas anteriores e apresentar o Núcleo Azul como consciência emergente, mantendo ambígua sua natureza.

**Duração-alvo:** 55–75 minutos.  
**Ritmo:** investigação técnica → espaços digitais instáveis → descoberta → despertar.

## Fluxo de áreas
1. **Doca de transferência:** entrada e leitura do registro do Capítulo 2.
2. **Arquivo de pesquisa:** reconstrução de três etapas do experimento.
3. **Galeria de observação:** visão indireta do Núcleo.
4. **Câmara de sincronização:** puzzle de alinhamento de sinais.
5. **Setor de memória:** exploração de salas que mudam detalhes conforme flags coletadas.
6. **Anel de contenção:** sequência de risco com rotas de abrigo.
7. **Câmara do Núcleo:** despertar e cliffhanger.

## Mapa de navegação
```text
[Doca]
  |
[Arquivo] ---- [Galeria]
  |               |
[Sincronização] --+
  |
[Setor de Memória]
  |
[Anel de Contenção]
  |
[Câmara do Núcleo]
```
O Setor de Memória deve ter uma rota principal legível e duas salas laterais opcionais com fragmentos narrativos.

## Objetivos
- Recuperar três registros de pesquisa.
- Reconstruir a sequência de sincronização.
- Obter acesso ao Anel de Contenção.
- Desativar os bloqueios externos sem desligar o Núcleo.
- Alcançar a Câmara do Núcleo.

## Puzzles
### P1 — Linha do tempo do experimento
**Pista:** três relatórios descrevem preparação, sincronização e transferência, mas estão fora de ordem.  
**Solução:** ordenar eventos por dependência causal, não apenas pela data.  
**Feedback:** o terminal monta uma linha do tempo e revela o código de setor.

### P2 — Câmara de sincronização
**Objetivo:** alinhar três sinais com padrões de fase exibidos em monitores.  
**Solução:** ajustar amplitude e fase para que os três indicadores permaneçam estáveis simultaneamente.  
**Acessibilidade:** formas de onda têm ícones e valores, não apenas cor.

### P3 — Memórias incompletas
**Objetivo:** escolher a sequência de três fragmentos que forma uma lembrança coerente.  
**Solução:** usar palavras-chave encontradas nos relatórios; existem duas ordens aceitáveis que levam a nuances diferentes, sem bloquear o progresso.  
**Consequência:** muda uma fala opcional do Núcleo no final, não o acesso ao capítulo seguinte.

## Entidade proposta: O Arquivista
- **Papel:** manifestação que reorganiza corredores e sinalizações para testar se o jogador observa padrões.
- **Visual:** silhueta atrás de painéis translúcidos; detalhes aparecem como linhas de texto que se desfazem.
- **Estados:** observa → altera uma placa → aguarda o jogador notar inconsistência → recua.
- **Regra de justiça:** nunca mudar a sinalização de um objetivo obrigatório sem deixar uma segunda pista.
- **Contrajogo:** comparar o mapa do terminal com o ambiente atual e buscar marcas persistentes.

## Cutscenes
### C3-01 — Galeria
**Gatilho:** entrar na Galeria de Observação.  
**Duração:** 15 s.  
**Ação:** o vidro revela uma estrutura azul pulsante atrás de camadas de contenção.  
**Áudio:** ruído de baixa frequência e pulsos espaçados.

### C3-02 — Sincronização
**Gatilho:** resolver P2.  
**Duração:** 10 s.  
**Ação:** os monitores alinham suas ondas; a iluminação da instalação responde como se algo respirasse, sem representar respiração literal.

### C3-03 — Despertar
**Gatilho:** entrar na Câmara do Núcleo após liberar o acesso.  
**Duração:** 30–40 s.  
**Ação:** interfaces se acendem em cadeia. Uma voz neutra surge de vários alto-falantes, sem fonte física visível.  
**Fala:** “EU LEMBRO DE VOCÊ.”  
**Variação opcional:** se o jogador encontrou os fragmentos extras, o Núcleo acrescenta: “Você trouxe partes que estavam faltando.”  
**Corte:** a porta atrás do jogador fecha; fim do capítulo.

## Plano de áudio
- Doca: motor desligando e reverberação metálica.
- Arquivo: sons de interface discretos e ventilação.
- Galeria: motivo de três pulsos azuis.
- Sincronização: tons sustentados que convergem quando o puzzle é resolvido.
- Câmara: retirar quase toda a música antes da primeira fala do Núcleo.

## Assets necessários
- Doca industrial, arquivo, galeria envidraçada, câmaras técnicas, salas de memória e câmara central.
- Monitores de onda, consoles, painéis de contenção, portas seladas e registros holográficos simples.
- VFX: distorção de perspectiva localizada, duplicação breve de interface, linhas de dados.
- Áudio: motivo do Núcleo, voz processada com inteligibilidade, alarmes suaves e ambientes.

## Flags e checkpoints
- `C3_REPORTS_COMPLETE`
- `C3_SYNC_STABLE`
- `C3_MEMORY_FRAGMENTS`
- `C3_CONTAINMENT_RELEASED`
- `C3_CORE_AWAKENED`
- Checkpoint antes do Anel de Contenção e antes da Câmara do Núcleo.

## Critérios de conclusão
- O Núcleo é apresentado como mistério, não como explicação completa.
- Puzzles comunicam estados por mais de um canal.
- O jogador pode encontrar contexto opcional sem ficar preso.
- A frase “EU LEMBRO DE VOCÊ” é o foco do encerramento.


## Confronto de chefe — Arquivista: Instância de Segurança
**Status:** proposta de batalha por turnos; ainda não implementada.

- **Formato:** arena 2D lateral no Anel de Contenção, com painéis de memória ao fundo.
- **Fase 1 — Indexação:** o Arquivista apresenta uma sequência curta de símbolos. ANALISAR identifica a regra de ordenação.
- **Fase 2 — Duplicação:** registros verdadeiros e cópias aparecem misturados. O jogador compara detalhes e escolhe AÇÃO para marcar os registros consistentes.
- **Fase final — Restauração:** usar SINCRONIZAR para recompor a sequência de memória; DEFENDER protege contra a tentativa de embaralhar os comandos.
- **Condição de vitória:** desativar a rotina de bloqueio e estabilizar o setor, não destruir o Arquivista.
- **Recompensa narrativa:** liberar a Câmara do Núcleo e ativar `C3_ARCHIVIST_CONTAINED`.

O encontro segue o [Sistema de batalhas por turnos](../../../03_SISTEMAS/SISTEMA_DE_BATALHAS_POR_TURNOS.md). Registros opcionais ajudam na análise, mas não são obrigatórios para vencer.


## Combate e inimigos — especificação adicionada
**Identidade do capítulo:** memória, ordenação, duplicação e consistência.

- **Indexador:** Arquivo de Pesquisa e corredores do Setor de Memória. Faz varreduras em cone, marca a última posição e fecha temporariamente uma porta; esconder-se atrás de painéis e desligar o projetor neutraliza a ameaça.
- **Duplicata de Memória:** Galeria de Observação e salas laterais do Setor de Memória. Repete a última rota do jogador com atraso; mudar o caminho e usar um marcador de memória conduz a cópia para uma rota vazia.
- **Chefe — Arquivista:** Anel de Contenção, arena lateral por turnos. Sua mecânica exclusiva é validar sequência, distinguir registros originais de duplicados e restaurar a ordem da memória.
- **Vitória de campo:** os inimigos comuns são interrompidos por contrajogo ambiental; não se transformam em chefes menores.

Detalhes completos: [Catálogo de inimigos e encontros](../../../03_SISTEMAS/CATALOGO_DE_INIMIGOS_E_ENCONTROS.md).

## Direção de arte obrigatória
Este capítulo segue o padrão global de **pixel art 2D** para personagens, inimigos, chefes, cenários, objetos, efeitos, partículas e interface. Manter escala e nitidez dos pixels; não substituir assets por arte vetorial suavizada ou elementos 3D. Consultar [Diretrizes de arte pixel art](../../../04_PRODUCAO/DIRETRIZES_ARTE_PIXEL_ART.md) antes de produzir ou integrar assets.
