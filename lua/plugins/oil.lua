return {
	{
		"stevearc/oil.nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		keys = {
			{ "-", "<cmd>Oil<cr>", desc = "Open file explorer (parent dir)" },
		},
		config = function()
			require("oil").setup({
				view_options = { show_hidden = true }, -- show dotfiles by default
				keymaps = {
					["<C-h>"] = false, -- was actions.select(horizontal=true); frees <C-h> for the global window-navigation mapping (<C-w>h)
					["<C-l>"] = false, -- was actions.refresh; frees <C-l> for the global window-navigation mapping (<C-w>l)
					["<C-x>"] = { "actions.select", opts = { horizontal = true } }, -- moved here; matches telescope's own <C-x> = horizontal split convention
					["<C-r>"] = "actions.refresh", -- moved here; <C-r> free, mnemonic for refresh
				},
			})
		end,
	},
}
