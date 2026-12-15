# Sistemas técnicos — índice

## Documentos de design criados
- [Especificação compartilhada](ESPECIFICACAO_COMPARTILHADA.md): flags, Integridade Digital, IA, cutscenes, save, áudio, acessibilidade e segurança.
- [Sistema de batalhas por turnos](SISTEMA_DE_BATALHAS_POR_TURNOS.md): confrontos exclusivos de chefes em arenas 2D.
- [Catálogo de inimigos e encontros](CATALOGO_DE_INIMIGOS_E_ENCONTROS.md): dois inimigos comuns e um chefe por capítulo, com territórios, padrões, avisos e contrajogos exclusivos.
- [Matriz de áudio e assets](MATRIZ_DE_AUDIO_E_ASSETS.md): necessidades por capítulo, mixagem e convenção de nomes.

## Documentos técnicos existentes na raiz
Mantidos no local original para preservar histórico e links:
- [CUTSCENE_SYSTEM.md](../../CUTSCENE_SYSTEM.md)
- [AUDIO_DESIGN.md](../../AUDIO_DESIGN.md)
- [UI_UX.md](../../UI_UX.md)
- [SAVE_SYSTEM.md](../../SAVE_SYSTEM.md)
- [LEVEL_DESIGN.md](../../LEVEL_DESIGN.md)

## Sistemas a detalhar na etapa de implementação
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
- Cada capítulo configura seus eventos sem reimplementar o sistema central.
- Distinguir proposta, protótipo, implementação e teste validado.
- Microfone não é requisito. Se futuramente houver recurso opcional, exigir consentimento explícito e não gravar/transmitir áudio sem autorização.
- Efeitos meta permanecem dentro do jogo; não alterar arquivos pessoais nem simular ações reais fora do jogo.
