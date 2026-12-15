# MUNDO TORAJO — ALGORTHOMUS.EXE

Projeto de jogo de terror psicológico e tecnológico ambientado em uma interpretação de fã do universo Mundo Torajo.

> **Estado do projeto:** documentação e pré-produção. Os documentos descrevem conceitos e planos; não significam que exista uma build jogável ou que todos os sistemas estejam implementados.

## Comece por aqui

1. [Visão geral e GDD](00_GDD/RESUMO_GERAL.md)
2. [Lore e continuidade](02_LORE/LORE_E_CONTINUIDADE.md)
3. [Capítulos](01_CAPITULOS/README.md)
4. [Sistemas técnicos](03_SISTEMAS/README.md)
5. [Plano de produção](04_PRODUCAO/ROADMAP.md)

## Estrutura

```text
MUNDO_TORAJO/
├── README.md
├── 00_GDD/
│   └── RESUMO_GERAL.md
├── 01_CAPITULOS/
│   ├── README.md
│   ├── CAPITULO_01_O_PRIMEIRO_CONTATO/
│   ├── CAPITULO_02_ECOS_DE_VERADE/
│   ├── CAPITULO_03_O_DESPERTAR_AZUL/
│   └── CAPITULO_04_O_ECO_AZUL/
├── 02_LORE/
│   └── LORE_E_CONTINUIDADE.md
├── 03_SISTEMAS/
│   └── README.md
└── 04_PRODUCAO/
    └── ROADMAP.md
```

## Convenções

- Documentação em Markdown (`.md`).
- Código-fonte em pastas próprias por tecnologia/engine, quando a implementação começar.
- Assets separados por tipo: modelos, texturas, imagens, áudio e fontes.
- Cada capítulo mantém seus próprios mapas, cenas, puzzles, entidades, cutscenes e áudio.
- Sistemas compartilhados ficam em `03_SISTEMAS`; os documentos técnicos antigos na raiz são mantidos como referências até uma migração revisada.
- Não registrar como cânone oficial informações que sejam teorias, material de fã ou criações originais deste projeto.
