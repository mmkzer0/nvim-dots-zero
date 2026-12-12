# nvim-dots-zero

My personal, modular Neovim config: Lua, [lazy.nvim](https://github.com/folke/lazy.nvim), TokyoNight Storm.

## Requirements

- Neovim 0.12 or newer (tested on 0.13.0; nvim-treesitter's main branch needs 0.12)
- `git`, `curl`, `tar`, a C compiler and [`tree-sitter-cli`](https://github.com/tree-sitter/tree-sitter/blob/master/crates/cli/README.md) 0.26.1 or newer (parsers are compiled locally)
- A Nerd Font for icons

Language servers, linters and most formatters install through Mason on first use. conform also calls `clang-format`, `rustfmt` and `prettier` when they are on `PATH` (system packages, rustup); they are not installed for you.

## Install

The config lives in `nvim/` and is symlinked into place, so the repository worktree is the live config.

```bash
git clone https://github.com/<user>/nvim-dots-zero.git
ln -s "$PWD/nvim-dots-zero/nvim" ~/.config/nvim
nvim-dots-zero/scripts/nvim-install
```

`scripts/nvim-install` checks `nvim`, `git`, `cc` and `tree-sitter` (>= 0.26.1), runs `:Lazy! restore` and waits for the parsers listed in `nvim/lua/config/treesitter_parsers.lua`. It is idempotent and exits non-zero on failure; `--check-only` prints the environment without changing anything.

Because the symlink points into the repository, every edit in the working tree is immediately the live config. Finish or revert experiments before starting Neovim; for half-finished work use `git worktree add` or run Neovim with `XDG_CONFIG_HOME` pointing at an archive copy. Copy-based syncing through `scripts/nvim-sync` was used before 2026-12-12; the symlink replaces it and the script was removed. The last version is recoverable with `git show 36664ed:scripts/nvim-sync`.

## Layout

```
nvim/
├── init.lua             boot order: options, filetype, mason PATH, lazy.nvim, keymaps, lsp
├── lazy-lock.json       plugin pins
├── .stylua.toml         formatter settings (tabs, 120 columns)
└── lua/
    ├── config/
    │   ├── options.lua  editor options (non-defaults only), leader keys
    │   ├── filetype.lua ca65 detection for *.s / *.asm, builtin detector otherwise
    │   ├── lazy.lua     lazy.nvim setup; every spec is lazy by default
    │   ├── keymaps.lua  editor mappings, LSP mappings on LspAttach
    │   ├── lsp.lua      LSP log level, :LspLogTrim, diagnostic display
    │   └── treesitter_parsers.lua  parser list shared with scripts/nvim-install
    └── plugins/         one lazy.nvim spec per file
```

Every spec is lazy (`defaults.lazy = true`), so a new spec needs a trigger (`event`, `cmd`, `keys`, `ft`) or `lazy = false`; without one it never loads.

## Features

| Area | Plugins | Notes |
| --- | --- | --- |
| LSP | mason, mason-lspconfig, nvim-lspconfig | servers configured with `vim.lsp.config`, enabled for every installed Mason package |
| Completion | nvim-cmp, LuaSnip, friendly-snippets | sources: LSP, snippets, buffer |
| Formatting | conform | format on save (not for SQL), `<leader>gf`, LSP fallback |
| Linting | none-ls, mason-null-ls | hadolint |
| Syntax | nvim-treesitter (main) | includes a ca65 parser built from buckynbrocko/tree-sitter-ca65 |
| Navigation | telescope, neo-tree | `<C-f>` files, `<C-g>` grep, `<C-t>` tree |
| Debugging | nvim-dap, dap-ui, dap-go | `<leader>dt` breakpoint, `<leader>dc` continue |
| UI | tokyonight, lualine, bufferline, which-key, alpha, render-markdown | catppuccin stays installed as a dormant alternative; `<leader>mr` toggles markdown rendering, `<leader>mp` previews |
| Database | nvim-dbee | `:Dbee` |

## Contributing

Lua is formatted with StyLua (`stylua nvim`). Commit messages follow `type(scope): subject` with `* ` bullets wrapped at 72 characters (two-space hanging indent); `scripts/git-hooks/commit-msg` normalizes and checks them. Enable it once per clone:

```bash
git config core.hooksPath scripts/git-hooks
```
