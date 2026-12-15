# Sistemas técnicos — índice

Esta pasta é o destino planejado para documentação técnica compartilhada. Os arquivos abaixo já existem na raiz do repositório e foram mantidos para não quebrar links ou apagar histórico.

## Documentos existentes na raiz

| Arquivo | Conteúdo |
|---|---|
| [CUTSCENE_SYSTEM.md](../../CUTSCENE_SYSTEM.md) | Estrutura, gatilhos, câmera, diálogos, flags e QA de cutscenes |
| [AUDIO_DESIGN.md](../../AUDIO_DESIGN.md) | Categorias de áudio, transições, silêncio, acessibilidade e eventos sonoros |
| [UI_UX.md](../../UI_UX.md) | HUD, menus, inventário, configurações e acessibilidade |
| [SAVE_SYSTEM.md](../../SAVE_SYSTEM.md) | Slots, autosave, checkpoints, validação e backup |
| [LEVEL_DESIGN.md](../../LEVEL_DESIGN.md) | Estrutura de áreas, navegação, ritmo, mapas e checkpoints |

## Sistemas planejados para documentação própria

- Gameplay e interação.
- Inventário e itens.
- Puzzles e gerenciamento de flags.
- IA de entidades.
- Corrupção e Integridade Digital.
- Sanidade Algorítmica.
- Diálogos e localização.
- Gerenciamento de capítulos e checkpoints.
- Acessibilidade e configurações.

## Regras de arquitetura

- Sistemas compartilhados não devem ser duplicados por capítulo.
- Cada capítulo pode configurar seus eventos sem reimplementar o sistema central.
- A documentação deve distinguir proposta, protótipo e implementação validada.
- Ao migrar um documento da raiz para esta pasta, atualizar todos os links antes de remover a versão antiga.
- Microfone, se algum dia existir como recurso opcional, deve ser explicitamente consentido, configurável e não gravar nem transmitir áudio sem autorização clara.
- Efeitos meta devem permanecer dentro do jogo; não alterar arquivos pessoais, sistema operacional ou simular ações reais fora do jogo.
