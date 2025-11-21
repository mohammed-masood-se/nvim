return {
	"hrsh7th/nvim-cmp",
	dependencies = {
		-- 1. LSP Source: Gets suggestions from gopls, lua_ls, etc.
		"hrsh7th/cmp-nvim-lsp",
		-- 2. Buffer Source: Gets suggestions from words in your current files
		"hrsh7th/cmp-buffer",
		"hrsh7th/cmp-nvim-lsp-signature-help",
	},
	config = function()
		local cmp = require("cmp")

		cmp.setup({
			sources = {
				{ name = "nvim_lsp" }, -- From LSPs (gopls, lua_ls, etc.)
				{ name = "buffer" }, -- From words in the current buffer
				{ name = "nvim_lsp_signature_help" }, -- For function params help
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
					local source_name = entry.source.name

					-- Check if the source is the signature help source
					if source_name == "nvim_lsp_signature_help" then
						vim_item.kind = ""
						vim_item.word = ""
						vim_item.abbr = ""
						return vim_item
					end

					-- For all other sources (nvim_lsp, buffer, etc.), add the source name
					vim_item.kind = string.format("%s (%s)", vim_item.kind, source_name)
					return vim_item
				end,
			},
		})
	end,
}
