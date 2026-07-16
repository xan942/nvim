-- dosini.vim (used by both filetype=systemd and filetype=dosini) links its
-- "value" side of every key=value line to the String highlight group, which
-- this config pins to red for real code strings. That reads every .service/
-- .ini value line (Description=, ExecStart=, etc.) as red instead of normal
-- text. dosiniValue only exists in buffers using dosini.vim's syntax, so a
-- single global override is safe -- no crosstalk with real code strings.
local M = {}

local autocmd_registered = false

function M.setup()
	local function fix()
		local normal_fg = vim.api.nvim_get_hl(0, { name = "Normal" }).fg
		if not normal_fg then
			return
		end
		vim.api.nvim_set_hl(0, "dosiniValue", { fg = normal_fg })
	end
	fix()

	if not autocmd_registered then
		autocmd_registered = true
		vim.api.nvim_create_autocmd("ColorScheme", { callback = fix })
	end
end

return M
