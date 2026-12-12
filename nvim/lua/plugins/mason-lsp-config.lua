-- LSP on Neovim 0.11+: nvim-lspconfig only ships lsp/<server>.lua defaults, vim.lsp.config layers overrides
-- on top, and mason-lspconfig installs ensure_installed and calls vim.lsp.enable for every installed mason
-- package that maps to a server (including tool packages such as rubocop, biome and stylua).
-- Load order on the first buffer: mason -> nvim-lspconfig (config below) -> mason-lspconfig (enable).
return {
	{
		"mason-org/mason.nvim",
		cmd = { "Mason", "MasonInstall", "MasonUninstall", "MasonUpdate", "MasonLog" },
		opts = {},
	},

	{
		"mason-org/mason-lspconfig.nvim",
		event = { "BufReadPre", "BufNewFile" },
		dependencies = { "mason-org/mason.nvim", "neovim/nvim-lspconfig" },
		opts = {
			ensure_installed = {
				"lua_ls",
				"rust_analyzer",
				"clangd",
				"pyright",
				"ts_ls",
				"asm_lsp",
				"zls",
				"gopls",
				"marksman", -- markdown
				"wasm_language_tools",
			},
		},
	},

	{
		"neovim/nvim-lspconfig",
		dependencies = { "hrsh7th/cmp-nvim-lsp" },
		config = function()
			-- nvim-cmp completion capabilities for every server.
			vim.lsp.config("*", { capabilities = require("cmp_nvim_lsp").default_capabilities() })

			-- Real filetypes only ("s"/"S"/"gas" never occur); ca65 comes from config/filetype.lua and is an
			-- asm-lsp assembler (select it with assembler = "ca65" in .asm-lsp.toml).
			vim.lsp.config("asm_lsp", { filetypes = { "asm", "ca65", "masm", "nasm", "vmasm" } })

			vim.lsp.config("lua_ls", {
				settings = {
					Lua = {
						diagnostics = { globals = { "vim" } },
						workspace = { checkThirdParty = false },
					},
				},
			})

			vim.lsp.config("clangd", {
				cmd = { "clangd", "--background-index", "--clang-tidy", "--header-insertion=never" },
			})

			vim.lsp.config("rust_analyzer", {
				settings = {
					["rust-analyzer"] = {
						cargo = { allFeatures = true },
						procMacro = { enable = true },
						check = { command = "clippy" },
					},
				},
			})
		end,
	},
}
