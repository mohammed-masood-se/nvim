return {
	"nvim-treesitter/nvim-treesitter",
	build = ":TSUpdate",

	config = function()
		require("nvim-treesitter.configs").setup({
			highlight = {
				enable = true,
				additional_vim_regex_highlighting = false,
			},
			auto_install = true,
			indent = { enable = true },
			ensure_installed = {
				"lua",
				"json",
				"go",
				"javascript",
				"typescript",
				"python",
				"dockerfile",
				"make",
				"html",
				"css",
				"markdown",
				"graphql",
				"yaml",
			},
		})
	end,
}
