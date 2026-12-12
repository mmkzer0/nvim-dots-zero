-- lua/plugins/conform.lua

return {
	"stevearc/conform.nvim",
	event = "BufWritePre",
	cmd = "ConformInfo",
	opts = {
		notify_on_error = false,
		default_format_opts = { lsp_format = "fallback" },
		format_on_save = function(buf)
			if vim.bo[buf].filetype ~= "sql" then
				return {}
			end
		end,
		formatters_by_ft = {
			lua = { "stylua" },
			python = { "isort", "black" },
			javascript = { "biome", "prettierd", "prettier", stop_after_first = true },
			typescript = { "biome", "prettierd", "prettier", stop_after_first = true },
			json = { "biome", "jq", stop_after_first = true },
			yaml = { "prettierd", "prettier", stop_after_first = true },
			sh = { "shfmt" },
			c = { "clang-format" },
			cpp = { "clang-format" },
			rust = { "rustfmt" },
		},
	},
}
