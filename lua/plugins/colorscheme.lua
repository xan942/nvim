return {
	{
		name = "dynamic-theme",
		dir = vim.fn.stdpath("config"),
		priority = 1000,
		config = function()
			local theme_file = vim.fn.stdpath("config") .. "/current-theme"
			local f = io.open(theme_file, "r")
			local theme = f and vim.trim(f:read("*l")) or "habamax"
			if f then
				f:close()
			end
			local ok = pcall(vim.cmd.colorscheme, theme)
			if not ok then
				-- habamax ships built into nvim itself — no colors/*.lua file dependency,
				-- so this fallback can never fail even if colors/ only has the live
				-- theme-set-current.lua in it.
				vim.notify("Theme '" .. theme .. "' not found, falling back to habamax", vim.log.levels.WARN)
				vim.cmd.colorscheme("habamax")
			end
		end,
	},
}
