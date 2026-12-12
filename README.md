# nvim-dots-zero

My personal, modular Neovim config: Lua, [lazy.nvim](https://github.com/folke/lazy.nvim), TokyoNight Storm.

## Requirements

- Neovim 0.12 or newer (tested on 0.13.0; nvim-treesitter's main branch needs 0.12)
- `git`, `curl`, `tar`, a C compiler and [`tree-sitter-cli`](https://github.com/tree-sitter/tree-sitter/blob/master/crates/cli/README.md) 0.26.1 or newer (parsers are compiled locally)
- A Nerd Font for icons
- Optional: `latex2text` ([pylatexenc](https://pypi.org/project/pylatexenc/)) or `utftex` for math in rendered markdown

Language servers, linters and most formatters install through Mason on first use. conform also calls `clang-format`, `rustfmt` and `prettier` when they are on `PATH` (system packages, rustup); they are not installed for you.

## Install

```bash
git clone https://github.com/mmkzer0/nvim-dots-zero.git
ln -s "$PWD/nvim-dots-zero/nvim" ~/.config/nvim
nvim-dots-zero/scripts/nvim-install
```

`scripts/nvim-install` checks `nvim`, `git`, `cc` and `tree-sitter` (0.26.1 or newer), runs `:Lazy! restore` and waits for the parsers listed in `nvim/lua/config/treesitter_parsers.lua`. It is idempotent and exits non-zero on failure; `--check-only` prints the environment without changing anything.

> [!IMPORTANT]
> The symlink makes the repository worktree the live config: every edit applies on the next Neovim start. Keep half-finished work in a `git worktree` or test it with `XDG_CONFIG_HOME` pointing at a copy.

Before 2026-12-12 the config was copied into place by `scripts/nvim-sync`; the symlink replaced it. The last version is recoverable with `git show 36664ed:scripts/nvim-sync`.

## Layout

```
nvim/
├── init.lua                        boot order: options, filetype, mason PATH, lazy.nvim, keymaps, lsp
├── lazy-lock.json                  plugin pins
├── .stylua.toml                    formatter settings (tabs, 120 columns)
└── lua/
    ├── config/
    │   ├── options.lua             editor options (non-defaults only), leader keys
    │   ├── filetype.lua            ca65 detection for *.s / *.asm, builtin detector otherwise
    │   ├── lazy.lua                lazy.nvim setup; every spec is lazy by default
    │   ├── keymaps.lua             editor mappings, LSP mappings on LspAttach
    │   ├── lsp.lua                 LSP log level, :LspLogTrim, diagnostic display
    │   └── treesitter_parsers.lua  parser list shared with scripts/nvim-install
    └── plugins/                    one lazy.nvim spec per file
scripts/
├── nvim-install                    bootstrap: tool checks, plugin restore, parser build
└── git-hooks/commit-msg            commit message formatter and checker
```

Every spec is lazy (`defaults.lazy = true`), so a new spec needs a trigger (`event`, `cmd`, `keys`, `ft`) or `lazy = false`; without one it never loads.

## Features

| Area | Plugins | Notes |
| --- | --- | --- |
| LSP | mason, mason-lspconfig, nvim-lspconfig | servers configured with `vim.lsp.config`, enabled for every installed Mason package |
| Completion | nvim-cmp, LuaSnip, friendly-snippets | sources: LSP, snippets, buffer |
| Formatting | conform | format on save (not for SQL), LSP fallback |
| Linting | none-ls, mason-null-ls | hadolint |
| Syntax | nvim-treesitter (main) | includes a ca65 parser built from buckynbrocko/tree-sitter-ca65 |
| Navigation | telescope, neo-tree | |
| Debugging | nvim-dap, dap-ui, dap-go | dap-ui opens and closes with the session |
| Markdown | render-markdown | in-buffer rendering, LaTeX math |
| UI | tokyonight, lualine, bufferline, which-key, alpha | catppuccin stays installed as a dormant alternative |
| Database | nvim-dbee | `:Dbee` |

## Keymaps

Leader is `Space`; which-key shows the groups after a short pause.

| Keys | Action | Scope |
| --- | --- | --- |
| `<C-f>` / `<C-g>` | find files / live grep | global |
| `<leader>fb` / `<leader>fh` / `<leader>of` | buffers / help tags / old files | global |
| `<C-t>` | reveal the current file in neo-tree | global |
| `<leader>gd` / `<leader>gr` / `<leader>ca` | definition / references / code action | buffers with an LSP client |
| `<leader>gf` | format buffer or selection | global |
| `<leader>dt` / `<leader>dc` | toggle breakpoint / continue | global |
| `<leader>mr` / `<leader>mp` | toggle rendering / preview | markdown buffers |
| `<leader>n` / `<leader>tn` | new buffer as only window / new tab | global |

Neovim's own LSP defaults (`K`, `grn`, `gra`, `grr`, `gri`) apply as well.

## Contributing

Lua is formatted with StyLua (`stylua nvim`). Commit messages follow `type(scope): subject` with `* ` bullets wrapped at 72 characters (two-space hanging indent); `scripts/git-hooks/commit-msg` normalizes and checks them. Enable it once per clone:

```bash
git config core.hooksPath scripts/git-hooks
```
