return {
	{
		"nvim-neo-tree/neo-tree.nvim",
		branch = "v3.x",
		dependencies = {
			"nvim-lua/plenary.nvim", -- already present (telescope dependency)
			"nvim-tree/nvim-web-devicons", -- already present (lualine/oil dependency)
			"MunifTanjim/nui.nvim", -- new: neo-tree's UI component library
		},
		cmd = "Neotree",
		keys = {
			{ "<leader>e", "<cmd>Neotree toggle<cr>", desc = "Toggle file explorer" },
		},
		opts = {
			filesystem = {
				follow_current_file = { enabled = true }, -- tree scrolls to match the active buffer
				hijack_netrw_behavior = "open_default",
				filtered_items = {
					hide_dotfiles = false, -- match oil.nvim's show_hidden = true
					hide_gitignored = false, -- oil has no gitignore-awareness at all — show everything, same effective visibility
				},
				window = {
					mappings = {
						["/"] = "none", -- unbind neo-tree's filter entirely; falls through to Neovim's native buffer search, same as oil's / (scoped to whatever's currently visible in the tree buffer, not a recursive find/fd job)
					},
				},
			},
			window = { width = 30 },
		},
	},
}
