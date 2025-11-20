return {
	"nvim-telescope/telescope.nvim",
	event = "VimEnter",
	dependencies = {
		"nvim-lua/plenary.nvim",
	},
	config = function()
		local telescope = require("telescope")
		local builtin = require("telescope.builtin")
		local excluded_dirs = {
			"node_modules",
			".git",
			"__pycache__",
			"dist",
		}

		-- Setup Telescope with exclusions
		telescope.setup({
			defaults = {
				sorting_strategy = "ascending",
				layout_strategy = "horizontal",
				layout_config = {
					width = 0.9,
					height = 0.80,
					prompt_position = "top",
				},
				file_ignore_patterns = excluded_dirs,
			},
			pickers = {
				live_grep = {
					additional_args = function()
						return {
							"--glob",
							"!node_modules/*",
							"--glob",
							"!dist/*",
							"--glob",
							"!.git/*",
							"--glob",
							"!__pycache__/*",
						}
					end,
				},
				lsp_references = {
					-- Force showing the picker even with single result
					jump_type = "never",
					include_current_line = true,
				},
				lsp_definitions = {
					jump_type = "never",
				},
				lsp_implementations = {
					jump_type = "never",
				},
			},
		})

		local map = vim.keymap.set

		-- File and content search
		map("n", "<leader>ff", builtin.find_files, { desc = "Find Project Files", noremap = true, silent = true })
		map("n", "<leader>fg", builtin.live_grep, { desc = "Search Content/Live Grep", noremap = true, silent = true })
		map(
			"n",
			"<leader>fd",
			builtin.diagnostics,
			{ desc = "Project Diagnostics (LSP/Linter)", noremap = true, silent = true }
		)

		-- LSP navigation with Telescope (using leader to avoid conflicts)
		map(
			"n",
			"<leader>gd",
			builtin.lsp_definitions,
			{ desc = "Goto Definition (Telescope)", noremap = true, silent = true }
		)
		map(
			"n",
			"<leader>gi",
			builtin.lsp_implementations,
			{ desc = "Goto Implementation (Telescope)", noremap = true, silent = true }
		)
		map(
			"n",
			"<leader>gr",
			builtin.lsp_references,
			{ desc = "Find References (Telescope)", noremap = true, silent = true }
		)
		map(
			"n",
			"<leader>gt",
			builtin.lsp_type_definitions,
			{ desc = "Goto Type Definition (Telescope)", noremap = true, silent = true }
		)
	end,
}
