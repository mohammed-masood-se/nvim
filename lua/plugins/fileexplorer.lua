return {
	"nvim-tree/nvim-tree.lua",

	keys = {
		{ "<leader>e", "<cmd>NvimTreeToggle<CR>", desc = "Toggle file explorer" },
	},

	init = function()
		-- Open nvim-tree on startup
		vim.api.nvim_create_autocmd("VimEnter", {
			callback = function()
				require("nvim-tree.api").tree.open()
			end,
		})
	end,

	config = function()
		require("nvim-tree").setup({
			update_focused_file = {
				enable = true,
				update_root = false,
			},
			view = {
				width = 45,
			},
		})
	end,
}
