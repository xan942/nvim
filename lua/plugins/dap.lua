return {
	{
		"mfussenegger/nvim-dap",
		dependencies = {
			{
				"rcarriga/nvim-dap-ui",
				dependencies = { "nvim-neotest/nvim-nio" },
			},
			{
				"jay-babu/mason-nvim-dap.nvim",
				dependencies = { "williamboman/mason.nvim" },
			},
		},
		event = { "BufReadPre", "BufNewFile" },
		keys = {
			{
				"<F5>",
				function()
					require("dap").continue()
				end,
				desc = "Debug: Continue/Start",
			},
			{
				"<F9>",
				function()
					require("dap").toggle_breakpoint()
				end,
				desc = "Debug: Toggle breakpoint",
			},
			{
				"<F10>",
				function()
					require("dap").step_over()
				end,
				desc = "Debug: Step over",
			},
			{
				"<F11>",
				function()
					require("dap").step_into()
				end,
				desc = "Debug: Step into",
			},
			{
				"<F12>",
				function()
					require("dap").step_out()
				end,
				desc = "Debug: Step out",
			},
			{
				"<leader>db",
				function()
					require("dap").toggle_breakpoint()
				end,
				desc = "Toggle breakpoint",
			},
			{
				"<leader>dB",
				function()
					require("dap").set_breakpoint(vim.fn.input("Breakpoint condition: "))
				end,
				desc = "Conditional breakpoint",
			},
			{
				"<leader>du",
				function()
					require("dapui").toggle()
				end,
				desc = "Toggle DAP UI",
			},
			{
				"<leader>dr",
				function()
					require("dap").repl.open()
				end,
				desc = "Open REPL",
			},
			{
				"<leader>dl",
				function()
					require("dap").run_last()
				end,
				desc = "Run last",
			},
		},
		config = function()
			require("mason-nvim-dap").setup({
				ensure_installed = { "python", "codelldb", "js" }, -- "js" = js-debug-adapter (vscode-js-debug)
				handlers = {},
			})

			local dap = require("dap")
			local dapui = require("dapui")

			-- JavaScript / TypeScript (Node): mason-nvim-dap installs js-debug-adapter but ships
			-- no adapter/config mapping for it, so both are defined here. js-debug runs as a
			-- local DAP server; nvim-dap picks a free port and passes it as ${port}.
			dap.adapters["pwa-node"] = {
				type = "server",
				host = "localhost",
				port = "${port}",
				executable = {
					command = "js-debug-adapter", -- on PATH via Mason's bin dir
					args = { "${port}" },
				},
			}
			local js_configs = {
				{
					type = "pwa-node",
					request = "launch",
					name = "Node: launch current file",
					program = "${file}",
					cwd = "${workspaceFolder}",
					console = "integratedTerminal", -- stdout/stdin in dapui's console panel, like Java
				},
				{
					type = "pwa-node",
					request = "attach",
					name = "Node: attach to process (start it with --inspect)",
					processId = require("dap.utils").pick_process,
					cwd = "${workspaceFolder}",
				},
			}
			for _, ft in ipairs({ "javascript", "typescript" }) do
				dap.configurations[ft] = js_configs
			end

			dapui.setup({
				floating = { border = "rounded" }, -- ad-hoc hover/eval popups only — docked panels use nvim-dap-ui's stock layout, unmanaged by edgy
			})

			dap.listeners.after.event_initialized["dapui_config"] = function()
				dapui.open()
			end
			dap.listeners.before.event_terminated["dapui_config"] = function()
				dapui.close()
			end
			dap.listeners.before.event_exited["dapui_config"] = function()
				dapui.close()
			end
		end,
	},
}
