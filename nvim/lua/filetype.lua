-- Assembly dialect detection for *.s and *.asm.
-- Neovim's detect.asm (asmsyntax hints, b:/g:asmsyntax) has no ca65 rule, so cc65 6502 sources would open
-- as "asm". The first 100 lines are scanned for dialect-only directives; without a match the builtin decides.
-- To add a dialect, append { name = <filetype>, markers = { <Lua patterns> } }; first match wins.
local dialects = {
	{
		name = "ca65",
		markers = {
			"^%s*%.proc",
			"^%s*%.endproc",
			"^%s*%.segment",
			"^%s*%.export",
			"^%s*%.import",
			"^%s*%.forceimport",
		},
	},
}

local function detect(path, bufnr)
	for _, line in ipairs(vim.api.nvim_buf_get_lines(bufnr, 0, 100, false)) do
		for _, dialect in ipairs(dialects) do
			for _, pattern in ipairs(dialect.markers) do
				if line:find(pattern) then
					return dialect.name
				end
			end
		end
	end
	return require("vim.filetype.detect").asm(path, bufnr)
end

vim.filetype.add({ extension = { s = detect, asm = detect } })
