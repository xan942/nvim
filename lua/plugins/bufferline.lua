return {
	{
		"akinsho/bufferline.nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		event = "VeryLazy",
		keys = {
			{ "<Tab>", "<cmd>BufferLineCycleNext<cr>", desc = "Next buffer" },
			{ "<S-Tab>", "<cmd>BufferLineCyclePrev<cr>", desc = "Previous buffer" },
			{ "<leader>bd", "<cmd>bdelete<cr>", desc = "Delete buffer" },
			{ "<leader>bo", "<cmd>BufferLineCloseOthers<cr>", desc = "Close other buffers" },
			{ "<leader>bp", "<cmd>BufferLineTogglePin<cr>", desc = "Pin buffer" },
		},
		opts = {
			options = {
				diagnostics = "nvim_lsp", -- show LSP diagnostic counts on tabs
				offsets = {
					{ filetype = "neo-tree", text = "Explorer", separator = true }, -- reserve space so neo-tree doesn't overlap tabs
				},
			},
		},
	},
}
