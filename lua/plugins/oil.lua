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

			-- oil links OilHidden/OilDirHidden/OilEmpty -> Comment by default
			-- (oil/init.lua's _get_highlights()), and this config's Comment is
			-- intentionally a vivid green for actual code comments, not the
			-- neutral dim gray oil's design assumes -- so hidden dotfiles/dotdirs
			-- rendered green instead of muted. Repoint at LineNr (already a dim,
			-- hue-neutral color) instead. Re-applied on every ColorScheme event,
			-- registered after oil's own autocmd (set up inside setup() above) so
			-- ours runs last and wins -- our own colorscheme's `highlight clear`
			-- wipes any one-time-only override on every theme switch, and oil's
			-- own re-link would otherwise restore the green right after.
			local function fix_oil_dim_groups()
				vim.api.nvim_set_hl(0, "OilHidden", { link = "LineNr" })
				vim.api.nvim_set_hl(0, "OilDirHidden", { link = "LineNr" })
				vim.api.nvim_set_hl(0, "OilEmpty", { link = "LineNr" })
			end
			fix_oil_dim_groups()
			vim.api.nvim_create_autocmd("ColorScheme", { callback = fix_oil_dim_groups })
		end,
	},
}
