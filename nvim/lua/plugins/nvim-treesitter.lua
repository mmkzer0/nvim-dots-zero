-- treesitter plugin

return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	lazy = false,
	build = ":TSUpdate",
	config = function()
		-- Async and a no-op for installed parsers; covers the languages with configured LSP servers.
		require("nvim-treesitter").install({
			"bash",
			"c",
			"cpp",
			"go",
			"javascript",
			"json",
			"lua",
			"python",
			"rust",
			"tsx",
			"typescript",
			"yaml",
			"zig",
		})

		-- Highlight every buffer whose language has an installed parser.
		vim.api.nvim_create_autocmd("FileType", {
			group = vim.api.nvim_create_augroup("treesitter_start", { clear = true }),
			callback = function(args)
				local lang = vim.treesitter.language.get_lang(args.match)
				if lang and vim.treesitter.language.add(lang) then
					vim.treesitter.start(args.buf, lang)
				end
			end,
		})
	end,
}
