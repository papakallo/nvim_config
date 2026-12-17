-- mappings, including plugins

local function map(m, k, v)
	vim.keymap.set(m, k, v, { noremap = true, silent = true })
end

-- set leader
map("", "<Space>", "<Nop>")
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Clear highlights on search when pressing <Esc> in normal mode
--  See `:help hlsearch`
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")

-- Diagnostic keymaps
vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Open diagnostic [Q]uickfix list" })

-- Exit terminal mode in the builtin terminal with a shortcut that is a bit easier
-- for people to discover. Otherwise, you normally need to press <C-\><C-n>, which
-- is not what someone will guess without a bit more experience.

-- TIP: Disable arrow keys in normal mode
-- vim.keymap.set('n', '<left>', '<cmd>echo "Use h to move!!"<CR>')
-- vim.keymap.set('n', '<right>', '<cmd>echo "Use l to move!!"<CR>')
-- vim.keymap.set('n', '<up>', '<cmd>echo "Use k to move!!"<CR>')
-- vim.keymap.set('n', '<down>', '<cmd>echo "Use j to move!!"<CR>')

-- NOTE: This won't work in all terminal emulators/tmux/etc. Try your own mapping
-- or just use <C-\><C-n> to exit terminal mode
vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

--  See `:help wincmd` for a list of all window commands
vim.keymap.set("n", "<C-h>", "<C-w><C-h>", { desc = "Move focus to the left window" })
vim.keymap.set("n", "<C-l>", "<C-w><C-l>", { desc = "Move focus to the right window" })
vim.keymap.set("n", "<C-j>", "<C-w><C-j>", { desc = "Move focus to the lower window" })
vim.keymap.set("n", "<C-k>", "<C-w><C-k>", { desc = "Move focus to the upper window" })

-- BREADTUBE STUFF

-- buffers
map("n", "<S-l>", ":bnext<CR>")
map("n", "<S-h>", ":bprevious<CR>")
map("n", "<leader>q", ":BufferClose<CR>")
map("n", "<leader>Q", ":BufferClose!<CR>")
map("n", "<leader>U", "::bufdo bd<CR>") --close all
map("n", "<leader>vs", ":vsplit<CR>:bnext<CR>") --ver split + open next buffer

-- windows - ctrl nav, fn resize
map("n", "<C-h>", "<C-w>h")
map("n", "<C-j>", "<C-w>j")
map("n", "<C-k>", "<C-w>k")
map("n", "<C-l>", "<C-w>l")
map("n", "<F5>", ":resize +2<CR>")
map("n", "<F6>", ":resize -2<CR>")
map("n", "<F7>", ":vertical resize +2<CR>")
map("n", "<F8>", ":vertical resize -2<CR>")

-- fzf and grep
map("n", "<leader>f", ":lua require('fzf-lua').files()<CR>") --search cwd
map("n", "<leader>Fh", ":lua require('fzf-lua').files({ cwd = '~/' })<CR>") --search home
map("n", "<leader>Fc", ":lua require('fzf-lua').files({ cwd = '~/.config' })<CR>") --search .config
map("n", "<leader>Fl", ":lua require('fzf-lua').files({ cwd = '~/.local/src' })<CR>") --search .local/src
map("n", "<leader>Ff", ":lua require('fzf-lua').files({ cwd = '..' })<CR>") --search above
map("n", "<leader>Fr", ":lua require('fzf-lua').resume()<CR>") --last search
map("n", "<leader>g", ":lua require('fzf-lua').grep()<CR>") --grep
map("n", "<leader>G", ":lua require('fzf-lua').grep_cword()<CR>") --grep word under cursor

-- misc
-- map("n", "<leader>s", ":%s//g<Left><Left>") --replace all
-- map("n", "<leader>t", ":NvimTreeToggle<CR>") --open file explorer
-- map("n", "<leader>p", switch_theme) --cycle themes
-- map("n", "<leader>P", ":PlugInstall<CR>") --vim-plug
-- map('n', '<leader>z', ":lua require('FTerm').open()<CR>") --open term
-- map('t', '<Esc>', '<C-\\><C-n><CMD>lua require("FTerm").close()<CR>') --preserves session
-- map("n", "<leader>w", ":w<CR>") --write but one less key
-- map("n", "<leader>d", ":w ") --duplicate to new name
-- map("n", "<leader>x", "<cmd>!chmod +x %<CR>") --make a file executable
-- map("n", "<leader>mv", ":!mv % ") --move a file to a new dir
-- map("n", "<leader>R", ":so %<CR>") --reload neovim config
-- map("n", "<leader>u", ':silent !xdg-open "<cWORD>" &<CR>') --open a url under cursor
-- map("v", "<leader>i", "=gv") --auto indent
-- map("n", "<leader>W", ":set wrap!<CR>") --toggle wrap
-- map("n", "<leader>l", ":Twilight<CR>") --surrounding dim

-- map("n", "<leader>H", function() --toggle htop in term
--     _G.htop:toggle()
-- end)

-- map("n", "<leader>ma", function() --quick make in dir of buffer
-- 	local bufdir = vim.fn.expand("%:p:h")
-- 	vim.cmd("lcd " .. bufdir)
-- 	vim.cmd("!sudo make uninstall && sudo make clean install %")
-- end)
--
--
-- map("n", "<leader>nn", function() --toggle relative vs absolute line numbers
-- 	if vim.wo.relativenumber then
-- 		vim.wo.relativenumber = false
-- 		vim.wo.number = true
-- 	else
-- 		vim.wo.relativenumber = true
-- 	end
-- end)
