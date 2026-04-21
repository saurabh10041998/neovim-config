vim.opt.shortmess = "I"    	-- Remove splash screen
vim.opt.cursorline = true  	-- Show cursor line
vim.opt.number = true 		-- Show line number
vim.opt.wrap = false 		-- Do not wrap text
vim.opt.complete = "."		-- Only use current buffer for autocomplete
-- Show menu even with one entry only, do not select nor insert, and show preview
vim.opt.completeopt = "menuone,noselect,noinsert,preview"
vim.opt.pumheight = 10 		-- Menu height (number of lines)

-- Indentation options
vim.opt.smartindent = true	-- Smart indent
vim.opt.autoindent = true	-- Auto indent
vim.opt.tabstop = 2		-- Set tab as two spaces
vim.opt.shiftwidth = 2		-- indent using two column
vim.opt.expandtab = true	-- Uses spaces instead of tabs

vim.opt.undofile = true     -- Enable undo files
vim.opt.splitbelow = true   -- Create new horizontal window below
vim.opt.splitright = true   -- Create new vertical windows to right
vim.opt.hlsearch = true     -- Highlight search
vim.opt.incsearch = true    -- Incremental search
vim.opt.exrc = true         -- Add support for local .nvim.lua configuration
vim.opt.mouse = ""          -- Disable mouse
vim.opt.termguicolors = true -- Enable gui colors extension

-- Set path to current working directory
vim.opt.path = ""..vim.fn.getcwd()..","..vim.fn.getcwd().."/**"


