-- nvim-dap's session.lua calls vim.filetype.get_option() during debug-session start, which
-- resolves unset options by spinning up a nameless scratch buffer with filetype=java, running
-- ftplugin on it, then discarding it. Without this guard that scratch buffer's empty bufname
-- makes root_dir fall back to vim.fs.dirname("") == ".", and jdtls.start_or_attach spawns a
-- second client rooted at "." — its rootUri becomes "file://.", which JDT LS's strict URI
-- parser rejects ("URI has an authority component"), crashing that bogus client's initialize.
if vim.bo.buftype ~= "" or vim.api.nvim_buf_get_name(0) == "" then
  return
end

local jdtls = require("jdtls")

local mason_path = vim.fn.stdpath("data") .. "/mason/packages/"

-- jdtls needs a per-project workspace dir; reuse across sessions of the same project
local bufname = vim.api.nvim_buf_get_name(0)
local root_dir = vim.fs.root(0, { ".git", "mvnw", "gradlew", "pom.xml" }) or vim.fs.dirname(bufname) -- fall back to the file's own directory, not nvim's cwd — stable regardless of where nvim was launched from
local project_name = vim.fn.fnamemodify(root_dir, ":p:h:t")
local workspace_dir = vim.fn.stdpath("data") .. "/jdtls-workspace/" .. project_name

-- debug (java-debug) and test (java-test) bundles, installed via mason-tool-installer (Phase 4)
local bundles = {}
vim.list_extend(
	bundles,
	vim.split(
		vim.fn.glob(mason_path .. "java-debug-adapter/extension/server/com.microsoft.java.debug.plugin-*.jar"),
		"\n"
	)
)
vim.list_extend(bundles, vim.split(vim.fn.glob(mason_path .. "java-test/extension/server/*.jar"), "\n"))

local config = {
	cmd = {
		mason_path .. "jdtls/bin/jdtls",
		"-data",
		workspace_dir,
	},
	root_dir = root_dir,
	settings = {
		java = {
			-- style backup for when conform falls back to jdtls's own formatter
			-- (google-java-format is the primary formatter; see conform.lua)
			format = {
				settings = {
					url = "https://raw.githubusercontent.com/google/styleguide/gh-pages/eclipse-java-google-style.xml",
					profile = "GoogleStyle",
				},
			},
		},
	},
	init_options = {
		bundles = bundles,
	},
	on_attach = function(_, bufnr)
		jdtls.setup_dap({ hotcodereplace = "auto" }) -- plugs Java into the same nvim-dap/<F5> flow as Phase 7
		require("jdtls.dap").setup_dap_main_class_configs() -- populates dap.configurations.java by scanning the project for main methods

		-- fallback: guarantees at least one config exists even if the scan above found nothing
		-- (loose files / not-yet-finished indexing) — prompts for the FQCN instead of failing
		local dap = require("dap")
		dap.configurations.java = dap.configurations.java or {}
		table.insert(dap.configurations.java, {
			type = "java",
			request = "launch",
			name = "Launch Current File (prompt for main class)",
			mainClass = function()
				return vim.fn.input("Main class (fully qualified): ", "", "file")
			end,
			console = "integratedTerminal", -- routes stdout/stdin through dapui's console panel instead of a non-interactive default — matches what jdtls's own auto-scanned configs set (jdtls/dap.lua:646)
		})

		local map = function(keys, fn, desc)
			vim.keymap.set("n", keys, fn, { buffer = bufnr, desc = desc })
		end
		map("<leader>dtc", jdtls.test_class, "Debug: Test class")
		map("<leader>dtm", jdtls.test_nearest_method, "Debug: Test nearest method")
		map("<leader>ro", jdtls.organize_imports, "Organize imports")
		map("<leader>rv", jdtls.extract_variable, "Extract variable")
		map("<leader>rM", jdtls.extract_method, "Extract method")
	end,
}

jdtls.start_or_attach(config)
