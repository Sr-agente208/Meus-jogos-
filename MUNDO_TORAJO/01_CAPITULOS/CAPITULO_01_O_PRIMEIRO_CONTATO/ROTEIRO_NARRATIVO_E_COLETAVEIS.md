# Capítulo 1 — O Primeiro Contato
## Roteiro de integração, mensagens e registros

**Destino:** Muse — implementação narrativa do Capítulo 1.
**Status:** material de produção proposto, alinhado à Bíblia Narrativa.
**Escopo:** cenas, textos de interface, registros opcionais, gatilhos e flags. Não altera o cânone.

## 1. Intenção dramática
O jogador deve sentir que entrou num complexo abandonado que ainda executa rotinas. O mistério surge de inconsistências pequenas: horários incompatíveis, terminais ativos e registros sem origem. Não revelar o Núcleo Azul, ZERAL ou a identidade do segundo usuário.

## 2. Sequência principal

### C1-01 — Chegada ao pátio
**Gatilho:** atravessar o portão inicial.
**Cena:** letreiro apagado, luzes de emergência e portão fechando ao fundo. Manter controle bloqueado apenas durante a tomada curta.
**Texto do sistema:** "UNIDADE SEM COMUNICAÇÃO. ACESSO LOCAL DISPONÍVEL."
**Objetivo após a cena:** encontrar um terminal de recepção e consultar o mapa parcial.
**Retorno:** o objetivo permanece no diário; a cena não deve repetir em cada entrada.

### C1-02 — Recepção administrativa
**Gatilho:** primeiro uso do terminal.
**Texto inicial:** "BEM-VINDO AO COMPLEXO. SINCRONIZAÇÃO DE REDE: INDISPONÍVEL."
**Mensagem secundária:** "Último registro de equipe: [DADO INCOMPLETO]."
**Ação:** entregar mapa parcial e indicar o Arquivo Técnico.
**Regra:** não inventar nome de funcionário ou protagonista.

### C1-03 — Arquivo de incidente
**Gatilho:** consultar o terminal após obter os três registros.
**Texto:** "TRÊS REGISTROS LOCALIZADOS. ORDEM CRONOLÓGICA RESTAURADA."
**Feedback:** o código do laboratório aparece como recompensa do puzzle; apresentar a solução também no diário.
**Falha:** combinação incorreta apenas informa "ORDEM INCONSISTENTE"; sem dano ou perda de item.

### C1-04 — Quadro de energia
**Gatilho:** interagir com o painel da Sala de Energia.
**Pista:** "ATIVAR CIRCUITOS DO MENOR CONSUMO PARA O MAIOR."
**Feedback por etapa:** "CIRCUITO DE BAIXA CARGA ESTÁVEL"; "CARGA MÉDIA ESTÁVEL"; "CARGA ALTA ESTÁVEL".
**Conclusão:** "ENERGIA AUXILIAR RESTAURADA."
**Efeito:** luzes de rota acendem em sequência e a recepção atualiza o mapa.

### C1-05 — Janela de contenção
**Gatilho:** resolver o puzzle das válvulas no Laboratório.
**Cena:** a corrupção reage à luz; o reflexo no vidro responde com pequeno atraso.
**Texto:** nenhum. A cena deve comunicar por imagem e som, sem explicação expositiva.
**Regra:** o jogador pode observar sem limite de tempo.

### C1-06 — Protocolo de Contenção C-01
**Gatilho:** entrar na arena da Sala de Contenção após cumprir os requisitos.
**Identificação:** "PROTOCOLO DE CONTENÇÃO C-01 — ROTINA AUTOMÁTICA".
**Fases:** identificar válvulas/pressão; proteger-se da sobrecarga e identificar o circuito; sincronizar a sequência de estabilização.
**Vitória:** "CONTENÇÃO ESTABILIZADA. BLOQUEIO LOCAL LIBERADO."
**Importante:** C-01 é o sistema automatizado do laboratório, não uma criatura independente.

### C1-07 — Corredor de Serviço
**Gatilho:** sair da Sala de Contenção.
**Evento:** o Vigia de Serviço surge ao fundo e inicia uma perseguição curta.
**Aviso visual:** luzes de emergência piscam antes de o Vigia bloquear a rota.
**Contrajogo:** cobertura, armários e porta corta-fogo. Não iniciar perseguição durante leitura, pausa ou menu.
**Conclusão:** o jogador alcança o Elevador de Carga.

### C1-08 — Elevador
**Gatilho:** ativar o painel após a perseguição.
**Cena:** portas fecham; indicador desce além do nível esperado; uma segunda luz de conexão acende.
**Texto exato:** "CONEXÃO LOCAL: 02 USUÁRIOS".
**Corte:** preto. Fim do capítulo.
**Regra de continuidade:** não explicar o segundo usuário e não inserir ZERAL nesta cena.

## 3. Registros coletáveis

Todos são opcionais. Nenhum contém a única solução de puzzle ou chave obrigatória.

### Registro C1-R01 — Ordem de inspeção
**Local:** Recepção administrativa.
**Texto:** "Inspeção de rotina suspensa até a restauração da comunicação interna. As equipes devem registrar manualmente qualquer alteração nos painéis. Não considerar o indicador verde como confirmação de estabilidade sem verificar o terminal local."
**Função:** introduz a diferença entre indicador e estado real.

### Registro C1-R02 — Nota do arquivo técnico
**Local:** Arquivo Técnico.
**Texto:** "Os horários dos sensores não coincidem. O corredor B registrou passagem durante o intervalo em que as câmeras estavam sem alimentação. A equipe solicitou uma cópia física dos registros antes de reiniciar o servidor."
**Função:** apresenta a primeira contradição temporal.

### Registro C1-R03 — Relatório de energia auxiliar
**Local:** Sala de Energia.
**Texto:** "A carga foi redistribuída para manter a contenção ativa. O painel confirma a sequência, mas duas linhas continuam oscilando sem comando local. Não foi autorizada intervenção manual nesses circuitos."
**Função:** contextualiza o puzzle de energia e a Faísca Errante.

### Registro C1-R04 — Aviso de contenção
**Local:** Laboratório, próximo à janela de observação.
**Texto:** "A rotina C-01 deve ser tratada como sistema de segurança automatizado. Em caso de bloqueio, seguir os indicadores de pressão e executar a sequência de estabilização. Não desligar a alimentação principal durante o procedimento."
**Função:** prepara o chefe sem revelar uma criatura.

## 4. Mensagens ambientais
- "ACESSO AO LABORATÓRIO: CREDENCIAL NECESSÁRIA."
- "SALA DE ENERGIA — CARGA AUXILIAR INSTÁVEL."
- "CIRCUITO ISOLADO — NÃO REARMAR."
- "CORREDOR B — REGISTRO DE MOVIMENTO INCONSISTENTE."
- "ELEVADOR DE CARGA — DESTINO NÃO INDEXADO."

Usar mensagens com função clara; evitar preencher todas as paredes com texto.

## 5. Flags de integração
| Flag | Ativação |
|---|---|
| C1_GATE_ENTERED | Portão atravessado |
| C1_MAP_RECEIVED | Mapa parcial consultado |
| C1_RECORD_R01 a C1_RECORD_R04 | Registro correspondente lido |
| C1_ARCHIVE_SOLVED | Ordem cronológica resolvida |
| C1_POWER_ON | Energia auxiliar restaurada |
| C1_LAB_ACCESS | Acesso ao laboratório liberado |
| C1_CONTAINMENT_OPEN | Puzzle de válvulas concluído |
| C1_C01_CONTAINED | Protocolo C-01 estabilizado |
| C1_VIGIA_ESCAPED | Perseguição concluída |
| C1_ELEVATOR_ACTIVE | Elevador ativado |
| C1_ENDING_SEEN | Cena final exibida |

**Compatibilidade:** manter também as flags já documentadas no plano de produção. Se o projeto já usar outro identificador equivalente, criar um mapeamento, não duplicar estados.

## 6. Regras de implementação
1. Cenas narrativas devem ser acionadas por flags persistentes e não repetir sem intenção.
2. Textos importantes ficam disponíveis no diário/arquivo após a primeira leitura.
3. Toda informação sonora essencial recebe legenda ou sinal visual equivalente.
4. Cutscenes podem ser puladas; ao pular, aplicar as mesmas flags e estados finais.
5. O Vigia nunca ataca durante menus, leitura ou pausa.
6. A Faísca Errante é ameaça de área; não criar batalha de chefe para ela.
7. C-01 é o chefe ambiental do capítulo.
8. Pixel art 2D em todos os assets; nesta fase usar sprites simples e legíveis, sem efeitos avançados de remake.

## 7. Checklist de integração
- [ ] Integrar C1-01 a C1-08.
- [ ] Adicionar quatro registros ao diário.
- [ ] Garantir que puzzles tenham feedback de acerto e erro.
- [ ] Validar que a perseguição não bloqueia menus/leitura.
- [ ] Salvar flags após puzzles, chefe e elevador.
- [ ] Confirmar que a cena final mostra exatamente "CONEXÃO LOCAL: 02 USUÁRIOS".
- [ ] Verificar que não há revelação antecipada de ZERAL ou do Núcleo Azul.
- [ ] Validar em build Godot 4.x; documento não equivale a teste executado.
