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
		config = function(_, opts)
			require("bufferline").setup(opts)

			-- bufferline derives its "muted" (inactive/visible-but-unselected tab text)
			-- colors by sampling the live Comment highlight group's fg directly --
			-- in bufferline/config.lua's derive_colors(), 14 separate groups use
			-- comment_fg, not just the plain buffer/tab ones: the diagnostic-severity
			-- groups (BufferLineWarning/Error/Info/Hint and their *Diagnostic
			-- variants) ALSO use comment_fg as their base text color, only the
			-- underline (sp) reflects the actual severity color -- only the
			-- *_selected variant (the active tab) gets the real severity fg. A
			-- hardcoded list of group names missed these the first time (caught when
			-- a tab with an LSP warning still showed green). This config's Comment
			-- is intentionally a vivid green for actual code comments, not the
			-- neutral dim gray bufferline's design assumes. Fixed generally instead
			-- of enumerating every group by name: scan every live "BufferLine*"
			-- group, and repoint any whose fg currently matches Comment's fg to
			-- LineNr's fg instead (already a dim, hue-neutral color meant for
			-- exactly this kind of muted UI text) -- self-adapting to however many
			-- such groups bufferline defines, present or future. Re-applied on every
			-- ColorScheme event, registered after bufferline's own autocmd (set up
			-- inside the setup() call just above) so ours runs last and wins --
			-- bufferline unconditionally recomputes these from Comment on every
			-- theme switch otherwise.
			local function sync_dim_groups()
				local comment_fg = vim.api.nvim_get_hl(0, { name = "Comment" }).fg
				local dim_fg = vim.api.nvim_get_hl(0, { name = "LineNr" }).fg
				if not comment_fg or not dim_fg then
					return
				end
				for name, hl in pairs(vim.api.nvim_get_hl(0, {})) do
					if name:match("^BufferLine") and hl.fg == comment_fg then
						hl.fg = dim_fg
						hl.default = nil -- bufferline sets its own highlights with default=true, which
						-- would otherwise make this a no-op against an already-defined group
						vim.api.nvim_set_hl(0, name, hl)
					end
				end
			end
			sync_dim_groups()
			vim.api.nvim_create_autocmd("ColorScheme", { callback = sync_dim_groups })
		end,
	},
}
