-- Non-LSP tools. mason-null-ls installs every binary below; none-ls exposes hadolint as an LSP source.
-- rubocop, biome and stylua also ship LSP modes that mason-lspconfig enables automatically, so rubocop
-- diagnostics come from its own server. Formatters run through conform.lua, which finds them via the mason
-- bin dir prepended to PATH in init.lua.
return {
	"jay-babu/mason-null-ls.nvim",
	event = "BufReadPre",
	dependencies = {
		"mason-org/mason.nvim",
		{
			"nvimtools/none-ls.nvim",
			opts = function()
				return { sources = { require("null-ls").builtins.diagnostics.hadolint } }
			end,
		},
	},
	opts = {
		ensure_installed = { "shfmt", "black", "isort", "stylua", "biome", "prettierd", "jq", "hadolint", "rubocop" },
		automatic_installation = true,
	},
}
