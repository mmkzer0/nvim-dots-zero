-- Fuzzy finder. v0.2.x previews through vim.treesitter, so nvim-treesitter is no dependency.
-- ui-select routes vim.ui.select (code actions, pickers of other plugins) through a dropdown.
return {
	"nvim-telescope/telescope.nvim",
	version = "*",
	cmd = "Telescope",
	keys = {
		{ "<C-f>", "<cmd>Telescope find_files<cr>", desc = "Find files" },
		{ "<C-g>", "<cmd>Telescope live_grep<cr>", desc = "Live grep" },
		{ "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Buffers" },
		{ "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Help tags" },
		{ "<leader>of", "<cmd>Telescope oldfiles<cr>", desc = "Old files" },
	},
	dependencies = { "nvim-lua/plenary.nvim", "nvim-telescope/telescope-ui-select.nvim" },
	config = function()
		local telescope = require("telescope")
		telescope.setup({
			extensions = { ["ui-select"] = { require("telescope.themes").get_dropdown() } },
		})
		telescope.load_extension("ui-select")
	end,
}
