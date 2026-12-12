-- Buffer tabs with LSP diagnostic counts; hovering a tab reveals its close button.
return {
	"akinsho/bufferline.nvim",
	version = "*",
	event = "BufReadPre",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	init = function()
		-- Hover events only fire with mousemoveevent (:h bufferline-hover-events).
		vim.o.mousemoveevent = true
	end,
	opts = {
		options = {
			diagnostics = "nvim_lsp",
			hover = { enabled = true, reveal = { "close" } },
		},
	},
}
