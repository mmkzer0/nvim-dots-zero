-- Formatting: conform owns every formatter (binaries via mason-null-ls); LSP formatting only as fallback.
-- Format on save for everything except SQL; <leader>gf runs the same pipeline on demand.
return {
	"stevearc/conform.nvim",
	event = "BufWritePre",
	cmd = "ConformInfo",
	keys = {
		{
			"<leader>gf",
			function()
				require("conform").format()
			end,
			mode = { "n", "x" },
			desc = "Format buffer or selection",
		},
	},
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
