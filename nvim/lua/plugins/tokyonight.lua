-- Active colorscheme, loaded before every other plugin. transparent clears Normal/SignColumn/... backgrounds.
return {
	"folke/tokyonight.nvim",
	lazy = false,
	priority = 1000,
	opts = { transparent = true },
	config = function(_, opts)
		require("tokyonight").setup(opts)
		vim.cmd.colorscheme("tokyonight-storm")
	end,
}
