-- Tree-sitter, main branch: the plugin only installs parsers and queries (needs tree-sitter-cli and a C
-- compiler); highlighting is Neovim's own vim.treesitter.start, wired below. Eager, so the FileType
-- autocmd exists before the first buffer.
return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	lazy = false,
	build = ":TSUpdate",
	config = function()
		-- ca65 (6502 assembler, see config/filetype.lua) is not in nvim-treesitter's registry. The parsers
		-- table is rebuilt before every install/update and then fires User TSUpdate.
		vim.api.nvim_create_autocmd("User", {
			pattern = "TSUpdate",
			callback = function()
				require("nvim-treesitter.parsers").ca65 = {
					install_info = {
						url = "https://github.com/buckynbrocko/tree-sitter-ca65",
						revision = "daff1b2d10f313521921df36c958a813385a3ada",
						queries = "queries",
					},
				}
			end,
		})

		-- Async and a no-op for installed parsers; covers the languages with configured LSP servers.
		require("nvim-treesitter").install({
			"bash",
			"c",
			"ca65",
			"cpp",
			"go",
			"html",
			"javascript",
			"json",
			"latex",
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
