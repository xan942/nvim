local rnu_group = vim.api.nvim_create_augroup("visual_relativenumber", { clear = true })

-- \22 is Ctrl-V (0x16), the blockwise-visual mode() prefix
local function sync_relativenumber()
  vim.wo.relativenumber = vim.fn.mode():match("^[vV\22]") ~= nil
end

vim.api.nvim_create_autocmd("ModeChanged", {
  group = rnu_group,
  pattern = { "*:[vV\22]*", "[vV\22]*:*" },
  callback = sync_relativenumber,
})

-- ModeChanged can miss the transition out of Visual mode when it's ended via a
-- mouse click on the same cursor position, or via an operator that ends Visual
-- internally (do_pending_operator) — https://github.com/neovim/neovim/issues/32092.
-- Recomputing from mode() on these events self-heals any missed transition.
vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI", "WinEnter", "FocusGained" }, {
  group = rnu_group,
  callback = sync_relativenumber,
})
