-- lazy.nvim setup. Every spec under lua/plugins is lazy by default: a spec without event/cmd/keys/ft only
-- loads when another plugin requires it or lists it as a dependency, so new specs need an explicit trigger
-- (or lazy = false).
require("lazy").setup({
	spec = { { import = "plugins" } },
	defaults = { lazy = true },
	install = { colorscheme = { "tokyonight-storm" } },
	checker = { enabled = true },
	rocks = { enabled = false },
	performance = {
		rtp = {
			disabled_plugins = {
				"gzip",
				"tarPlugin",
				"tohtml",
				"zipPlugin",
				"matchit",
				"matchparen",
				"netrwPlugin",
			},
		},
	},
})
