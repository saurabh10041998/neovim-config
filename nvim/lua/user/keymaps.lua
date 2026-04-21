vim.g.mapleader = " "

-- WINDOWS 
-- Vertical split
vim.keymap.set('n', '<leader>+', vim.cmd.vs)

--Horizontal split
vim.keymap.set('n', '<leader>-', vim.cmd.split)

-- Move to window above
vim.keymap.set('n', '<C-k>', '<C-w>k')

-- Move to window below
vim.keymap.set('n', '<C-j>', '<C-w>j')

--Move to window left
vim.keymap.set('n', '<C-h>', '<C-w>h')

--Move the window right
vim.keymap.set('n', '<C-l>', '<C-w>l')

-- Decrease current window height
vim.keymap.set('n', '<C-Up>', [[<cmd>horizontal resize+5<cr>]])

-- Increase the current window height
vim.keymap.set('n', '<C-Down>', [[<cmd>horizontal resize-5<cr>]])

-- Decrease the current window width
vim.keymap.set('n', '<C-Left>', [[<cmd>vertical resize-5<cr>]])

-- Increase the current window width
vim.keymap.set('n', '<C-Right>', [[<cmd>vertical resize+5<cr>]])

-- Close Window
vim.keymap.set('n', '<C-q>', vim.cmd.quit)


--TABS
--Open new tab
vim.keymap.set('n', '<C-t>', vim.cmd.tabnew)

--Close tab
vim.keymap.set('n', '<C-w>', vim.cmd.tabclose)

--Switch to previous tab
vim.keymap.set('n', '<C-p>', vim.cmd.tabprevious)

--Switch to next tab
vim.keymap.set('n', '<C-n>', vim.cmd.tabnext)


-- AUX
-- Omni complete
vim.keymap.set('i', '<Tab>', '<C-x><C-o>')

-- Save file on exit insert mode
vim.keymap.set('i', '<C-c>', '<Esc>:wa<CR>')

-- Save file on exit normal mode
vim.keymap.set('n', '<C-c>', '<Esc>:wa<CR>')

-- Show keymaps
vim.keymap.set('n', '<leader>?', vim.cmd.map)

-- Replace word under cursor
vim.keymap.set('n', '<leader>r', ':%s/<C-r><C-w>//g<Left><Left>')

-- Find file
vim.keymap.set('n', '<leader>f', ':find')

-- Netrw file explorer
vim.keymap.set('n', '<leader>e', ':Lex 30<CR>')

-- Toggle list
vim.keymap.set('n', '<F3>', ':set list!<CR>')

-- Toggle search
vim.keymap.set('n', '<F4>', ':set hls!<CR>')

-- VISUAL MODE
-- Replace
vim.keymap.set('v', '<leader>r', ':s/')

-- Yank selection to clipboard
vim.keymap.set('v', '<leader>y', '"+y')

-- Delete selection to void register
vim.keymap.set('v', '<leader>d', '"_d')

-- Delete selection to void register and Paste over it
vim.keymap.set('v', '<leader>p', '"_dP')

-- LOCATION LIST
-- Navigate through location list
vim.keymap.set('n', '<C-PageUp>', vim.cmd.lprev)
vim.keymap.set('n', '<C-PageDown>', vim.cmd.lnext)
