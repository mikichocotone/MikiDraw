# Identidade visual do MikiDraw

## O símbolo
Um "M" desenhado em um único traço contínuo, com as pontas arredondadas, como
se tivesse sido feito à mão livre com uma ferramenta de curva. Sem enfeite,
sem ponto, sem cor.

## Cores
| Uso | Cor |
|---|---|
| Preto (fundo do ícone e da tela de carregamento) | `#000000` |
| Branco (o "M" e o nome) | `#FFFFFF` |
| Cinza do texto secundário | `#9A9A9A` |
| Cinza do rodapé e da versão | `#5E5E5E` |

Só preto e branco. Nunca colorir o símbolo.

## Tipografia
O nome vai em **Segoe UI**: "Miki" em Bold e "Draw" em Light, os dois em
branco (ou preto sobre fundo claro), sem espaço entre eles.

## Arquivos
- `MikiDraw.ico` – ícone do Windows (16 a 256 px).
- `icone-app.svg` – ícone do app: quadrado preto arredondado com o "M" branco.
- `simbolo-branco.svg` / `simbolo-preto.svg` – só o "M", sem fundo.
- `png/icone-app-preto-1024.png`, `png/icone-app-preto-256.png` – ícone em PNG.
- `png/icone-app-branco-1024.png` – ícone invertido, pra fundo escuro.
- `png/simbolo-*-transparente-1024.png` – o "M" sem fundo.
- `png/logo-horizontal-*.png` – símbolo + nome lado a lado
  (fundo preto, fundo branco e branco transparente).

## Como usar
- Sobre fundo escuro: ícone preto ou símbolo branco.
- Sobre fundo claro: símbolo preto ou ícone invertido.
- Deixe ao redor do logo uma margem de pelo menos a espessura de uma perna do "M".
- Não gire, não estique e não aplique sombra, brilho ou gradiente.
- Menor tamanho do ícone: 16 px. Do logo horizontal: 120 px de largura.

## No programa
Os mesmos ícones estão em `tracedraw-main/assets/icon/`. A tela de carregamento
e a de abertura usam preto puro, o "M" branco e uma linha fina branca de
progresso (`apps/tracedraw/src/ui/brand.rs`).
