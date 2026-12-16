# Capítulo 2 — Ecos de Verade
## Roteiro narrativo, mensagens e registros coletáveis

**Status:** conteúdo narrativo de produção para integração pelo Muse.  
**Direção:** suspense de investigação; a cidade conta a história por sinais, objetos e mensagens incompletas. As vozes abaixo são gravações e mensagens de sistema, não NPCs confirmados.

## 1. Intenção dramática

O jogador deixa o complexo e encontra uma cidade que parece ter sido evacuada às pressas. O perigo está na dificuldade de distinguir uma instrução legítima de uma falsificação. A Praça Central funciona como referência visual segura; cada rota revela uma parte da rede e uma contradição sobre a evacuação.

**Pergunta dramática:** se a cidade ainda transmite mensagens, quem está do outro lado?  
**Revelação:** o experimento não foi encerrado. Foi transferido.

## 2. Sequência principal

### C2-01 — Saída para Verade
**Gatilho:** o elevador do Capítulo 1 abre na estação de serviço.  
**Imagem:** a câmera acompanha o jogador até a porta externa; a praça aparece ao fundo, com painéis congelados e sinalização de evacuação.  
**Texto na tela:**
- REDE MUNICIPAL — SINAL INSTÁVEL
- EVACUAÇÃO: STATUS INDETERMINADO
- ÚLTIMA ATUALIZAÇÃO: [DADO CORROMPIDO]

**Áudio/legenda:** três bipes regulares; um quarto chega atrasado.  
**Mensagem:** “A rede local ainda está ativa. Não confie em avisos sem confirmação visual.”

### C2-02 — A praça como referência
**Gatilho:** primeiro acesso à Praça Central.  
**Imagem:** mapa público com três rotas destacadas: Biblioteca, Mercado e Estação. A Central de Comunicações permanece bloqueada.  
**Texto:** “TRÊS PONTOS DE SINCRONIA NECESSÁRIOS.”  
**Objetivo:** investigar os três pontos e recuperar fragmentos de frequência.  
**Marco visual:** torre de relógio parada e painel de rotas; devem ajudar na navegação, não esconder pistas essenciais.

### C2-03 — A voz que não combina
**Gatilho:** ativar o alto-falante de referência no Mercado.  
**Mensagem gravada:** “Atenção. A passagem norte está liberada.”  
**Repetição adulterada:** a mesma frase, reproduzida com um pulso visual fora do compasso e ícone de origem invertido.  
**Objetivo:** encontrar a origem verdadeira e ativar o alto-falante correto.  
**Conclusão:** o Eco Isca recua; a frequência do Mercado é registrada.

### C2-04 — A rota subterrânea
**Gatilho:** concluir o roteamento na Central de Comunicações.  
**Imagem:** o mapa da cidade atualiza e revela uma linha de serviço abaixo da Praça.  
**Mensagem:** “ROTA DE MANUTENÇÃO RESTAURADA.”  
**Resposta gravada:** “...não era para voltar a transmitir.”

### C2-05 — Transferência
**Gatilho:** abrir o Terminal Subterrâneo após conter o Repetidor.  
**Imagem:** o terminal desperta; arquivos de transferência aparecem em camadas.  
**Texto exato:**
- O EXPERIMENTO NÃO FOI INTERROMPIDO.
- ELE FOI TRANSFERIDO.

**Último detalhe:** destino exibido como SETOR CENTRAL — ACESSO RESTRITO; o restante do endereço está corrompido. A porta abre para o caminho do Capítulo 3.

## 3. Registros coletáveis

Os registros são opcionais e nunca contêm a única pista necessária para resolver um puzzle.

### Registro V-01 — Aviso de evacuação
**Local:** Biblioteca Municipal, mesa de atendimento.  
**Texto:** “A evacuação foi iniciada por ordem da administração de rede. Não houve aviso de desastre externo. Os alto-falantes receberam mensagens diferentes em setores vizinhos. A equipe pediu confirmação por escrito antes de orientar qualquer pessoa.”  
**Função:** estabelece que as mensagens contraditórias começaram antes do silêncio da cidade.

### Registro V-02 — Relatório de manutenção
**Local:** Estação de Serviço, armário de manutenção.  
**Texto:** “O repetidor da praça está encaminhando pacotes que não constam na fila. A origem aparece como local, mas o identificador de retorno não pertence a nenhum equipamento cadastrado. Reiniciar o sistema não removeu a rota.”  
**Função:** antecipa que o Repetidor não é apenas um equipamento defeituoso.

### Registro V-03 — Fita de teste
**Local:** Mercado Coberto, sala dos alto-falantes.  
**Texto:** “Teste de sinal concluído. A cópia repete a mensagem com atraso variável. Em alguns testes, a gravação respondeu antes do comando de reprodução. O técnico encerrou o teste e solicitou isolamento da linha.”  
**Função:** prepara o jogador para reconhecer cópias atrasadas e inconsistências de origem.

### Registro V-04 — Ordem de transferência
**Local:** Terminal Subterrâneo, após a revelação.  
**Texto:** “A transferência foi autorizada antes do encerramento da investigação. O destino foi removido do índice público. A equipe de Verade não recebeu justificativa, apenas a ordem de manter a rede ativa até novo contato.”  
**Função:** reforça a revelação e abre perguntas para o Capítulo 3.

## 4. Mensagens ambientais

Usar em placas, telas e terminais:
- CONFIRME A ORIGEM. NÃO APENAS A MENSAGEM.
- REPETIDOR 03 — PACOTES SEM REMETENTE
- ROTA NORTE: LIBERADA / ROTA NORTE: BLOQUEADA
- A ÚLTIMA MENSAGEM NÃO FOI ENVIADA PELA CENTRAL.
- SINCRONIA PARCIAL — 2 DE 3 FREQUÊNCIAS

Evitar excesso de texto simultâneo. Cada mensagem deve ter função de navegação, atmosfera ou pista.

## 5. Falas e acessibilidade

- Toda mensagem falada deve aparecer em legenda.
- Distinguir gravação original e cópia também por ícone, ritmo visual e identificação de origem.
- Não usar cor como único indicador: combinar forma, texto e posição.
- Permitir reler mensagens importantes no arquivo.
- Os puzzles devem continuar solucionáveis com áudio desligado e sem fones.

## 6. Flags sugeridas

| Flag | Quando ativar |
|---|---|
| C2_ENTERED_VERADE | Primeira entrada na praça |
| C2_FREQ_LIBRARY | Fragmento da Biblioteca recuperado |
| C2_FREQ_MARKET | Eco Isca neutralizado e frequência confirmada |
| C2_FREQ_STATION | Fragmento da Estação recuperado |
| C2_REPEATER_ON | Repetidor da praça restaurado |
| C2_FALSE_MESSAGE_IDENTIFIED | Mensagem adulterada identificada |
| C2_REPEATER_CONTAINED | Chefe Repetidor contido |
| C2_TRANSFER_REVEALED | Registro de transferência exibido |
| C2_RECORD_V01 a C2_RECORD_V04 | Coletáveis individuais |

**Nota de implementação:** usar sempre C2_ENTERED_VERADE, em maiúsculas e sem variação, ao criar os recursos Godot.

## 7. Ritmo e integração

1. Estação: orientação curta e primeiro registro opcional.
2. Praça: apresentação do hub e das três rotas.
3. Rotas em ordem flexível: Biblioteca, Mercado e Estação.
4. Central: puzzle de roteamento e ativação do Repetidor.
5. Passagem Pluvial: encontro territorial com o Nó Parasita e checkpoint.
6. Central: chefe Repetidor.
7. Terminal Subterrâneo: revelação e transição.

Alternar exploração, leitura ambiental e tensão. Evitar perseguições longas; a ameaça principal é a incerteza sobre a autenticidade das mensagens.

## 8. Checklist de produção

- [ ] Implementar as cinco sequências narrativas com gatilhos recuperáveis.
- [ ] Criar os quatro registros no sistema de arquivo.
- [ ] Adicionar legendas e equivalentes visuais para todos os sinais sonoros.
- [ ] Confirmar que as três frequências podem ser obtidas em ordem flexível.
- [ ] Garantir que registros opcionais não bloqueiem a progressão.
- [ ] Integrar a revelação de transferência ao início do Capítulo 3.
- [ ] Validar os textos em tela pequena e com controle físico.
