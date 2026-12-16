# Seleção de capítulo e perfil de sinal

**Projeto:** ALGORTHOMUS.EXE  
**Status:** especificação aprovada para implementação; ainda não implementada/testada no Godot.  
**Responsável pela implementação:** Muse.  
**Direção visual:** interface inteiramente 2D em pixel art.

## 1. Objetivo

Adicionar ao menu uma opção para o jogador escolher primeiro o capítulo e, depois, o nível de desafio. Os nomes das dificuldades fazem parte da linguagem tecnológica/narrativa do jogo; não usar literalmente "Fácil", "Normal" ou "Difícil" como títulos dos botões.

## 2. Fluxo de navegação

1. No menu principal, o jogador escolhe **Iniciar** ou **Continuar**.
2. **Continuar** carrega o save principal sem pedir capítulo ou perfil novamente.
3. **Iniciar** abre a tela **Selecionar capítulo**.
4. O jogador escolhe um capítulo já desbloqueado.
5. A tela seguinte abre **Definir estabilidade do sinal**, com os três perfis de desafio.
6. Ao confirmar, mostrar uma tela curta de resumo: capítulo, perfil escolhido e aviso de que a sessão começará do início daquele capítulo.
7. Confirmar inicia a sessão; voltar retorna à seleção de capítulo, preservando a escolha anterior.

A seleção de capítulo deve ser acessível por teclado, controle físico e touch. Não exigir mouse.

## 3. Capítulos selecionáveis

| Capítulo | Nome | Estado inicial |
|---|---|---|
| 01 | O Primeiro Contato | Desbloqueado desde o início |
| 02 | Ecos de Verade | Bloqueado até concluir o Capítulo 1 |
| 03 | O Despertar Azul | Bloqueado até concluir o Capítulo 2 |
| 04 | O Eco Azul | Bloqueado até concluir o Capítulo 3 |

- Mostrar os quatro capítulos na lista para deixar clara a estrutura da campanha.
- Capítulos bloqueados continuam visíveis, mas não podem ser confirmados.
- Usar indicação textual além de cor/ícone: **SINAL NÃO REGISTRADO** para bloqueado e **SINAL REGISTRADO** para desbloqueado.
- A conclusão de cada capítulo desbloqueia o próximo. Não desbloquear o capítulo seguinte apenas por entrar nele.
- A seleção de capítulo não pode revelar spoilers em descrições, imagens ou nomes de áreas ainda não descobertas.
- Se o jogador ainda não tiver concluído a campanha, a seleção deve respeitar os desbloqueios já gravados no save.

## 4. Perfis de sinal (dificuldade)

Os três perfis devem aparecer nesta ordem. Os títulos são os nomes principais; a explicação curta ajuda o jogador a entender o impacto antes de confirmar.

### SINAL ESTÁVEL

*Uma conexão assistida, com mais margem para recuperação.*

- Menor dano recebido e maior tolerância a erros.
- Ameaças dão mais tempo para o jogador compreender seus padrões.
- Pistas e orientações contextuais são mais presentes.
- Checkpoints e recuperação são mais generosos.
- Puzzles mantêm suas soluções e lógica; o jogo pode oferecer pistas adicionais, mas não os resolve automaticamente.

### SINAL OSCILANTE

*Uma conexão equilibrada, como a experiência de referência.*

- Balanceamento padrão planejado para a campanha.
- Dano, pressão das ameaças, recursos e pistas seguem a intenção original de cada capítulo.
- É o perfil recomendado para a primeira experiência.

### SINAL CRÍTICO

*Uma conexão instável, com menos margem para erro.*

- Dano recebido e pressão das ameaças aumentam de forma moderada e testada.
- Inimigos podem ser mais persistentes e combinar padrões adicionais já ensinados ao jogador.
- Recursos de recuperação são menos abundantes.
- Pistas contextuais são mais discretas, mas as informações obrigatórias continuam disponíveis.
- Puzzles não ganham soluções arbitrárias nem exigências de reflexo.

## 5. Regras de equilíbrio que valem para os três perfis

- Os três perfis preservam a história, áreas, itens obrigatórios, chefes, fases, diálogos e finais.
- Nenhum perfil pode criar softlock ou exigir tentativa e erro sem pista.
- Todos os ataques de chefes continuam claramente telegrafados.
- O jogador mantém tempo suficiente para ler e escolher ANALISAR, AÇÃO, DEFENDER ou SINCRONIZAR; não usar limite de tempo como dificuldade.
- Não criar eventos de susto exclusivos que prejudiquem acessibilidade.
- Não exigir microfone, câmera, vibração, sensores ou qualquer dado do dispositivo.
- A diferença deve vir de parâmetros de gameplay e apoio, não de remover conteúdo narrativo.
- O perfil escolhido deve afetar exploração, encontros comuns, puzzles assistidos, chefes, dano, recursos e checkpoints de maneira coerente.
- Muse deve ajustar valores após testes; não fixar multiplicadores arbitrários antes de medir o equilíbrio.

## 6. Persistência e segurança do progresso

- Guardar o perfil escolhido no save da sessão/campanha.
- Exibir o perfil atual no resumo do save e na tela de pausa, sem ocupar espaço constante no HUD.
- **Continuar** retoma capítulo, checkpoint e perfil atuais sem abrir novamente a seleção.
- Uma sessão iniciada pela seleção de capítulo deve usar slot/ramo de replay separado do save principal, para não apagar nem sobrescrever o progresso da campanha em andamento.
- Ao iniciar replay de capítulo, começar na introdução daquele capítulo, não no checkpoint antigo.
- A conclusão do replay não deve duplicar desbloqueios, recompensas únicas, cutscenes ou flags do save principal.
- Se o jogador mudar o perfil, a mudança vale para uma nova sessão iniciada pela seleção; não alterar silenciosamente a dificuldade de um save em andamento.
- Se futuramente houver opção de alterar perfil durante a campanha, mostrar confirmação e registrar a alteração no save.

## 7. Interface e direção visual

- Layout limpo, com cartões ou painéis pixel art, foco visível e textos curtos.
- A tela de capítulos pode usar miniaturas/pôsteres pixel art correspondentes, quando disponíveis; não criar arte vetorial ou render 3D.
- Capítulo bloqueado deve ter estado legível e não parecer selecionável.
- Os perfis podem usar uma representação de sinal com três estados, sempre acompanhada de nome e descrição textual.
- Evitar depender apenas de azul, amarelo ou vermelho para diferenciar estados.
- Animações curtas e discretas; efeitos de glitch não podem atrapalhar leitura.
- Botões: **CONFIRMAR**, **VOLTAR** e, quando aplicável, **CONTINUAR**.
- A seleção precisa funcionar em resolução de PC e telas móveis, em retrato e paisagem, sem texto cortado.

## 8. Controles

- Teclado: setas/WASD para navegar, Enter para confirmar, Esc para voltar.
- Gamepad: direcional/analógico para navegar, A para confirmar, B para voltar.
- Touch: tocar diretamente no capítulo ou perfil e em confirmar/voltar.
- Foco selecionado deve ser visível.
- Trocar entre teclado, gamepad e touch não pode perder a seleção atual nem deixar entradas presas.

## 9. IDs e localização

Usar chaves estáveis de localização, mantendo português brasileiro como idioma-base:

\`\`\`text
menu.chapter_select.title
menu.chapter_select.chapter_01
menu.chapter_select.chapter_02
menu.chapter_select.chapter_03
menu.chapter_select.chapter_04
menu.chapter_select.locked
menu.chapter_select.unlocked
menu.signal_profile.title
menu.signal_profile.stable.title
menu.signal_profile.stable.description
menu.signal_profile.oscillating.title
menu.signal_profile.oscillating.description
menu.signal_profile.critical.title
menu.signal_profile.critical.description
menu.selection.confirm
menu.selection.back
menu.selection.replay_warning
\`\`\`

Os identificadores técnicos de capítulo e de perfil não devem depender do texto traduzido. Sugestão de IDs internos: \`stable\`, \`oscillating\`, \`critical\`.

## 10. Critérios de aceite

- [ ] Menu principal oferece Iniciar e Continuar.
- [ ] Iniciar abre seleção de capítulo antes da seleção do perfil.
- [ ] Capítulo 1 começa desbloqueado; os demais liberam somente ao concluir o capítulo anterior.
- [ ] Capítulos bloqueados são visíveis, identificados e não selecionáveis.
- [ ] Escolher capítulo abre a tela dos três perfis com nome e explicação.
- [ ] Nenhum botão exibe Fácil/Normal/Difícil como nome principal.
- [ ] Sinal Estável, Sinal Oscilante e Sinal Crítico alteram os parâmetros previstos e são distinguíveis em jogo.
- [ ] Os três perfis preservam todos os conteúdos narrativos e a lógica dos puzzles.
- [ ] Chefes mantêm ataques telegrafados e tempo suficiente de decisão nos três perfis.
- [ ] Continuar retoma o save e o perfil sem reiniciar a seleção.
- [ ] Replay de capítulo não sobrescreve o save principal.
- [ ] Teclado, gamepad e touch navegam nas duas telas.
- [ ] UI é legível em retrato e paisagem e segue pixel art 2D.
- [ ] Testes cobrem desbloqueio, bloqueio, replay, save/load e troca de perfil em uma nova sessão.

**Regra de status:** esta especificação está pronta para implementação. Não marcar como implementada ou testada até existir no projeto Godot e passar pelos critérios acima.
