return {
	{
		"folke/persistence.nvim",
		event = "BufReadPre", -- only start tracking once a real file is opened
		keys = {
			{
				"<leader>Ss",
				function()
					require("persistence").load()
				end,
				desc = "Restore session (cwd)",
			},
			{
				"<leader>Sl",
				function()
					require("persistence").load({ last = true })
				end,
				desc = "Restore last session",
			},
			{
				"<leader>Sd",
				function()
					require("persistence").stop()
				end,
				desc = "Don't save current session",
			},
		},
		opts = {}, -- defaults: autosaves to ~/.local/state/nvim/sessions on exit
	},
}
