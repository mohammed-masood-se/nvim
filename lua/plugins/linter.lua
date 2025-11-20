return {
	"nvimtools/none-ls.nvim",
	dependencies = { "williamboman/mason.nvim" },
	config = function()
		local null_ls = require("null-ls")
		local b = null_ls.builtins
		null_ls.setup({
			-- Configure sources (Linters and other helpers)
			sources = {
				-- Linter for Lua (Requires luacheck binary installed via Mason)
				-- This runs alongside diagnostics from lua_ls
				b.diagnostics.luacheck,
				-- Linter for JavaScript/TypeScript (Requires eslint_d binary installed via Mason)
				-- Note: 'eslint_d' is a faster daemon version of eslint.
				b.diagnostics.eslint_d,
			},
			-- You can customize how frequently these run:
			on_attach = function(client)
				if client.name == "null-ls" then
					-- Run diagnostics as you type (less common for null-ls)
					client.server_capabilities.document_formatting = false
				end
			end,
		})

		-- Keybind to view diagnostic error under cursor
		vim.keymap.set("n", "<leader>?", vim.diagnostic.open_float, { desc = "Show diagnostic error" })
	end,
}
