-- Popup of pending key chains; only the <leader> group labels are configured.
return {
	"folke/which-key.nvim",
	version = "*",
	event = "VeryLazy",
	opts = {
		spec = {
			{ "<leader>f", group = "Find" },
			{ "<leader>g", group = "LSP" },
			{ "<leader>t", group = "Tabs" },
			{ "<leader>d", group = "DAP" },
		},
	},
}
