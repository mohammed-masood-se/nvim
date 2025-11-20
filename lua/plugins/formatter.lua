return {
	"stevearc/conform.nvim",
	event = { "BufWritePre" }, -- Load this plugin when we save a file
	cmd = { "ConformInfo" }, -- Or when we run this command
	opts = {
		-- Define which formatters to use for which filetype
		formatters_by_ft = {
			lua = { "stylua" }, -- Use the specialized StyLua tool
			javascript = { "prettier" },
			typescript = { "prettier" },
			html = { "prettier" },
			css = { "prettier" },
			json = { "prettier" },
			go = { "goimports" },
		},
		-- Enable "Format on Save"
		format_on_save = {
			timeout_ms = 500,
			lsp_fallback = true, -- If no formatter is defined (like for Go), use the LSP!
		},
	},
}
