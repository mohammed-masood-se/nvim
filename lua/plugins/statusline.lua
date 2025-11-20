return {
	"nvim-lualine/lualine.nvim",
	event = "VeryLazy", -- Load late to ensure LSPs/Linters are ready
	dependencies = { "nvim-tree/nvim-web-devicons" }, -- Needed for icons
	config = function()
		require("lualine").setup({
			options = {
				icons_enabled = true,
				theme = "auto", -- Uses a matching theme automatically
				component_separators = { left = "│", right = "│" },
				section_separators = { left = "", right = "" },
				disabled_filetypes = { "NvimTree", "lazy" },
				always_divide_middle = true,
				globalstatus = true, -- Shows status line even in window splits
			},
			sections = {
				-- Left side: File/Project status
				lualine_a = { "mode" }, -- Current Vim mode (e.g., INSERT, NORMAL)
				lualine_b = {
					"filename", -- Current file name
					"branch", -- Git branch name (if in a repo)
				},
				-- Middle: LSP and Diagnostics (Most important info!)
				lualine_c = {
					-- Shows LSP client names (e.g., gopls, lua_ls)
					{ "lsp_client", icon = "", separator = " " },
					-- Shows Linter/Formatter status (from null-ls and conform)
					{ "diagnostics", sources = { "nvim_lsp", "nvim_diagnostic" } },
				},
				-- Right side: Position info
				lualine_x = {
					"encoding",
					"fileformat",
					"filetype",
				},
				lualine_y = { "progress" }, -- Shows progress in file
				lualine_z = { "location" }, -- Current line and column (e.g., 50,12)
			},
			inactive_sections = {
				lualine_a = {},
				lualine_b = {},
				lualine_c = { "filename" },
				lualine_x = { "location" },
				lualine_y = {},
				lualine_z = {},
			},
			extensions = {},
		})
	end,
}
