local map = vim.keymap.set
-- map(mode, key, action, opts)
-- mode: "n"=normal, "v"=visual, "i"=insert, "x"=visual-block

-- File operations
map("n", "<leader>w", "<cmd>w<cr>",  { desc = "Save file" })
map("n", "<leader>q", "<cmd>q<cr>",  { desc = "Quit" })

-- Window navigation (Ctrl+hjkl instead of Ctrl+W then hjkl)
map("n", "<C-h>", "<C-w>h", { desc = "Move to left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Move to window below" })
map("n", "<C-k>", "<C-w>k", { desc = "Move to window above" })
map("n", "<C-l>", "<C-w>l", { desc = "Move to right window" })

-- Stay in visual mode after indenting (default behavior exits visual mode)
map("v", "<", "<gv", { desc = "Indent left and reselect" })
map("v", ">", ">gv", { desc = "Indent right and reselect" })

-- Move selected lines up/down with Alt+j/k
map("n", "<A-j>", ":m .+1<CR>==",        { desc = "Move line down" })
map("n", "<A-k>", ":m .-2<CR>==",        { desc = "Move line up" })
map("v", "<A-j>", ":m '>+1<CR>gv=gv",   { desc = "Move selection down" })
map("v", "<A-k>", ":m '<-2<CR>gv=gv",   { desc = "Move selection up" })

-- Escape clears search highlight
map("n", "<Esc>", "<cmd>nohl<cr>", { desc = "Clear search highlight" })
