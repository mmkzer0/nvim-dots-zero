-- Dormant alternative to tokyonight; `:colorscheme catppuccin` loads it on demand (lazy.nvim colorscheme
-- handler). Only non-default options; integrations limited to installed plugins.
return {
	"catppuccin/nvim",
	name = "catppuccin",
	opts = {
		flavour = "mocha",
		integrations = { cmp = true, treesitter = true },
	},
}
