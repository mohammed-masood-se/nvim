local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"
	local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
	if vim.v.shell_error ~= 0 then
		error("Error cloning lazy.nvim:\n" .. out)
	end
end

vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
	require("plugins.colortheme"), -- colortheme for file explorer and ide
	require("plugins.icons"), -- icons for file explorer
	require("plugins.fileexplorer"), -- file explorer
	require("plugins.treesitter"), -- parser for language
	require("plugins.lsp"), -- lsp to make sure language servers are installed
	require("plugins.formatter"), -- use either a formatter or an lsp to format
	require("plugins.linter"),
	require("plugins.autocomplete"),
	require("plugins.autopairs"),
	require("plugins.whichkey"),
	require("plugins.statusline"),
	require("plugins.telescope"),
})
