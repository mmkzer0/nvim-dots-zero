-- Non-LSP tools. mason-null-ls installs every binary below; none-ls exposes only the linters as an LSP
-- source. Formatters (shfmt, black, isort, stylua, biome, prettierd, jq) are run by conform.lua, which finds
-- them through the mason bin dir prepended to PATH in init.lua.
return {
	"jay-babu/mason-null-ls.nvim",
	event = "BufReadPre",
	dependencies = {
		"mason-org/mason.nvim",
		{
			"nvimtools/none-ls.nvim",
			opts = function()
				local diagnostics = require("null-ls").builtins.diagnostics
				return { sources = { diagnostics.hadolint, diagnostics.rubocop } }
			end,
		},
	},
	opts = {
		ensure_installed = { "shfmt", "black", "isort", "stylua", "biome", "prettierd", "jq", "hadolint", "rubocop" },
		automatic_installation = true,
	},
}
