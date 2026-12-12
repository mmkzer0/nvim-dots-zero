-- Editor-wide mappings. Plugin mappings live in their spec's `keys` and double as lazy-load triggers:
-- telescope (<C-f>, <C-g>, <leader>fb/fh/of), neo-tree (<C-t>), conform (<leader>gf), dap (<leader>dt/dc).
-- Neovim's LSP defaults apply on attach as well: K hover, grr references, gra code action, grn rename.

vim.keymap.set("n", "<leader>n", "<cmd>new | only<cr>", { desc = "New buffer only" })
vim.keymap.set("n", "<leader>tn", "<cmd>tabnew<cr>", { desc = "New tab" })

-- Buffer-local, so non-LSP buffers keep their own K (keywordprg) and never call into a missing client.
vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("lsp_keymaps", { clear = true }),
	callback = function(args)
		local function map(mode, lhs, rhs, desc)
			vim.keymap.set(mode, lhs, rhs, { buffer = args.buf, desc = desc })
		end
		map({ "n", "x" }, "<leader>ca", vim.lsp.buf.code_action, "LSP code action")
		map("n", "<leader>gd", vim.lsp.buf.definition, "LSP definition")
		map("n", "<leader>gr", vim.lsp.buf.references, "LSP references")
	end,
})
