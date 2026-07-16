return {
	{
		"folke/edgy.nvim",
		event = "VeryLazy",
		opts = {
			left = {
				{ ft = "neo-tree", title = "Explorer", size = { width = 30 } },
			},
			bottom = {
				{ ft = "trouble", title = "Diagnostics", size = { height = 12 } },
				{ ft = "qf", title = "Quickfix" },
			},
			-- no `right` panel: dap-ui/dap-repl windows are left fully unmanaged by edgy
			-- so nvim-dap-ui's own stock default layout applies (see dap.lua)
		},
	},
}
