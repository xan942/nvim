return {
	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		config = function()
			local wk = require("which-key")
			wk.setup({
				preset = "classic", -- compact two-column layout vs default "modern"
				delay = 400, -- ms before popup appears
				win = {
					border = "rounded", -- the "classic" preset below hardcodes border = "none" (which-key/presets.lua) — this explicit override wins because user opts merge last, after the preset
					width = { min = 20, max = 0.35 }, -- cap at 35% of screen width
					height = { min = 4, max = 0.4 },
					padding = { 1, 2 }, -- [top+bottom, left+right] inner padding
				},
				layout = { spacing = 2 }, -- spaces between key and description columns
				icons = { mappings = false }, -- hide per-mapping icons (cleaner)
			})
			wk.add({
				{ "<leader>f", group = "find" },
				{ "<leader>g", group = "git" },
				{ "<leader>b", group = "buffer" },
				{ "<leader>r", group = "refactor" },
				{ "<leader>c", group = "code" },
				{ "<leader>l", group = "lsp" },
				{ "<leader>S", group = "session" },
			})
		end,
	},
}
