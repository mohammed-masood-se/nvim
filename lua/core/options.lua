-- --- 1. Core Editing & Visibility ---

-- Line Numbers
vim.opt.number = true -- Make line numbers default
vim.opt.relativenumber = true -- Set relative numbered lines
vim.opt.signcolumn = "yes" -- Always show the sign column for LSP/Diagnostics
vim.opt.cursorline = true -- Highlight the current line

-- Text Wrapping
vim.opt.wrap = false -- Display lines as one long line
vim.opt.linebreak = true -- Companion to wrap, don't split words

-- UI Spacing
vim.opt.scrolloff = 10 -- Minimal number of screen lines to keep above and below the cursor
vim.opt.sidescrolloff = 8 -- Minimal number of screen columns to keep on the sides

-- --- 2. Tabs & Indentation (Consistent 2-Space Standard) ---

vim.opt.shiftwidth = 2 -- The number of spaces inserted for each indentation
vim.opt.tabstop = 2 -- Insert 2 spaces for a hard tab
vim.opt.softtabstop = 2 -- Spaces for editing operations (Backspace/Tab)
vim.opt.expandtab = true -- Convert tabs to spaces (Essential for consistent 2-space style)

-- --- 3. Search Configuration ---

vim.opt.ignorecase = true -- Case-insensitive searching
vim.opt.smartcase = true -- Smart case (Overrides ignorecase if search contains a capital letter)
vim.opt.hlsearch = true -- Set highlight on search
vim.opt.inccommand = "split" -- Shows command effects incrementally in a split window

-- --- 4. System & Performance ---

vim.opt.clipboard = "unnamedplus" -- Sync clipboard between OS and Neovim.

vim.opt.swapfile = false -- Disable swap files (performance boost)
vim.opt.backup = false -- Disable backup files
vim.opt.writebackup = false -- Disable write backup (part of the performance trio)
vim.opt.undofile = true -- Save undo history (undo/redo works across sessions)

vim.opt.updatetime = 250 -- Time in ms to wait before updating swap/undo files/triggers (LSP)
vim.opt.timeoutlen = 300 -- Time in ms to wait for a mapped sequence (keep short for responsiveness)

-- --- 5. Visuals & Modern UI ---

vim.opt.termguicolors = true -- Set termguicolors to enable true color support (REQUIRED for modern themes)
vim.opt.cmdheight = 1 -- Reset to 1. Setting it to 0 is possible but can hide important messages.
vim.opt.showmode = false -- Hide the default -- INSERT -- message (since statusline shows it)
vim.opt.showtabline = 0 -- Hide the tabline (unless you start using tabs, then 1 or 2 is better)
vim.opt.confirm = true -- Prompts for confirmation when closing unsaved buffers

-- List Characters (For showing invisible characters)
vim.opt.list = true
vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

-- Window Splits
vim.opt.splitbelow = true -- Horizontal splits go below
vim.opt.splitright = true -- Vertical splits go right

-- Global variable for Nerd Fonts
vim.g.have_nerd_font = true
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
