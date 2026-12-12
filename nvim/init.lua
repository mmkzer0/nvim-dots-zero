-- Entry point; core modules live in lua/config, plugin specs in lua/plugins. Order matters: leader keys
-- (options) before lazy.nvim parses key specs, filetype rules before the first buffer, and mason's bin dir on
-- PATH before conform/none-ls resolve tool binaries, because mason.nvim itself only loads on demand.
require("config.options")
require("config.filetype")
vim.env.PATH = vim.fn.stdpath("data") .. "/mason/bin:" .. vim.env.PATH

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
	local out = vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"--branch=stable",
		"https://github.com/folke/lazy.nvim.git",
		lazypath,
	})
	if vim.v.shell_error ~= 0 then
		vim.api.nvim_echo({
			{ "Failed to clone lazy.nvim:\n", "ErrorMsg" },
			{ out, "WarningMsg" },
			{ "\nPress any key to exit..." },
		}, true, {})
		vim.fn.getchar()
		os.exit(1)
	end
end
vim.opt.rtp:prepend(lazypath)

require("config.lazy")
require("config.keymaps")
require("config.lsp")
