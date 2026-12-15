# Protótipo Web legado — ALGORTHOMUS.EXE

Protótipo inicial do Capítulo 1, feito com **HTML, CSS e JavaScript puro**. Foi preservado como referência de mecânicas; a implementação oficial do jogo agora é **Godot 4.x, integralmente 2D**. Não apagar este material sem autorização.

## Direção 2D
A exploração deste protótipo usa visão top-down. A versão final continuará 2D, com sprites, animações, tilesets, iluminação e efeitos também em 2D. Não haverá modelos ou cenários 3D.

## Como executar
1. Abra `index.html` em um navegador moderno.
2. Use **WASD** ou as **setas** para se mover.
3. Aproxime-se do terminal e pressione **E**.
4. Digite a sequência **208** para restaurar a energia.
5. Colete os dois registros e atravesse a porta.
6. Pressione **R** para reiniciar a demonstração.

## O que já funciona
- Movimento com colisão nas paredes.
- Terminal com pequeno desafio de sequência.
- Dois registros coletáveis.
- Entidade que passa a perseguir o jogador após a energia voltar.
- Medidor de Integridade Digital e retorno ao ponto inicial quando chega a zero.
- Porta bloqueada até concluir os objetivos.
- Tela de conclusão do protótipo.

## Limites desta versão
- Protótipo 2D de exploração, não representa a qualidade visual final.
- Sem áudio, salvamento, arte final ou suporte a controle.
- O progresso é reiniciado ao atualizar a página.
- A entidade e o mapa usam formas geométricas provisórias.

## Documentos de produção
- [Plano de implementação](PLANO_DE_IMPLEMENTACAO.md) — etapas técnicas e critérios de aceite.
- [Especificação de controles mobile](ESPECIFICACAO_CONTROLES_MOBILE.md) — proposta de direcional virtual e interação touch.
- [Roteiro da cutscene de abertura](../01_CAPITULOS/CAPITULO_01_O_PRIMEIRO_CONTATO/ROTEIRO_CUTSCENE_ABERTURA.md) — storyboard 2D do início do Capítulo 1.

**Atenção:** os três documentos acima são especificações/planejamento. Eles não significam que esses recursos já estejam implementados.

## Situação atual
Este protótipo não é mais a implementação principal. Consulte [Projeto principal Godot 2D](../06_JOGO_GODOT/README.md) e [Diretriz técnica Godot](../00_GDD/DIRETRIZ_TECNICA_GODOT.md). Use este código apenas para consultar ou comparar mecânicas durante a migração.
