-- in-buffer markdown rendering: extmarks over the buffer, no external runtime.
-- Parsers used: markdown + markdown_inline (shipped with Neovim 0.13),
-- optional html/latex/yaml for comments, math and frontmatter.

return {
	"MeanderingProgrammer/render-markdown.nvim",
	ft = "markdown",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	---@module 'render-markdown'
	---@type render.md.UserConfig
	opts = {},
}
