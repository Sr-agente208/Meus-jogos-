# Especificação compartilhada de sistemas
**Status: design técnico planejado; não implementado**

## 1. Progressão por flags
Cada evento importante grava uma flag estável, por exemplo `C1_POWER_ON`. A lógica do capítulo consulta flags para liberar portas, diálogos e cutscenes.

Regras:
- Flags persistem após checkpoint.
- Eventos opcionais não podem bloquear o objetivo principal.
- Recarregar um save não deve repetir cutscene já marcada como concluída, exceto se o jogador escolher repetir no menu.
- IDs são únicos e seguem o padrão `C[capítulo]_[EVENTO]`.

## 2. Integridade Digital
Indicador de estado do ambiente, não punição invisível. Valores sugeridos:
- 0–25: estável;
- 26–60: instável;
- 61–90: corrompido;
- 91–100: assimilação narrativa (somente em eventos roteirizados).

A interface deve comunicar mudanças importantes e nunca reduzir a legibilidade. O valor não deve causar morte aleatória nem apagar progresso.

## 3. IA de entidades
Máquina de estados sugerida:
```text
DORMANT -> OBSERVE -> SIGNAL -> PRESSURE -> RETREAT
                    |                    |
                    +-------> SEARCH <---+
```
- **DORMANT:** fora de cena.
- **OBSERVE:** observa à distância.
- **SIGNAL:** fornece uma pista sensorial legível.
- **PRESSURE:** restringe temporariamente uma rota ou aumenta tensão.
- **SEARCH:** procura o jogador em área delimitada.
- **RETREAT:** encerra o encontro e devolve controle ao ritmo de exploração.

Princípios: telegráfica, previsível após aprendizado, sem spawn injusto, sem perseguição infinita e com opção de acessibilidade para reduzir intensidade.

## 4. Confrontos de chefes por turnos
Os chefes designados usam batalhas 2D por turnos com menu de comandos, enquadramento lateral e sprites. A referência é a sensação de RPGs clássicos portáteis, não a reprodução de uma franquia existente.

Comandos-base:
- **ANALISAR:** revelar padrão, fraqueza lógica ou pista.
- **AÇÃO:** usar ferramenta contextual obtida durante a exploração.
- **DEFENDER:** reduzir o impacto da resposta do chefe.
- **SINCRONIZAR:** executar uma ação especial após aprender padrões ou obter recurso.

Regras obrigatórias:
- Ações fortes do chefe são telegrafadas.
- O jogador não precisa reagir rapidamente; pode escolher com calma.
- Chefes têm 2 ou 3 fases com regras ensinadas antes de serem exigidas.
- Derrota retorna ao checkpoint sem apagar progresso narrativo.
- Vitória pode significar conter, interromper ou estabilizar a entidade, não necessariamente destruí-la.
- Entidades que não foram designadas como chefes permanecem em perseguições e encontros de exploração.

Documento detalhado: [Sistema de confrontos por turnos](SISTEMA_DE_BATALHAS_POR_TURNOS.md).

## 5. Cutscenes
Formato de dados recomendado:
- ID, capítulo, gatilho, duração-alvo;
- estado inicial do jogador;
- câmera e enquadramento;
- ações e falas com timestamps;
- trilha e efeitos;
- flags ativadas;
- skip e restauração do controle.

Ao terminar ou pular: restaurar câmera, HUD, controles e estado da IA.

## 6. Save e checkpoints
Estrutura lógica:
```json
{
  "schema_version": 1,
  "slot_id": 1,
  "chapter_id": 1,
  "checkpoint_id": "C1_AFTER_POWER",
  "flags": ["C1_POWER_ON"],
  "inventory_ids": [],
  "integrity": 0,
  "playtime_seconds": 0,
  "settings": {}
}
```
Validar versão e tipos antes de carregar. Fazer gravação atômica (arquivo temporário e substituição segura) e manter backup do último save válido. Nunca tocar em arquivos fora da pasta de dados do próprio jogo.

## 7. Áudio dinâmico
Buses sugeridos: Master, Music, Ambience, SFX, UI, Voice. Controles independentes, legendas para falas importantes e indicadores visuais para pistas sonoras essenciais. Não exigir microfone; não gravar nem transmitir áudio do jogador.

## 8. Interface e acessibilidade
- Legendas ajustáveis.
- Opções para reduzir flicker, distorção, tremor de câmera e intensidade sonora.
- Pistas essenciais não dependem apenas de cor ou audição.
- Remapeamento de controles e sensibilidade ajustável.
- Menu de pausa funcional em todas as áreas seguras.

## 9. Segurança das interações meta
Toda distorção meta acontece dentro da janela do jogo. Não alterar arquivos pessoais, não simular desinstalação, não acessar câmera/microfone sem consentimento explícito e não enviar dados do jogador.

## 10. Critérios globais de QA
- Nenhum softlock ao morrer, recarregar ou pular cutscene.
- Todas as portas obrigatórias têm pista e feedback.
- Salvar e carregar preserva flags e inventário.
- Áudio e efeitos visuais têm alternativas de acessibilidade.
- Nenhuma entidade bloqueia indefinidamente o progresso.
