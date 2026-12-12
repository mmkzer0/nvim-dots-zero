-- in-buffer markdown rendering: extmarks, no external runtime.
-- `markdown`/`markdown_inline` ship with Neovim; `html`/`latex`/`yaml` come from
-- the nvim-treesitter install list. Math conversion needs `latex2text` (pylatexenc) on PATH.

return {
	"MeanderingProgrammer/render-markdown.nvim",
	ft = "markdown",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	---@module 'render-markdown'
	---@type render.md.UserConfig
	opts = {},
}
