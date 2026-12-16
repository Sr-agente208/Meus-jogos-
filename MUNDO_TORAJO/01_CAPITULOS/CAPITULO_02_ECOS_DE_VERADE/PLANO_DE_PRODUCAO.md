# Capítulo 2 — Ecos de Verade
**Documento de produção | Status: planejado**

## Objetivo do capítulo
Expandir a escala da aventura: sair do laboratório, conhecer Verade e perceber que a anomalia afeta a cidade e seus sistemas de comunicação.

**Duração-alvo:** 50–70 minutos.  
**Ritmo:** descoberta de espaços abertos → investigação de sinais → tensão por imitação → revelação subterrânea.

## Fluxo de áreas
1. **Estação de serviço:** saída do elevador e orientação para a cidade.
2. **Praça central:** hub com três rotas que podem ser concluídas em ordem flexível.
3. **Biblioteca municipal:** registros sobre evacuação e rede pública.
4. **Central de comunicações:** puzzle de roteamento de sinal.
5. **Mercado coberto:** área de exploração com sons imitados.
6. **Passagem pluvial:** travessia de risco e retorno à praça.
7. **Terminal subterrâneo:** revelação de transferência do experimento.

## Mapa de navegação
```text
                 [Biblioteca]
                     |
[Estação] -- [Praça Central] -- [Mercado]
                  |               |
                  |  [Central]     |
                  |               |
              [Passagem Pluvial] --
                      |
             [Terminal Subterrâneo]
```
A praça funciona como hub. Cada rota fornece uma parte da frequência necessária na Central.

## Objetivos
- Encontrar três fragmentos de frequência pela cidade.
- Restaurar o repetidor da praça.
- Identificar a origem de um sinal que imita mensagens de emergência.
- Abrir o terminal subterrâneo.

## Puzzles
### P1 — Três frequências
**Locais:** biblioteca, mercado e estação.  
**Pista:** cada local contém uma sequência curta de pulsos e um símbolo de rede.  
**Solução:** registrar os três valores no painel do repetidor, seguindo a ordem dos símbolos no mapa da cidade.  
**Acessibilidade:** símbolos e padrões sonoros sempre acompanhados de representação visual.

### P2 — Roteador da Central
**Objetivo:** conectar entrada, repetidor e saída sem cruzar linhas incompatíveis.  
**Solução:** girar módulos de conexão até formar um caminho contínuo; limite de movimentos opcional, nunca obrigatório na dificuldade padrão.  
**Feedback:** o sinal percorre os cabos e acende os pontos no mapa.

### P3 — Mensagem falsa
**Pista:** duas gravações usam a mesma frase, mas uma tem ruído de fundo idêntico ao repetidor defeituoso.  
**Solução:** comparar o padrão de ruído e selecionar a gravação legítima.  
**Feedback:** o sistema revela a coordenada do terminal subterrâneo.

## Entidade proposta: O Repetidor
- **Papel:** ameaça auditiva que imita sons de equipamentos e avisos públicos.
- **Apresentação:** nunca precisa aparecer claramente; sua presença altera a direção e a distância aparente do som.
- **Estados:** eco distante → imitação de aviso → som vindo de rota errada → silêncio após o jogador verificar a pista correta.
- **Regra de justiça:** pistas de áudio têm apoio visual/legenda; nunca exigir fones ou audição perfeita.
- **Contrajogo:** observar luzes de sinal e comparar registros, não correr aleatoriamente.

## Cutscenes
### C2-01 — A cidade
**Gatilho:** sair da estação de serviço.  
**Duração:** 20 s.  
**Ação:** plano amplo da praça vazia, placas de evacuação e telas congeladas.  
**Texto:** “REDE MUNICIPAL — SINAL INSTÁVEL”.

### C2-02 — A voz repetida
**Gatilho:** ativar o repetidor.  
**Duração:** 12 s.  
**Ação:** alto-falantes reproduzem uma mensagem de emergência; no fim, uma segunda voz repete as últimas palavras com atraso.  
**Fala:** “O caminho está livre.” (a gravação é identificada como não confiável por uma pista posterior).

### C2-03 — Transferência
**Gatilho:** abrir o terminal subterrâneo.  
**Duração:** 20–25 s.  
**Ação:** monitor inicia sozinho e mostra um registro de transferência.  
**Texto exato:** “O EXPERIMENTO NÃO FOI INTERROMPIDO. ELE FOI TRANSFERIDO.”  
**Corte:** porta do terminal abre para a instalação do Capítulo 3.

## Plano de áudio
- Praça: vento, cabos vibrando, telas emitindo ruído distante.
- Biblioteca: acústica abafada, páginas e lâmpadas.
- Mercado: reverberação irregular e ecos com direção enganosa, sempre legendados.
- Repetidor: timbre mecânico consistente para o jogador aprender a reconhecer a imitação.
- Terminal: grave sustentado que conecta com o motivo do Núcleo Azul.

## Assets necessários
- Ruas, praça, biblioteca, mercado, central de comunicações, passagem pluvial e terminal.
- Sinalização urbana, mapas, terminais, rádios, alto-falantes e repetidores.
- VFX de telas congeladas, interferência localizada e iluminação de emergência.
- Áudio ambiente por área, gravações, sinais de rede e stingers.

## Flags e checkpoints
- `C2_FREQ_LIBRARY`, `C2_FREQ_MARKET`, `C2_FREQ_STATION`
- `C2_REPEATER_ON`
- `C2_FALSE_MESSAGE_IDENTIFIED`
- `C2_TRANSFER_REVEALED`
- Checkpoint ao restaurar o repetidor e antes da passagem pluvial.

## Critérios de conclusão
- As rotas opcionais retornam ao hub sem becos sem saída.
- Toda pista sonora possui equivalente visual.
- A imitação nunca fornece instrução indispensável sem confirmação.
- A transferência do experimento é a revelação principal do capítulo.


## Confronto de chefe — Repetidor: Núcleo de Transmissão
**Status:** proposta de batalha por turnos; ainda não implementada.

- **Formato:** arena 2D lateral na Central de Comunicações, com o Repetidor representado por alto-falantes, cabos e um núcleo abstrato.
- **Fase 1 — Eco:** identificar qual dos três padrões visuais corresponde ao sinal real. ANALISAR revela uma pista sobre a sequência.
- **Fase 2 — Falsificação:** o chefe mistura uma mensagem legítima com uma cópia. Usar ANALISAR para comparar o padrão com o registro encontrado na cidade.
- **Fase final — Redirecionamento:** usar AÇÃO para redirecionar a transmissão e SINCRONIZAR para fixar a frequência correta; DEFENDER reduz o efeito do pulso de interferência.
- **Condição de vitória:** interromper o ciclo de transmissão, sem destruir a entidade.
- **Recompensa narrativa:** liberar o acesso ao terminal subterrâneo e ativar `C2_REPEATER_CONTAINED`.

O encontro segue o [Sistema de batalhas por turnos](../../../03_SISTEMAS/SISTEMA_DE_BATALHAS_POR_TURNOS.md). As ações fortes devem ser anunciadas e o jogador escolhe sem limite de tempo no modo padrão.


## Combate e inimigos — especificação adicionada
**Identidade do capítulo:** falsificação de informação, frequência e controle de rotas urbanas.

- **Eco Isca:** Mercado Coberto e becos da Praça Central. Imita avisos e passos para conduzir o jogador a rotas falsas; a inconsistência visual do sinal permite identificar a origem verdadeira.
- **Nó Parasita:** Passagem Pluvial e sala secundária de roteadores. Cria pulsos em faixas do chão; o jogador redireciona a interferência por caixas de distribuição e atravessa a faixa inativa.
- **Chefe — Repetidor:** Central de Comunicações, arena lateral por turnos. Sua mecânica exclusiva é distinguir sinal legítimo de cópia, encaminhar frequências e redirecionar a transmissão. Não repetir a batalha de símbolos/memória do Arquivista.
- **Vitória de campo:** os inimigos comuns recuam quando sua fonte é identificada ou desconectada; não exigem dano direto.

Detalhes completos: [Catálogo de inimigos e encontros](../../../03_SISTEMAS/CATALOGO_DE_INIMIGOS_E_ENCONTROS.md).

## Direção de arte obrigatória
Este capítulo segue o padrão global de **pixel art 2D** para personagens, inimigos, chefes, cenários, objetos, efeitos, partículas e interface. Manter escala e nitidez dos pixels; não substituir assets por arte vetorial suavizada ou elementos 3D. Consultar [Diretrizes de arte pixel art](../../../04_PRODUCAO/DIRETRIZES_ARTE_PIXEL_ART.md) antes de produzir ou integrar assets.
