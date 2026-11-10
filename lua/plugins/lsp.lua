return {
	{
		"williamboman/mason-lspconfig.nvim",
		dependencies = {
			"williamboman/mason.nvim",
			"neovim/nvim-lspconfig",
			"saghen/blink.cmp",
		},
		event = { "BufReadPre", "BufNewFile" },
		config = function()
			require("mason").setup()

			-- Server config uses Neovim 0.11+'s native vim.lsp.config(); mason-lspconfig v2
			-- only installs servers and calls vim.lsp.enable() on them (automatic_enable).
			-- It has no `handlers` option, so per-server settings must be registered here,
			-- before mason-lspconfig.setup() enables anything.
			vim.lsp.config("*", {
				capabilities = require("blink.cmp").get_lsp_capabilities(), -- advertise blink.cmp's completion features to every server
			})

			vim.lsp.config("lua_ls", {
				settings = {
					Lua = {
						runtime = { version = "LuaJIT" },
						diagnostics = { globals = { "vim" } },
						workspace = {
							library = vim.api.nvim_get_runtime_file("", true),
							checkThirdParty = false,
						},
						telemetry = { enable = false },
					},
				},
			})

			require("mason-lspconfig").setup({
				ensure_installed = {
					"lua_ls", -- Lua
					"bashls", -- Bash
					"pyright", -- Python
					"ts_ls", -- JavaScript / TypeScript
					"jsonls", -- JSON
					"yamlls", -- YAML
					"clangd", -- C / C++
					"jdtls", -- Java
				},
				-- jdtls is started by nvim-jdtls (ftplugin/java.lua) with the debug/test bundles;
				-- letting automatic_enable start it too would spawn a second, bare jdtls client
				automatic_enable = { exclude = { "jdtls" } },
			})

			vim.api.nvim_create_autocmd("LspAttach", {
				callback = function(ev)
					local map = function(keys, fn, desc)
						vim.keymap.set("n", keys, fn, { buffer = ev.buf, desc = desc })
					end
					local lsp = vim.lsp.buf

					map("gd", lsp.definition, "Go to definition")
					map("gD", lsp.declaration, "Go to declaration")
					map("gr", lsp.references, "Find references")
					map("gi", lsp.implementation, "Go to implementation")
					map("K", lsp.hover, "Hover documentation")
					map("<leader>rn", lsp.rename, "Rename symbol")
					map("<leader>ca", lsp.code_action, "Code action")
					map("<leader>ld", vim.diagnostic.open_float, "Show diagnostic")
					map("[d", function() vim.diagnostic.jump({ count = -1, float = true }) end, "Previous diagnostic")
					map("]d", function() vim.diagnostic.jump({ count = 1, float = true }) end, "Next diagnostic")
				end,
			})
		end,
	},
}
