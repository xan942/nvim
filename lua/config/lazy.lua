-- lazy.nvim installs itself here on first run
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
-- stdpath("data") = ~/.local/share/nvim on Linux

-- If lazy.nvim isn't installed yet, clone it from GitHub
if not vim.uv.fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none", -- shallow clone: skip git object blobs (faster)
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable", -- use the stable release branch
		lazypath,
	})
end

-- Prepend lazy.nvim to the runtime path so nvim can find it
vim.opt.rtp:prepend(lazypath)

-- Load lazy and point it at the plugins/ directory
require("lazy").setup("plugins", {
	checker = { enabled = true, notify = false }, -- silently check for plugin updates
	change_detection = { notify = false }, -- don't nag when config files change
})
