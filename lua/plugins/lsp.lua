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

			local lspconfig = require("lspconfig")
			local capabilities = require("blink.cmp").get_lsp_capabilities()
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
				automatic_enable = { exclude = { "jdtls" } }, -- automatic_enable defaults to true and calls vim.lsp.enable() directly, bypassing the `handlers` skip-guard below entirely — this was spawning a second, misconfigured jdtls client (no mason path, no debug bundles) alongside the one ftplugin/java.lua starts correctly
				automatic_installation = true,
				-- handlers moved into setup() — setup_handlers() removed in mason-lspconfig v2
				handlers = {
					function(server_name)
						if server_name ~= "jdtls" then -- nvim-jdtls (ftplugin/java.lua) starts jdtls itself, with debug/test bundles
							lspconfig[server_name].setup({
								capabilities = capabilities,
							})
						end
					end,

					["lua_ls"] = function()
						lspconfig.lua_ls.setup({
							capabilities = capabilities,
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
					end,
				},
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
					map("[d", vim.diagnostic.goto_prev, "Previous diagnostic")
					map("]d", vim.diagnostic.goto_next, "Next diagnostic")
				end,
			})
		end,
	},
}
