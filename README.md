# MikiDraw

Editor de desenho vetorial open-source (Rust + egui), feito em cima do
[TraceDraw](README-TraceDraw.md). Abre e salva `.cdr`, usa o formato próprio
`.mdraw` (arquivos `.tdraw` antigos ainda abrem) e exporta para vários formatos.

## Baixar pronto (Windows)

Pegue o instalador (`-setup.exe`) ou o `.zip` portátil na aba
[Releases](https://github.com/mikichocotone/MikiDraw/releases), instale (ou extraia) e abra o
`MikiDraw.exe`. Não precisa compilar.

## Compilar

- **Windows:** instale o [Rust](https://rustup.rs) e rode `cargo build -p tracedraw --release`.
  O executável fica em `target/release/tracedraw.exe`.
- **Linux:** rode `./compilar-linux.sh` (instala as dependências, compila e instala em `~/.local`).

## Licença e créditos

Dupla licença MIT / Apache-2.0 (veja `LICENSE-MIT` e `LICENSE-APACHE`).
Baseado no TraceDraw: veja `ATTRIBUTION.md`, `README-TraceDraw.md` e `CLEANROOM.md`.

MikiDraw é mantido por [Miki Chocotone](https://github.com/mikichocotone), com o Claude (Anthropic) como coautor.

## Agradecimento

Boa parte deste projeto foi escrita em parceria com o [Claude](https://claude.ai), o
assistente de IA da [Anthropic](https://www.anthropic.com), usando o Claude Code.
Obrigado à Anthropic por criar uma ferramenta que ajuda a transformar ideias em
software de verdade. O Claude aparece como coautor nos commits
(`Co-Authored-By`). Este é um projeto independente: não é afiliado nem endossado
pela Anthropic.
