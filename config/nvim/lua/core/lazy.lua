-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"
	local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
	if vim.v.shell_error ~= 0 then
		vim.api.nvim_echo({
			{ "Failed to clone lazy.nvim:\n", "ErrorMsg" },
			{ out, "WarningMsg" },
			{ "\nPress any key to exit..." },
		}, true, {})
		vim.fn.getchar()
		os.exit(1)
	end
end
vim.opt.rtp:prepend(lazypath)

-- Make sure to setup `mapleader` and `maplocalleader` before
-- loading lazy.nvim so that mappings are correct.
-- This is also a good place to setup other settings (vim.opt)
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Setup lazy.nvim
require("lazy").setup({
	spec = {
		-- import your plugins
		{ import = "plugins.which-key" },
		{ import = "plugins.noice" },
		{ import = "plugins.blink" },
		-- { import = "plugins.blink-indent" },
    	{ import = "plugins.blink-cmp" },
		{ import = "plugins.treesitter" },
		{ import = "plugins.lualine" },
		{ import = "plugins.nvim-web-devicons" },
		-- { import = "plugins.monokai-pro" },
		{ import = "plugins.comment" },
		{ import = "plugins.alpha" },
		{ import = "plugins.telescope" },
		{ import = "plugins.toggleterm" },
		{ import = "plugins.yazi" },
		{ import = "plugins.colorscheme" },
		-- { import = "plugins.checkmate" },
		{ import = "plugins.nvim-autopairs" },
		-- { import = "plugins.conform" },
		-- { import = "plugins.neorg" },
		{ import = "plugins.plenary" },
        -- { import = "plugins.render-markdown"},
        -- { import = "plugins.mini-icons"},
		{ import = "plugins.nvim-orgmode" },
        { import = "plugins.org-bullets"},
        -- { import = "plugins.orgmode-babel"},
        -- { import = "plugins.headlines"}
        { import = "plugins.luasnip"},
        { import = "plugins.goyo"},
	},
	-- Configure any other settings here. See the documentation for more details.
	-- colorscheme that will be used when installing plugins.
	install = { colorscheme = { "habamax" } },
	-- automatically check for plugin updates
	checker = {
      enabled = true,
      notify = false,
    },
})
