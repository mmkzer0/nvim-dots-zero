-- Client-side LSP and diagnostic UI. Server setup lives in plugins/mason-lsp-config.lua, mappings in
-- config/keymaps.lua. The log keeps errors only; :LspLogTrim empties it when it has grown anyway.
vim.lsp.log.set_level("ERROR")
vim.api.nvim_create_user_command("LspLogTrim", function()
	local path = vim.lsp.get_log_path()
	vim.fn.writefile({}, path)
	vim.notify("LSP log truncated: " .. path)
end, { desc = "Truncate the LSP log" })

vim.diagnostic.config({
	virtual_text = { spacing = 2, prefix = "●" },
	severity_sort = true,
})
