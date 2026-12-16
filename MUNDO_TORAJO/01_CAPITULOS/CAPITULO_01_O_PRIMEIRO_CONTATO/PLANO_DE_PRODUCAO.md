# Capítulo 1 — O Primeiro Contato
**Documento de produção | Status: design definido; protótipo parcial em Godot 4.x**

> Este documento detalha uma proposta original para o capítulo. Elementos novos são conceitos do jogo, não afirmações de cânone oficial.

## Objetivo do capítulo
Ensinar exploração e interação, apresentar o Algorithomus sem explicar tudo e terminar com uma descoberta que motive a descida ao setor subterrâneo.

**Duração-alvo:** 45–60 minutos na primeira partida.  
**Ritmo:** exploração lenta → tensão crescente → sequência de fuga curta → revelação.

## Fluxo de áreas
1. **Pátio de recepção:** tutorial de movimento, observação e interação.
2. **Recepção administrativa:** primeiro documento, mapa parcial e porta sem energia.
3. **Arquivo técnico:** encontrar três registros que explicam o fechamento do complexo.
4. **Sala de energia:** puzzle de distribuição elétrica.
5. **Laboratório de contenção:** primeira observação direta da corrupção.
6. **Corredor de serviço:** sequência de tensão e perseguição curta contra o Vigia; o chefe ambiental já foi enfrentado no laboratório.
7. **Elevador de carga:** cliffhanger e acesso ao subterrâneo.

## Mapa de navegação (esquemático)
```text
[Entrada]
   |
[Pátio] -- [Recepção] -- [Arquivo]
   |                       |
[Corredor] ------------ [Sala de Energia]
   |
[Laboratório de Contenção]
   |
[Corredor de Serviço]
   |
[Elevador de Carga] -> Capítulo 2 / conexão subterrânea
```
O desenho representa conexões de gameplay, não escala arquitetônica. Criar rotas de retorno curtas entre recepção, arquivo e energia.

## Objetivos do jogador
- Restabelecer energia auxiliar.
- Encontrar a credencial de acesso ao laboratório.
- Consultar os três registros do incidente.
- Abrir a rota para o elevador de carga.
- Chegar ao elevador sem perder a pista principal.

## Puzzles
### P1 — Quadro de energia
**Pista:** um aviso indica que os circuitos devem ser ativados na ordem do menor consumo ao maior.  
**Interação:** três disjuntores identificados por consumo baixo, médio e alto.  
**Solução:** ativar baixo → médio → alto.  
**Feedback:** luzes do corredor acendem em sequência; erro apenas reinicia a combinação, sem penalidade injusta.  
**Objetivo de design:** ensinar leitura de pista e interação.

### P2 — Arquivo de incidente
**Pista:** quatro notas têm carimbos de horário e códigos de setor.  
**Solução:** organizar os registros cronologicamente para revelar o código de acesso impresso no verso.  
**Feedback:** terminal reproduz um trecho de áudio e marca o setor no mapa.

### P3 — Pressão da contenção
**Pista:** três válvulas têm símbolos repetidos em um painel próximo.  
**Solução:** alinhar os símbolos conforme o diagrama de segurança encontrado no laboratório.  
**Feedback:** a janela de observação destrava; o jogador vê a corrupção reagir à luz.

## Entidade proposta: O Vigia de Serviço
- **Papel:** primeira presença que acompanha o jogador; não é um boss.
- **Silhueta:** forma humanoide distante, parcialmente escondida por vidro fosco e falhas de iluminação.
- **Estados:** ausente → observado ao longe → reage a ruído de interação → bloqueia uma rota por poucos segundos → desaparece.
- **Regra de justiça:** nunca surgir sem pista visual ou sonora; não atacar durante leitura de documento ou menu.
- **Limite:** aparições breves. O mistério importa mais que a exposição.

## Cutscenes
### C1-01 — Chegada
**Gatilho:** cruzar o portão do pátio.  
**Duração:** 20–25 s.  
**Ação:** a câmera mostra o letreiro apagado e as luzes de emergência.  
**Áudio:** vento filtrado, transformador distante, um clique isolado.  
**Fala/legenda:** sistema de recepção: “Unidade sem comunicação. Acesso local disponível.”

### C1-02 — Primeiro sinal
**Gatilho:** observar a janela de contenção após P3.  
**Duração:** 8–12 s.  
**Ação:** a substância reage ao indicador luminoso; o reflexo no vidro demora um instante para acompanhar.  
**Fala:** nenhuma. Priorizar som e imagem.

### C1-03 — Elevador
**Gatilho:** ativar o elevador.  
**Duração:** 25–35 s.  
**Ação:** portas fecham, indicador desce além do nível indicado no painel. Uma segunda luz de conexão acende.  
**Texto na tela:** “CONEXÃO LOCAL: 02 USUÁRIOS”.  
**Corte:** preto; fim do capítulo.

## Plano de áudio
- Pátio: vento grave e estrutura metálica distante.
- Arquivo: zumbido elétrico baixo; ruído de papel/terminal em primeiro plano.
- Contenção: reduzir música, destacar vibração e pulsos discretos.
- Vigia: assinatura de três notas curtas, sempre com antecedência.
- Elevador: motor mecânico que ganha uma camada digital ao descer.

## Assets necessários
- Ambientes: portão, recepção, arquivo, sala elétrica, laboratório, corredor e elevador.
- Props: terminais, disjuntores, válvulas, credencial, documentos, sinalização.
- VFX: flicker controlado, distorção localizada no vidro, partículas discretas.
- Áudio: 1 loop por área, 5 efeitos de interação, 3 stingers, 1 motivo do Vigia.

## Flags e checkpoints
- `C1_POWER_ON`
- `C1_ARCHIVE_SOLVED`
- `C1_CONTAINMENT_OPEN`
- `C1_ELEVATOR_ACTIVE`
- Checkpoint após P1 e antes do corredor de serviço.

## Critérios de conclusão
- O jogador entende como interagir e seguir pistas.
- Nenhum puzzle exige adivinhação ou cor isolada como única pista.
- A entidade é percebida antes de bloquear a rota.
- O elevador conclui o capítulo e prepara o próximo sem revelar ZERAL.


## Implementação parcial no protótipo Godot
- O Vigia já possui patrulha simplificada e perseguição por proximidade na sala de teste.
- A Faísca já possui ciclo visual de aviso e pulso em uma faixa de perigo.
- Há um checkpoint local ativável próximo ao ponto inicial, com retorno após perda de Integridade.
- Estes elementos ainda usam formas e cores provisórias; não equivalem à implementação final de áreas, sprites e IA.

## Combate e inimigos — especificação adicionada
**Identidade do capítulo:** energia, espaço apertado e segurança industrial.

- **Vigia de Serviço:** inimigo comum de perseguição no Corredor de Serviço. Patrulha, detecta linha de visão e investiga ruídos. O jogador quebra a linha de visão, usa cobertura e portas corta-fogo; não existe batalha por turnos contra ele.
- **Faísca Errante:** inimigo comum/ameaça de área na Sala de Energia e canaletas do Laboratório. Percorre cabos em pulsos; o jogador lê o aviso luminoso e desliga um circuito auxiliar ou atravessa o trecho isolado.
- **Chefe — Protocolo de Contenção C-01:** encontro ambiental em arena lateral na Sala de Contenção. É o sistema automatizado do laboratório, não um monstro novo. Fases: selecionar válvulas pela pressão; defender-se de sobrecarga e identificar circuito; sincronizar a sequência para estabilizar a contenção.
- **Função de design:** ensinar os quatro comandos de chefe de forma simples. O Vigia permanece separado como ameaça de exploração.

Detalhes completos: [Catálogo de inimigos e encontros](../../../03_SISTEMAS/CATALOGO_DE_INIMIGOS_E_ENCONTROS.md) e [Sistema de batalhas](../../../03_SISTEMAS/SISTEMA_DE_BATALHAS_POR_TURNOS.md).


## Elementos de gameplay adicionados ao protótipo Godot
- **Esconderijos:** dois armários em pontos de cobertura; interagir com E para entrar e sair. Enquanto escondido, o protagonista não pode ser visto pelo Vigia. Sair exige uma nova interação, evitando movimento acidental.
- **Porta corta-fogo:** bloqueia a passagem central. O painel só libera a operação depois que a energia é restaurada. Abrir ou fechar a porta emite ruído que pode atrair o Vigia; a porta fechada bloqueia visão e deslocamento da entidade.
- **Disjuntor auxiliar:** após restaurar energia e atravessar a porta corta-fogo, o jogador pode isolar o circuito da Faísca. A ameaça deixa de pulsar; a ação emite ruído e é registrada no HUD como objetivo opcional.
- **Persistência:** o estado aberto/fechado da porta e a neutralização da Faísca são salvos junto com o progresso. O estado de esconderijo não persiste ao carregar, para evitar reaparecer preso.
- **Arte atual:** armários, painel e porta são formas 2D provisórias desenhadas por código; sprites finais serão produzidos depois.

## Direção de arte obrigatória
Este capítulo segue o padrão global de **pixel art 2D** para personagens, inimigos, chefes, cenários, objetos, efeitos, partículas e interface. Manter escala e nitidez dos pixels; não substituir assets por arte vetorial suavizada ou elementos 3D. Consultar [Diretrizes de arte pixel art](../../../04_PRODUCAO/DIRETRIZES_ARTE_PIXEL_ART.md) antes de produzir ou integrar assets.
