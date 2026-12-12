-- treesitter plugin

return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	lazy = false,
	build = ":TSUpdate",
	config = function()
		local config = require("nvim-treesitter.config")
		config.setup()

		-- Add queries to runtimepath (main branch moves them)
		local install_queries = config.get_install_dir("queries")
		vim.opt.runtimepath:append(install_queries)

		-- Enable highlighting; use pcall to gracefully handle parsers that
		-- fail to load (e.g., not installed or unsupported on this platform).
		vim.api.nvim_create_autocmd("FileType", {
			callback = function(args)
				local lang = vim.treesitter.language.get_lang(args.match)
				if not lang or lang == "" then
					return
				end
				local ok, has_parser = pcall(vim.treesitter.language.add, lang)
				if ok and has_parser then
					vim.treesitter.start(args.buf, lang)
				end
			end,
		})
	end,
}
