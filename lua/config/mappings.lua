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
--
--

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

-- See `:help telescope.builtin`
local builtin = require("telescope.builtin")
vim.keymap.set("n", "<leader>sh", builtin.help_tags, { desc = "[S]earch [H]elp" })
vim.keymap.set("n", "<leader>sk", builtin.keymaps, { desc = "[S]earch [K]eymaps" })
vim.keymap.set("n", "<leader>sf", builtin.find_files, { desc = "[S]earch [F]iles" })
vim.keymap.set("n", "<leader>ss", builtin.builtin, { desc = "[S]earch [S]elect Telescope" })
vim.keymap.set("n", "<leader>sw", builtin.grep_string, { desc = "[S]earch current [W]ord" })
vim.keymap.set("n", "<leader>sg", builtin.live_grep, { desc = "[S]earch by [G]rep" })
vim.keymap.set("n", "<leader>sd", builtin.diagnostics, { desc = "[S]earch [D]iagnostics" })
vim.keymap.set("n", "<leader>sr", builtin.resume, { desc = "[S]earch [R]esume" })
vim.keymap.set("n", "<leader>s.", builtin.oldfiles, { desc = '[S]earch Recent Files ("." for repeat)' })
vim.keymap.set("n", "<leader><leader>", builtin.buffers, { desc = "[ ] Find existing buffers" })

-- Slightly advanced example of overriding default behavior and theme
vim.keymap.set("n", "<leader>/", function()
	-- You can pass additional configuration to Telescope to change the theme, layout, etc.
	builtin.current_buffer_fuzzy_find(require("telescope.themes").get_dropdown({
		winblend = 10,
		previewer = false,
	}))
end, { desc = "[/] Fuzzily search in current buffer" })

-- It's also possible to pass additional configuration options.
--  See `:help telescope.builtin.live_grep()` for information about particular keys
vim.keymap.set("n", "<leader>s/", function()
	builtin.live_grep({
		grep_open_files = true,
		prompt_title = "Live Grep in Open Files",
	})
end, { desc = "[S]earch [/] in Open Files" })

-- Shortcut for searching your Neovim configuration files
vim.keymap.set("n", "<leader>sn", function()
	builtin.find_files({ cwd = vim.fn.stdpath("config") })
end, { desc = "[S]earch [N]eovim files" })

local map = function(keys, func, desc, mode)
	mode = mode or "n"
	vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = "LSP: " .. desc })
end

-- BREADTUBE STUFF

-- buffers
-- map("n", "<S-l>", ":bnext<CR>")
-- map("n", "<S-h>", ":bprevious<CR>")
-- map("n", "<leader>q", ":BufferClose<CR>")
-- map("n", "<leader>Q", ":BufferClose!<CR>")
-- map("n", "<leader>U", "::bufdo bd<CR>") --close all
-- map('n', '<leader>vs', ':vsplit<CR>:bnext<CR>') --ver split + open next buffer

-- buffer position nav + reorder
-- map('n', '<AS-h>', '<Cmd>BufferMovePrevious<CR>')
-- map('n', '<AS-l>', '<Cmd>BufferMoveNext<CR>')
-- map('n', '<A-1>', '<Cmd>BufferGoto 1<CR>')
-- map('n', '<A-2>', '<Cmd>BufferGoto 2<CR>')
-- map('n', '<A-3>', '<Cmd>BufferGoto 3<CR>')
-- map('n', '<A-4>', '<Cmd>BufferGoto 4<CR>')
-- map('n', '<A-5>', '<Cmd>BufferGoto 5<CR>')
-- map('n', '<A-6>', '<Cmd>BufferGoto 6<CR>')
-- map('n', '<A-7>', '<Cmd>BufferGoto 7<CR>')
-- map('n', '<A-8>', '<Cmd>BufferGoto 8<CR>')
-- map('n', '<A-9>', '<Cmd>BufferGoto 9<CR>')
-- map('n', '<A-0>', '<Cmd>BufferLast<CR>')
-- map('n', '<A-p>', '<Cmd>BufferPin<CR>')

-- windows - ctrl nav, fn resize
-- map("n", "<C-h>", "<C-w>h")
-- map("n", "<C-j>", "<C-w>j")
-- map("n", "<C-k>", "<C-w>k")
-- map("n", "<C-l>", "<C-w>l")
-- map("n", "<F5>", ":resize +2<CR>")
-- map("n", "<F6>", ":resize -2<CR>")
-- map("n", "<F7>", ":vertical resize +2<CR>")
-- map("n", "<F8>", ":vertical resize -2<CR>")

-- fzf and grep
-- map("n", "<leader>f", ":lua require('fzf-lua').files()<CR>") --search cwd
-- map("n", "<leader>Fh", ":lua require('fzf-lua').files({ cwd = '~/' })<CR>") --search home
-- map("n", "<leader>Fc", ":lua require('fzf-lua').files({ cwd = '~/.config' })<CR>") --search .config
-- map("n", "<leader>Fl", ":lua require('fzf-lua').files({ cwd = '~/.local/src' })<CR>") --search .local/src
-- map("n", "<leader>Ff", ":lua require('fzf-lua').files({ cwd = '..' })<CR>") --search above
-- map("n", "<leader>Fr", ":lua require('fzf-lua').resume()<CR>") --last search
-- map("n", "<leader>g", ":lua require('fzf-lua').grep()<CR>") --grep
-- map("n", "<leader>G", ":lua require('fzf-lua').grep_cword()<CR>") --grep word under cursor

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

-- decisive csv
-- map("n", "<leader>csa", ":lua require('decisive').align_csv({})<cr>")
-- map("n", "<leader>csA", ":lua require('decisive').align_csv_clear({})<cr>")
-- map("n", "[c", ":lua require('decisive').align_csv_prev_col()<cr>")
-- map("n", "]c", ":lua require('decisive').align_csv_next_col()<cr>")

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
