-- Buffer tabs with LSP diagnostic counts; hovering a tab reveals its close button.
return {
	"akinsho/bufferline.nvim",
	version = "*",
	event = "BufReadPre",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	opts = {
		options = {
			diagnostics = "nvim_lsp",
			hover = { enabled = true, reveal = { "close" } },
		},
	},
	config = function(_, opts)
		-- Hover events only fire with mousemoveevent (:h bufferline-hover-events).
		vim.o.mousemoveevent = true
		require("bufferline").setup(opts)
	end,
}
