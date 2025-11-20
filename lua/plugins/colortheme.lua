return {
	"rose-pine/neovim",
	name = "rose-pine",

	config = function()
		require("rose-pine").setup({
			variant = "main",
			dark_variant = "main",
			dim_inactive_windows = false,

			extend_background_behind_borders = true,

			enable = {
				terminal = true,
				legacy_highlights = false,
				migrations = false,
			},

			highlight_groups = {
				NvimTreeNormal = { bg = "none" },
				NvimTreeNormalNC = { bg = "none" },
				NvimTreeEndOfBuffer = { bg = "none" },
				NvimTreeWinSeparator = { fg = "overlay", bg = "none" },
			},
		})

		vim.cmd("colorscheme rose-pine")
	end,
}
