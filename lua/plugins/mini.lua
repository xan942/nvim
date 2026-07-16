return {
	{
		"echasnovski/mini.nvim",
		event = "VeryLazy",
		config = function()
			require("mini.pairs").setup()
			require("mini.surround").setup()
			require("mini.comment").setup()

			require("mini.indentscope").setup({
				symbol = "│",
				options = {
					try_as_border = true,
				},
				draw = {
					delay = 30,
					animation = require("mini.indentscope").gen_animation.quadratic({
						easing = "out",
						duration = 60,
						unit = "step",
					}),
				},
			})

			vim.api.nvim_create_autocmd("FileType", {
				pattern = { "help", "mason", "lazy", "oil", "TelescopePrompt" },
				callback = function()
					vim.b.miniindentscope_disable = true
				end,
			})
		end,
	},
}
