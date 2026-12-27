# Neovim Config

Lazy.nvim-based Neovim configuration. Modular plugin setup, LSP with Mason, DAP debugging, and 11 themes (Nord by default).

## Requirements

- Neovim 0.11 or newer
- `git`, `curl`, `tar` and a C compiler (`gcc`) for plugins and Treesitter parsers
- Node.js and `npm` for several language servers and the Swagger preview
- Python 3 with `venv` for black, isort and debugpy
- `ripgrep` for project text search
- Optional: `rustup` (Rust), `tmux` (pane navigation, tests), VisiData (CSV files; its path is set in `visidata.lua`)

On Windows, use WSL.

## Install

1. Put this folder at `~/.config/nvim` (back up any existing one first).
2. Run `nvim`. Plugins and language servers install on first start.
3. Install the Python tools: `:MasonInstall black isort debugpy`
4. For Rust: `rustup component add rust-analyzer rust-src`

## Structure

```
~/.config/nvim/
├── init.lua              # Entry point — bootstraps lazy.nvim
├── lua/
│   ├── vim-options.lua   # Core editor settings + keymaps
│   ├── plugins.lua       # Plugin spec loader (delegates to plugins/)
│   └── plugins/          # One file per plugin or plugin group
│       ├── alpha.lua           # Dashboard (start screen)
│       ├── completions.lua     # nvim-cmp + sources + snippets
│       ├── context.lua         # Treesitter context (sticky scroll)
│       ├── debugg.lua          # nvim-dap + dap-ui + dap-python
│       ├── diff.lua            # Diffview (git diffs)
│       ├── fidget.lua          # LSP progress indicator
│       ├── git-stuff.lua       # vim-fugitive + gitsigns
│       ├── indent-bkl.lua      # Indent blankline guides
│       ├── lsp-config.lua      # Mason + lspconfig (auto-install servers)
│       ├── lspsage.lua         # Lspsaga (enhanced LSP UI)
│       ├── lualine.lua         # Status line
│       ├── markdown.lua        # Markdown preview
│       ├── neo-tree.lua        # File explorer sidebar
│       ├── noice.lua           # Enhanced cmdline + messages
│       ├── none-ls.lua         # Python formatters (isort, black)
│       ├── notify.lua          # Notification system
│       ├── nvim-tmux-navigation.lua  # Seamless tmux pane navigation
│       ├── swagger-preview.lua # Swagger/OpenAPI preview
│       ├── telescope.lua       # Fuzzy finder
│       ├── themes.lua          # 11 themes + randomizer + keymaps
│       ├── todo-comments.lua   # Highlight TODO/FIXME/HACK comments
│       ├── toggleterm.lua      # Terminal toggle + numbered terminals
│       ├── treesitter.lua      # Syntax highlighting + indentation
│       ├── visidata.lua        # Open CSV/TSV/XLSX in VisiData
│       ├── vim-test.lua        # Test runner
│       └── which-key.lua       # Keybinding hints
├── KEYMAPS.md            # Full keymap cheat sheet (<leader>?)
├── lazy-lock.json        # Plugin version lockfile
└── README.md
```

## LSP Servers (auto-installed via Mason)

| Language | Server |
|----------|--------|
| TypeScript/JS | ts_ls |
| HTML | html |
| Lua | lua_ls |
| C/C++ | clangd |
| Python | pyright |
| Rust | rust_analyzer (from rustup, not Mason) |
| Julia | julials |
| Bash | bashls |
| YAML | yamlls |
| JSON | jsonls |
| Verilog | verible |

## Themes (11 dark themes, starts with Nord)

| Theme | Keymap | Variant |
|-------|--------|---------|
| Nord | `<leader>tN` | — |
| OneDark | `<leader>to` | darker |
| Catppuccin | `<leader>tc` | mocha |
| Everforest | `<leader>te` | hard |
| Nightfox (carbonfox) | `<leader>tf` | — |
| Kanagawa | `<leader>tk` | wave |
| Cyberdream | `<leader>td` | — |
| Cobalt | `<leader>tb` | — |
| TokyoNight | `<leader>tt` | storm |
| Rose Pine | `<leader>tr` | moon |
| Gruvbox | `<leader>tg` | hard |

- `<leader>tn` — pick a random theme
- Nord loads on every startup, to match kitty and tmux

## Keymaps

Full list: [KEYMAPS.md](KEYMAPS.md), or press `<leader>?` inside Neovim. Main ones:

| Key | Action |
|-----|--------|
| `<Space>` | Leader key |
| `<C-n>` | Neo-tree file explorer |
| `<C-p>` | Telescope find files |
| `<leader>fg` | Telescope live grep |
| `<C-h/j/k/l>` | Navigate between splits (and tmux panes) |
| `<leader>h` | Clear search highlight |
| `gd` / `gD` | Peek / go to definition (Lspsaga) |
| `<leader>cd` | Go to definition |
| `<leader>cr` | Find references |
| `<leader>ca` | Code action |
| `<leader>rn` | Rename symbol |
| `<leader>fm` | Format file |
| `<leader>rt` / `rf` / `rs` | Test nearest / file / suite |
| `<leader>rl` / `rv` | Rerun last test / visit last test |
| `<leader>gp` | Preview git hunk |
| `<leader>gt` | Toggle git blame |
| `<leader>gd` | Open Diffview |
| `<leader>gh` | File history (Diffview) |
| `<leader>dt` | Toggle breakpoint |
| `<leader>dc` | DAP continue |
| `<leader>do` / `di` / `dO` | Step over / into / out |

## Recent Changes (December 2026)

- Formatting and debugging are Python only (black, isort, debugpy via Mason)
- Removed iron.nvim
- Rust uses rustup's rust-analyzer; update it with `rustup update`
- Fixed markdown-preview and swagger-preview builds
- Moved test keys to `<leader>r`, definition/references to `<leader>c`, shortened debug step keys

## Recent Changes (July 2026)

- Fixed `todo-comments.lua`: typo `confi` → `config` (plugin was never configuring)
- Removed duplicate `gitsigns.lua` (kept `git-stuff.lua` which has both fugitive + gitsigns)
- Fixed `vim-options.lua`: `background = "light"` → `"dark"` (was lying to Neovim)
- Cleaned `none-ls.lua`: removed unused Ruby/Fish formatters (erb_lint, rubocop, fish_indent)
- Added 3 new themes: TokyoNight, Rose Pine, Gruvbox (total: 7 → 10)
- Fixed all theme specs to `lazy = true` (were inconsistent)
- Added missing keymaps for cyberdream (`<leader>td`) and cobalt (`<leader>tb`)
- Reinstalled lua-language-server (was broken — missing libbfd-2.38-system.so)
