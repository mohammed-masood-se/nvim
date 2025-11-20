return {
	"hrsh7th/nvim-cmp",
	dependencies = {
		-- 1. LSP Source: Gets suggestions from gopls, lua_ls, etc.
		"hrsh7th/cmp-nvim-lsp",
		-- 2. Buffer Source: Gets suggestions from words in your current files
		"hrsh7th/cmp-buffer",
	},
	config = function()
		local cmp = require("cmp")

		cmp.setup({
			sources = {
				{ name = "nvim_lsp" }, -- From LSPs (gopls, lua_ls, etc.)
				{ name = "buffer" }, -- From words in the current buffer
			},

			completion = {
				-- Always select the first item, making completion faster
				completeopt = "menu,menuone,noselect",
			},

			-- Keybindings
			mapping = cmp.mapping.preset.insert({
				["<C-k>"] = cmp.mapping.select_prev_item(), -- Select previous item in the menu
				["<C-j>"] = cmp.mapping.select_next_item(), -- Select next item in the menu
				-- <CR> (Enter) to confirm and insert the selected item
				["<CR>"] = cmp.mapping.confirm({ select = true }),
				-- <Tab> simply selects the next item or falls back to standard tab behavior
				["<Tab>"] = cmp.mapping(function(fallback)
					if cmp.visible() then
						cmp.select_next_item()
					else
						fallback()
					end
				end, { "i", "s" }),
			}),

			-- Show the source (gopls, buffer, etc.) next to the suggestion
			formatting = {
				format = function(entry, vim_item)
					-- This line adds the source name to the right of the suggestion
					vim_item.kind = string.format("%s (%s)", vim_item.kind, entry.source.name)
					return vim_item
				end,
			},
		})
	end,
}
