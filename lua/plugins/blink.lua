return {
	{
		"saghen/blink.cmp", -- completion engine
		version = "1.*", -- pinned release build, no Rust toolchain needed
		dependencies = { "rafamadriz/friendly-snippets" }, -- JSON snippet collection, feeds blink's snippet source
		event = { "InsertEnter", "CmdlineEnter" }, -- lazy-load only when you actually need completion
		opts = {
			keymap = { preset = "super-tab" }, -- Tab/S-Tab cycle+accept, closest to VSCode/JetBrains muscle memory
			completion = {
				documentation = { auto_show = true }, -- show docs popup for the currently selected item
			},
			signature = { enabled = true }, -- function signature help while typing args
			sources = {
				default = { "lsp", "path", "snippets", "buffer" }, -- completion sources, in priority order
			},
		},
	},
}
