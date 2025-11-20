return {
	"neovim/nvim-lspconfig",
	dependencies = {
		"williamboman/mason.nvim",
		"williamboman/mason-lspconfig.nvim",
	},
	config = function()
		require("mason").setup({})

		require("mason-lspconfig").setup({
			-- Automatically install these servers
			ensure_installed = {
				-- LSP
				"lua_ls",
				"gopls",
				"ts_ls",
				"pyright",
				"html",
				"cssls",
				"jsonls",
				-- Formatters
				"stylua",
				-- "prettier", install prettier manuall since mason does not manage it
			},
		})

		-- 4. Enable the servers (The Neovim 0.11+ way)
		-- Mason adds the installed servers to your PATH, so
		-- vim.lsp.enable can now find them.
		local servers = {
			"lua_ls",
			"gopls",
			"ts_ls",
			"pyright",
			"html",
			"cssls",
			"jsonls",
		}

		-- OPTIONAL: If you want the Lua error "undefined global 'vim'" to go away:
		vim.lsp.config["lua_ls"] = {
			settings = {
				Lua = {
					diagnostics = { globals = { "vim" } },
				},
			},
		}

		vim.lsp.enable(servers)
	end,
}
