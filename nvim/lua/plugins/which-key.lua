-- Popup of pending key chains; only the <leader> group labels are configured. Groups without a mapping in
-- the current buffer (LSP maps before attach, markdown maps elsewhere) stay hidden.
return {
	"folke/which-key.nvim",
	version = "*",
	event = "VeryLazy",
	opts = {
		spec = {
			{ "<leader>c", group = "Code" },
			{ "<leader>d", group = "Debug" },
			{ "<leader>f", group = "Find" },
			{ "<leader>g", group = "Go to / format" },
			{ "<leader>m", group = "Markdown" },
			{ "<leader>o", group = "Old files" },
			{ "<leader>t", group = "Tabs" },
		},
	},
}
