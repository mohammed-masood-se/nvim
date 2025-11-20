-- --- 1. Global Setup ---
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- --- 2. General Navigation & UI ---

-- Clear search highlights with <Esc>
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear Search Highlights" })

-- Better way to delete characters without yanking to the register
vim.keymap.set("n", "x", '"_x', { desc = "Delete character without yanking" })

-- Center view when searching next/previous occurrence
vim.keymap.set("n", "n", "nzzzv", { desc = "Center view after search next" })
vim.keymap.set("n", "N", "Nzzzv", { desc = "Center view after search prev" })

-- Toggle line wrapping (good for reading docs/long log lines)
vim.keymap.set("n", "<leader>lw", ":set wrap!<CR>", { desc = "Toggle [L]ine [W]rap" })

-- --- 3. Window & Split Management ---

-- Split creation
vim.keymap.set("n", "<leader>sv", "<C-w>v", { desc = "[S]plit [V]ertical" })
vim.keymap.set("n", "<leader>sh", "<C-w>s", { desc = "[S]plit [H]orizontal" })
vim.keymap.set("n", "<leader>se", "<C-w>=", { desc = "[S]plit [E]qual" })
vim.keymap.set("n", "<leader>sc", "<cmd>close<CR>", { desc = "[S]plit [C]lose" }) -- Use cmd for cleaner command-line

-- Window movement (Your existing C-h/j/k/l are excellent and preserved)
vim.keymap.set("n", "<C-h>", "<C-w><C-h>", { desc = "Move focus to the left window" })
vim.keymap.set("n", "<C-l>", "<C-w><C-l>", { desc = "Move focus to the right window" })
vim.keymap.set("n", "<C-j>", "<C-w><C-j>", { desc = "Move focus to the lower window" })
vim.keymap.set("n", "<C-k>", "<C-w><C-k>", { desc = "Move focus to the upper window" })

-- Resize with C-Arrow Keys (more common and less conflict-prone than just Arrow Keys)
vim.keymap.set("n", "<C-Up>", ":resize -2<CR>", { desc = "Resize window up" })
vim.keymap.set("n", "<C-Down>", ":resize +2<CR>", { desc = "Resize window down" })
vim.keymap.set("n", "<C-Left>", ":vertical resize -2<CR>", { desc = "Resize window left" })
vim.keymap.set("n", "<C-Right>", ":vertical resize +2<CR>", { desc = "Resize window right" })

-- --- 4. Text Manipulation & Visual Mode ---

-- Move block up or down in visual mode (Kept your smart mapping)
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move block down" })
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move block up" })

-- Stay in indent mode (Kept your smart mapping)
vim.keymap.set("v", "<", "<gv", { desc = "Indent left and keep visual selection" })
vim.keymap.set("v", ">", ">gv", { desc = "Indent right and keep visual selection" })

-- Global substitute/replace word under cursor (Kept your useful mapping)
vim.keymap.set(
	"n",
	"<leader>sw",
	[[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gc<Left><Left><Left>]],
	{ desc = "[S]ubstitute [W]ord" }
)

-- --- 5. Terminal (Optimized) ---

-- Open terminal in horizontal split
vim.keymap.set("n", "<leader>to", "<cmd>split | term<CR>", { desc = "[T]erminal [O]pen Split" })
-- Exit terminal mode with C-\ C-n (standard) or your existing Esc Esc mapping
vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

-- --- 6. Autocmds (Highlight Yank) ---

-- Autocmd for highlighting when yanking (copying) text
vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking (copying) text",
	group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
	callback = function()
		vim.highlight.on_yank() -- Corrected function name to the modern vim.highlight
	end,
})

-- --- 7. LSP/Diagnostic/Code Keymaps (CRITICAL EXPANSION) ---

-- We define LSP keymaps inside the LspAttach autocmd, but here are the general ones:
vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(event)
		-- Helper function for defining buffer-local keymaps
		local map = function(keys, func, desc)
			vim.keymap.set("n", keys, func, { buffer = event.buf, desc = desc })
		end

		-- LSP NAVIGATION
		map("K", vim.lsp.buf.hover, "Hover Documentation")
		map("gD", vim.lsp.buf.declaration, "Go to Declaration")
		-- 'gd' and 'gi' will be handled by Telescope (as per your lsp.lua)

		-- LSP CODE ACTIONS/REFACTORING
		map("<leader>ca", vim.lsp.buf.code_action, "Code [A]ction")
		map("<leader>rn", vim.lsp.buf.rename, "[R]e[n]ame")

		-- FORMATTING (Handled by conform.nvim, but useful for manual format)
		map("<leader>f", function()
			vim.lsp.buf.format({ async = true })
		end, "[F]ormat Buffer")

		-- DIAGNOSTICS (Essential for Go/TS error fixing)
		map("[d", vim.diagnostic.goto_prev, "Previous Diagnostic")
		map("]d", vim.diagnostic.goto_next, "Next Diagnostic")
		map("<leader>d", vim.diagnostic.open_float, "Open Float Diagnostic") -- Changed from <leader>? to <leader>d
	end,
})
