-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
local map = vim.keymap.set

-- start and end of line

-- map({ "n", "x" }, "H", "_")
-- map({ "n", "x" }, "L", "$")

-- moving lines around on mac
map("n", "∆", "<cmd>execute 'move .+' . v:count1<cr>==", { desc = "Move Down" })
map("n", "˚", "<cmd>execute 'move .-' . (v:count1 + 1)<cr>==", { desc = "Move Up" })
map("i", "∆", "<esc><cmd>m .+1<cr>==gi", { desc = "Move Down" })
map("i", "˚", "<esc><cmd>m .-2<cr>==gi", { desc = "Move Up" })
map("v", "∆", ":<C-u>execute \"'<,'>move '>+\" . v:count1<cr>gv=gv", { desc = "Move Down" })
map("v", "˚", ":<C-u>execute \"'<,'>move '<-\" . (v:count1 + 1)<cr>gv=gv", { desc = "Move Up" })
map("t", "<C-w>", [[<C-\><C-n><C-w>]])
map("n", "gl", "<cmd>lua vim.diagnostic.open_float()<CR>", { desc = "open errors" })
map("n", "<D-p>", LazyVim.pick("files"), { desc = "Find Files (Root Dir)" })
