return {
	-- frecency must NOT be lazy — needs to track file opens from startup
	{
		"nvim-telescope/telescope-frecency.nvim",
		lazy = false,
	},

	{
		"nvim-telescope/telescope.nvim",
		branch = "0.1.x",
		dependencies = {
			"nvim-lua/plenary.nvim",
			{ "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
			"nvim-telescope/telescope-ui-select.nvim",
			"nvim-telescope/telescope-frecency.nvim",
		},
		cmd = "Telescope",
		event = "VeryLazy", -- also load on VeryLazy so ui-select overrides vim.ui.select() before anything (e.g. LSP code actions) needs it
		keys = {
			{ "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find files" },
			{ "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Live grep" },
			{ "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Find buffers" },
			{ "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Help tags" },
			{
				"<leader>fr",
				function()
					require("telescope").extensions.frecency.frecency({ prompt_title = "Recent Files" })
				end,
				desc = "Recent files (frecency)",
			},
		},
		config = function()
			local telescope = require("telescope")
			local home = vim.fn.expand("~")

			telescope.setup({
				defaults = {
					layout_strategy = "horizontal",
					layout_config = {
						horizontal = {
							prompt_position = "top",
							preview_width = 0.55,
							width = { padding = 4 },
							height = { padding = 4 },
						},
					},
					sorting_strategy = "ascending",
					preview = { treesitter = false }, -- telescope's buffer previewer still calls the old nvim-treesitter.parsers.ft_to_lang(), removed in the post-rewrite API (see treesitter.lua) — crashes on every preview otherwise; falls back to regex highlighting instead
				},

				pickers = {
					find_files = {
						cwd = home,
						hidden = true,
						find_command = {
							"fd",
							"--type",
							"f",
							"--hidden",
							"--follow",
							"--exclude",
							".git",
						},
					},
					live_grep = {
						cwd = home,
						additional_args = {
							"--hidden",
						},
					},
				},

				extensions = {
					fzf = {
						fuzzy = true,
						override_generic_sorter = true,
						override_file_sorter = true,
					},
					["ui-select"] = {
						require("telescope.themes").get_dropdown(),
					},
					frecency = {
						default_workspace = "home", -- scope the default (untagged) listing to $HOME, same as find_files/live_grep — :tag: filters below still work as narrower overrides within it
						-- Named workspace tags — type :tagname: in the picker to filter by dir
						workspaces = {
							["nvim"] = home .. "/.config/nvim",
							["wiki"] = home .. "/Nextcloud/logseq-wiki",
							["kitty"] = home .. "/.config/kitty",
							["home"] = home,
						},
						show_scores = false, -- hide the numeric score column
						show_unindexed = true, -- also show files not yet in the db
						auto_validate = true, -- remove db entries for deleted files
					},
				},
			})

			telescope.load_extension("fzf")
			telescope.load_extension("ui-select")
			telescope.load_extension("frecency")
		end,
	},
}
