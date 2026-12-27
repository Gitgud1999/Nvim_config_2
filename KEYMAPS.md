# Neovim Keymaps

Leader is `Space`. Keys are normal mode unless noted. Press `q` to close the popup.

## General

| Key                      | Action                                   |
|--------------------------|------------------------------------------|
| `Space ?`                | Show this cheat sheet                    |
| `Space h`                | Clear search highlight                   |
| `Ctrl-h / j / k / l`     | Move between splits and tmux panes       |

## Find and files

| Key                      | Action                                   |
|--------------------------|------------------------------------------|
| `Ctrl-p`                 | Find files                               |
| `Space fg`               | Search text in project                   |
| `Space Space`            | Recent files                             |
| `Ctrl-n`                 | File tree                                |
| `Space bf`               | Open buffers (float)                     |

## Code (needs a language server)

| Key                      | Action                                   |
|--------------------------|------------------------------------------|
| `K`                      | Hover docs                               |
| `gh`                     | Hover docs (Lspsaga)                     |
| `gd`                     | Peek definition                          |
| `gD`                     | Go to definition (Lspsaga)               |
| `Space cd`               | Go to definition                         |
| `Space cr`               | Find references                          |
| `Space ca`               | Code action                              |
| `ga`                     | Code action (Lspsaga)                    |
| `Space rn`               | Rename symbol                            |

## Format

| Key                      | Action                                   |
|--------------------------|------------------------------------------|
| `Space fm`               | Format file (black + isort for Python)   |

## Run tests

| Key                      | Action                                   |
|--------------------------|------------------------------------------|
| `Space rt`               | Test nearest                             |
| `Space rf`               | Test file                                |
| `Space rs`               | Test whole suite                         |
| `Space rl`               | Rerun last test                          |
| `Space rv`               | Jump to last test                        |

## Debug

| Key                      | Action                                   |
|--------------------------|------------------------------------------|
| `Space dt`               | Toggle breakpoint                        |
| `Space dC`               | Conditional breakpoint                   |
| `Space dL`               | Log point                                |
| `Space dc`               | Start / continue                         |
| `Space do`               | Step over                                |
| `Space di`               | Step into                                |
| `Space dO`               | Step out                                 |
| `Space dl`               | Run last                                 |
| `Space du`               | Toggle debug UI                          |
| `Space dr`               | Open REPL                                |
| `Space dh`               | Hover value                              |
| `Space dp`               | Preview value                            |
| `Space df`               | Stack frames                             |
| `Space ds`               | Variable scopes                          |

## Git

| Key                      | Action                                   |
|--------------------------|------------------------------------------|
| `Space gd`               | Open Diffview                            |
| `Space gh`               | File history                             |
| `Space gp`               | Preview hunk                             |
| `Space gt`               | Toggle line blame                        |

## Terminal

| Key                      | Action                                   |
|--------------------------|------------------------------------------|
| `Alt-t`                  | Toggle terminal                          |
| `Alt-1 / 2 / 3`          | Toggle terminal 1 / 2 / 3                |
| `Space TT`               | Terminal below                           |
| `Space Tv`               | Terminal on the side                     |
| `Space Tf`               | Floating terminal                        |
| `Esc Esc`                | Leave terminal mode (inside terminal)    |

## Themes

| Key                      | Action                                   |
|--------------------------|------------------------------------------|
| `Space tn`               | Random theme                             |
| `Space tN`               | Nord (default)                           |
| `Space to`               | OneDark                                  |
| `Space tc`               | Catppuccin                               |
| `Space te`               | Everforest                               |
| `Space tf`               | Nightfox (carbonfox)                     |
| `Space tk`               | Kanagawa                                 |
| `Space td`               | Cyberdream                               |
| `Space tb`               | Cobalt                                   |
| `Space tt`               | TokyoNight                               |
| `Space tr`               | Rose Pine                                |
| `Space tg`               | Gruvbox                                  |

## Data

| Key                      | Action                                   |
|--------------------------|------------------------------------------|
| `Space vd`               | Open CSV / TSV / XLSX in VisiData        |

## Completion menu (insert mode)

| Key                      | Action                                   |
|--------------------------|------------------------------------------|
| `Ctrl-Space`             | Open menu                                |
| `Tab / Shift-Tab`        | Next / previous item, or jump in snippet |
| `Enter`                  | Accept                                   |
| `Ctrl-e`                 | Cancel                                   |
| `Ctrl-b / Ctrl-f`        | Scroll docs up / down                    |

## Useful Neovim built-ins

| Key                      | Action                                   |
|--------------------------|------------------------------------------|
| `grn / grr / gra`        | Rename / references / code action        |
| `[d / ]d`                | Previous / next diagnostic               |
| `gcc`                    | Comment line (gc on a selection)         |

## Commands

| Key                      | Action                                   |
|--------------------------|------------------------------------------|
| `:MarkdownPreviewToggle` | Markdown preview in browser              |
| `:SwaggerPreviewToggle`  | API preview in browser                   |
| `:DiffviewClose`         | Close Diffview                           |
| `:Git`                   | Fugitive git status                      |
| `:Lazy / :Mason`         | Manage plugins / language tools          |
| `:Telescope keymaps`     | Search every keymap                      |
