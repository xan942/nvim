-- Colorscheme: base16-nvim, fed a palette from an optional generated module.
--
-- If lua/matugen.lua exists (written by Noctalia's "neovim" template, or any
-- matugen setup targeting the same path), its palette is applied and
-- live-reloaded whenever the generator sends nvim a SIGUSR1. If it doesn't
-- exist, falls back to nvim's built-in habamax -- so a fresh clone works on
-- any machine with no external theming tool. lua/matugen.lua is gitignored:
-- it's machine-generated output, rewritten on every palette change.
return {
	{
		"RRethy/base16-nvim",
		lazy = false,
		priority = 1000, -- load before every other plugin so they see the final colors
		config = function()
			local base16 = require("base16-colorscheme")

			-- base16-nvim's setup() neither sets vim.g.colors_name nor fires the
			-- ColorScheme event, so anything that re-derives its colors on that
			-- event (lualine's "auto" theme, bufferline, indent-blankline, ...)
			-- would miss both the startup palette and every live reload. Wrap
			-- setup() once: matugen.lua calls it again on each reload, so the
			-- wrapper covers reloads too.
			if not base16._colorscheme_event_wrapped then
				local setup = base16.setup
				base16.setup = function(...)
					setup(...)
					vim.g.colors_name = "base16-matugen"
					vim.api.nvim_exec_autocmds("ColorScheme", { pattern = "base16-matugen", modeline = false })
				end
				base16._colorscheme_event_wrapped = true
			end

			local ok, matugen = pcall(require, "matugen")
			if ok then
				matugen.setup()
			else
				vim.cmd.colorscheme("habamax")
			end
		end,
	},
}
