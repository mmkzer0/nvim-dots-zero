-- lua/plugins/conform.lua

return {
	"stevearc/conform.nvim",
	event = "BufWritePre",
	cmd = "ConformInfo",
	opts = {
		notify_on_error = false,
		format_on_save = function(buf)
			local skip = { "sql" }
			if vim.tbl_contains(skip, vim.bo[buf].filetype) then
				return
			end
			return { lsp_fallback = true, timeout_ms = 1000 }
		end,
		formatters_by_ft = {
			lua = { "stylua" },
			python = { "black", "isort" }, -- or ruff_* if you prefer ruff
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
