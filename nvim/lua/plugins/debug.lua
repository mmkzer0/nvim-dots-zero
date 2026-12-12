-- Debugging: nvim-dap with dap-ui opening on session start and closing on exit; dap-go adds Go (delve).
return {
	{
		"mfussenegger/nvim-dap",
		dependencies = { "rcarriga/nvim-dap-ui", "nvim-neotest/nvim-nio" },
		keys = {
			{ "<leader>dt", "<cmd>DapToggleBreakpoint<cr>", desc = "DAP toggle breakpoint" },
			{ "<leader>dc", "<cmd>DapContinue<cr>", desc = "DAP continue" },
		},
		config = function()
			local dap, dapui = require("dap"), require("dapui")
			dapui.setup()
			for _, event in ipairs({ "attach", "launch" }) do
				dap.listeners.before[event].dapui_config = function()
					dapui.open()
				end
			end
			for _, event in ipairs({ "event_terminated", "event_exited" }) do
				dap.listeners.before[event].dapui_config = function()
					dapui.close()
				end
			end
		end,
	},
	{
		"leoluz/nvim-dap-go",
		ft = "go",
		dependencies = { "mfussenegger/nvim-dap" },
		opts = {},
	},
}
