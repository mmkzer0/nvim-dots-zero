-- mason plugin (Neovim 0.11+ / nvim-lspconfig 2.x)

return {

	-- Mason core (new org)
	{
		"mason-org/mason.nvim",
		cmd = { "Mason", "MasonInstall", "MasonUninstall", "MasonUpdate", "MasonLog" },
		opts = {},
	},

	-- Mason ↔ LSP bridge (now auto-enables via vim.lsp.enable)
	{
		"mason-org/mason-lspconfig.nvim",
		event = { "BufReadPre", "BufNewFile" },
		dependencies = { "mason-org/mason.nvim", "neovim/nvim-lspconfig" },
		opts = {
			-- install what you actually use
			ensure_installed = {
				"lua_ls",
				"rust_analyzer",
				"clangd",
				"pyright",
				"ts_ls", -- tsserver was renamed
				"asm_lsp",
				"zls",
				"gopls",
				"marksman", -- markdown
				-- "hls",
				"wasm_language_tools",
				-- "jdtls",            -- see note about Java
				-- "sourcekit",        -- Swift (uses Xcode’s sourcekit-lsp)
				-- "csharp_ls",
			},
			-- default = true; leave it on unless you want to manage enables yourself
			automatic_enable = true,
		},
	},

	-- nvim-lspconfig: data-only; use vim.lsp.config/enable now
	{
		"neovim/nvim-lspconfig",
		config = function()
			-- Advertise nvim-cmp capabilities to ALL servers
			local cmp_caps = require("cmp_nvim_lsp").default_capabilities()
			vim.lsp.config("*", { capabilities = cmp_caps }) -- wildcard applies to every server

			-- Per-server tweaks / overrides (optional)
			-- Real filetypes only ("s"/"S"/"gas" never occur); ca65 comes from filetype.lua and is an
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
						-- `checkOnSave` is now a boolean; use `check.command` to select clippy.
						check = { command = "clippy" },
					},
				},
			})

			-- Example: Java is special; prefer mfussenegger/nvim-jdtls.
			-- If you *really* want to start jdtls via lspconfig you must set cmd:
			-- vim.lsp.config("jdtls", { cmd = { "/absolute/path/to/jdtls" } })
			-- and then enable it or let Mason auto-enable.
		end,
	},
}
