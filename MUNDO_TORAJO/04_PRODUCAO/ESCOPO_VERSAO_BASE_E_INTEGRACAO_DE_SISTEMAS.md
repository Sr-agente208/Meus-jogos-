# Escopo da versão base e integração dos sistemas

**Projeto:** ALGORTHOMUS.EXE  
**Engine:** Godot 4.x / GDScript  
**Versão atual:** jogo base simples, 2D, pixel art  
**Responsável pela implementação:** Muse  
**Status deste documento:** especificação de produção; não comprova implementação ou testes.

## 1. Decisão de escopo

A entrega atual é a versão original simples do jogo. O remake será uma etapa futura, separada.

### Dentro da versão base
- Jogo integralmente 2D, com arte em pixel art.
- Exploração top-down, mapas e colisões simples.
- Interações com objetos, terminais, portas e personagens.
- Inventário enxuto para itens realmente usados na progressão.
- Diário para registros, pistas e coletáveis.
- Flags de progresso para puzzles, eventos e capítulos.
- Salvamento e checkpoints confiáveis.
- Encontros comuns no mapa e batalhas de chefes por turnos.
- Menus e HUD legíveis, sem excesso de efeitos.
- Controles por teclado e gamepad; toque quando fizer parte da plataforma-alvo.
- Alternativas visuais/textuais para informações importantes transmitidas por áudio.

### Fora do escopo da versão base
- Remake visual ou reconstrução de cenários em alta fidelidade.
- Modelos 3D, iluminação avançada ou shaders complexos como requisito.
- Animações longas e cinematográficas que não sejam necessárias à compreensão.
- Sistemas grandes de crafting, árvore de habilidades ou economia sem função narrativa/gameplay definida.
- Refatorações cosméticas que atrasem a campanha jogável.

## 2. Preparação para um remake futuro

A versão base deve ser simples, mas organizada para evoluir sem ser descartada.

- Separar dados de capítulos, diálogos, itens, inimigos e encontros sempre que isso reduzir dependências.
- Manter cenas e scripts com responsabilidades claras.
- Evitar referências rígidas entre capítulos; usar identificadores/flags documentados.
- Manter sprites, tilesets, fontes, áudio e interface em pastas organizadas.
- Preferir configurações reutilizáveis para resolução, escala e animação.
- Não criar abstrações complexas antes de existir uma necessidade concreta.

**Regra:** preparar pontos de extensão é permitido; implementar agora recursos exclusivos do remake não é prioridade.

## 3. Ordem de integração dos sistemas

A ordem abaixo reduz retrabalho e dependências quebradas:

1. **Exploração e movimento:** jogador, câmera, colisões, transições e limites das áreas.
2. **Interação:** um padrão comum para examinar, conversar, ativar, abrir e coletar.
3. **Itens e inventário:** coleta, consulta, uso e consumo de itens-chave.
4. **Diário e coletáveis:** registros encontrados, leitura e estado de descoberta.
5. **Flags de progresso:** estado de puzzles, portas, eventos, chefes e capítulos.
6. **Salvamento e checkpoints:** persistir posição segura, inventário, diário e flags.
7. **Encontros e batalhas:** iniciar/encerrar encontro, resultado, recompensa/flag e retorno ao mapa.
8. **Menus e acessibilidade:** seleção de capítulo/perfil, configurações e navegação por teclado/gamepad.
9. **Integração de capítulo:** ligar áreas, diálogos, puzzles, inimigos e chefe usando os sistemas anteriores.

## 4. Contratos mínimos entre sistemas

| Sistema | Deve fornecer | Não deve assumir |
|---|---|---|
| Exploração | posição, área atual, transições | regras narrativas de cada capítulo |
| Interação | alvo, ação e resultado | inventário específico ou flags internas de outro sistema |
| Inventário | adicionar, consultar, usar/remover item | desbloqueio automático de toda a história |
| Diário | registrar e listar entradas | que o jogador coletou algo sem evento confirmado |
| Flags | consultar/alterar estados nomeados | lógica visual ou apresentação de interface |
| Save/checkpoint | gravar e restaurar estado validado | salvar estados temporários de animação |
| Batalha | resultado, estado final e eventos relevantes | controlar diretamente a exploração inteira |
| Interface | apresentar estado e receber comandos | ser a fonte principal dos dados do jogo |

Os nomes concretos de classes, autoloads e recursos devem seguir a estrutura que Muse encontrar no projeto Godot. Este documento define responsabilidades, não obriga uma arquitetura específica.

## 5. Regras de persistência

- Salvar apenas estados necessários para retomar a campanha corretamente.
- Itens-chave, registros coletados, puzzles resolvidos, portas liberadas e capítulos desbloqueados precisam sobreviver ao carregamento.
- Checkpoints devem restaurar o jogador em local seguro e evitar repetir eventos irreversíveis.
- Um replay de capítulo não pode sobrescrever o save principal sem confirmação explícita.
- Dados ausentes ou inválidos devem gerar recuperação segura, sem travar a campanha.
- Testar save/load após cada integração relevante, não apenas no final.

## 6. Critérios de aceite da integração

- O jogador consegue explorar e interagir sem softlocks.
- Itens coletados aparecem corretamente no inventário e persistem quando necessário.
- Registros aparecem no diário apenas depois de coletados.
- Puzzles e eventos atualizam flags consistentes.
- Portas e rotas respeitam as flags.
- Save/load restaura o estado esperado sem duplicar itens ou coletáveis.
- Checkpoints não prendem o jogador em áreas perigosas ou incompletas.
- Batalhas iniciam e terminam sem perder o estado da exploração.
- Teclado e gamepad conseguem navegar pelas funções essenciais.
- Toda informação essencial de áudio possui alternativa visual ou textual.
- Todos os assets permanecem em pixel art 2D.

## 7. Fora de escopo: não confundir documento com entrega

A criação desta especificação não significa que os sistemas estejam implementados. Muse deve atualizar o Roadmap apenas após verificar o código e testar o comportamento no Godot. Problemas encontrados devem ser registrados como pendências reais.

## 8. Futuro remake — lista separada

Quando a versão base estiver completa e validada, uma etapa futura poderá avaliar:
- revisão de resolução e escala;
- novas animações em pixel art mais elaboradas ou uma direção visual revisada;
- cenários com mais detalhes;
- efeitos visuais e transições aprimorados;
- revisão de interface e apresentação cinematográfica;
- melhorias de áudio e acessibilidade.

Esses itens não são requisitos para concluir a versão base. A história dos quatro capítulos e a identidade central do jogo devem ser preservadas.
