-- File explorer; loads on :Neotree or <C-t>.
return {
	"nvim-neo-tree/neo-tree.nvim",
	branch = "v3.x",
	cmd = "Neotree",
	keys = {
		{ "<C-t>", "<cmd>Neotree filesystem reveal left<cr>", desc = "Neo-tree reveal file" },
	},
	dependencies = {
		"nvim-lua/plenary.nvim",
		"nvim-tree/nvim-web-devicons",
		"MunifTanjim/nui.nvim",
	},
}
