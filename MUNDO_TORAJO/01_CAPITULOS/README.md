# Capítulos — Algorithomus

A campanha possui quatro capítulos, com pastas próprias para narrativa, mapas, puzzles, cutscenes, entidades, áudio, assets e scripts.

| Ordem | Título | Documento de produção |
|---|---|---|
| 01 | O Primeiro Contato | [Plano completo](CAPITULO_01_O_PRIMEIRO_CONTATO/PLANO_DE_PRODUCAO.md) |
| 02 | Ecos de Verade | [Plano completo](CAPITULO_02_ECOS_DE_VERADE/PLANO_DE_PRODUCAO.md) |
| 03 | O Despertar Azul | [Plano completo](CAPITULO_03_O_DESPERTAR_AZUL/PLANO_DE_PRODUCAO.md) |
| 04 | O Eco Azul | [Plano completo](CAPITULO_04_O_ECO_AZUL/PLANO_DE_PRODUCAO.md) |

## Conteúdo dos planos
Cada plano contém objetivo e duração-alvo, fluxo de áreas, mapa esquemático, objetivos do jogador, puzzles e soluções, entidade proposta, cutscenes, plano de áudio, lista de assets, flags e checkpoints, além de critérios de conclusão.

## Organização interna para implementação
```text
CAPITULO_XX_NOME/
├── README.md
├── PLANO_DE_PRODUCAO.md
├── narrativa/
├── mapas/
├── cenas/
├── cutscenes/
├── puzzles/
├── entidades/
├── audio/
├── assets/
└── scripts/
```
As pastas de implementação devem receber arquivos reais quando a engine for definida; não criar placeholders vazios que pareçam conteúdo pronto.

## Regras de continuidade
- Manter a ordem e os títulos definidos.
- Registrar alterações narrativas em `02_LORE/LORE_E_CONTINUIDADE.md`.
- Sistemas comuns ficam em `03_SISTEMAS`.
- ZERAL permanece apenas como pista pós-créditos para a sequência.
