-- in-buffer markdown rendering: extmarks, no external runtime.
-- `markdown`/`markdown_inline` ship with Neovim; `html`/`latex`/`yaml` come from
-- the nvim-treesitter install list. Math conversion needs `utftex` or
-- `latex2text` (pylatexenc) on PATH.

return {
	"MeanderingProgrammer/render-markdown.nvim",
	ft = "markdown",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	keys = {
		{ "<leader>mr", "<cmd>RenderMarkdown buf_toggle<CR>", ft = "markdown", desc = "Markdown Render Toggle" },
		{ "<leader>mp", "<cmd>RenderMarkdown preview<CR>", ft = "markdown", desc = "Markdown Render Preview" },
	},
	---@module 'render-markdown'
	---@type render.md.UserConfig
	opts = {},
}
