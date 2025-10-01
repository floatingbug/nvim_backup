-- ~/.config/nvim/init.lua
-- Leader früh setzen
vim.g.mapleader = 't'
vim.g.maplocalleader = '\\'
vim.g.user_emmet_leader_key = ','

-- Basisoptionen
vim.cmd('filetype plugin indent on')
vim.cmd('syntax on')
vim.opt.termguicolors = true
vim.opt.number = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.expandtab = false
vim.opt.backup = false
vim.opt.swapfile = false

-- foldmethod 
vim.opt.foldmethod = "indent"
vim.opt.foldlevelstart = 99  -- Folds standardmäßig offen

-- Keymaps
vim.keymap.set('n', '<leader>h', ':tabm -1<CR>', { noremap = true, silent = true })
vim.keymap.set('n', '<leader>l', ':tabm +1<CR>', { noremap = true, silent = true })
vim.keymap.set('n', '<C-n>', ':NERDTreeMirror<CR>:NERDTreeFocus<CR>', { noremap = true, silent = true })

-- NERDTree Settings
vim.g.NERDTreeShowHidden = 1
vim.g.NERDTreeWinSize = 50

-- --- Plugin Manager: lazy.nvim ---
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
	vim.fn.system({ "git", "clone", "--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git", lazypath })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
	-- Dateibaum
	{ 'preservim/nerdtree' },

	-- Theme
	{ 'sainnhe/everforest' },

	-- Indent-Linien
	{
		'lukas-reineke/indent-blankline.nvim',
		main = "ibl",
		opts = {
			indent = { char = "│" },
			scope = { enabled = true },
		}
	},

	-- Emmet
	{
		'mattn/emmet-vim',
		ft = { 'html', 'css', 'javascript', 'javascriptreact',
			'typescript', 'typescriptreact', 'vue' },
	},

	-- colorscheme
	{
		"darianmorat/gruvdark.nvim",
		lazy = false,
		priority = 1000,
		opts = {},
	},

	-- treesitter
	{
	'nvim-treesitter/nvim-treesitter',
	build = ':TSUpdate',
	config = function()
		require('nvim-treesitter.configs').setup({
			ensure_installed = { "lua", "javascript", "typescript", "css", "html", "vue" },
			highlight = { enable = true },
			indent = { enable = true },
		})
	end,
	},

})

-- NERDTree Autocommands
vim.cmd([[
	autocmd StdinReadPre * let s:std_in=1
	autocmd VimEnter * NERDTree | if argc() > 0 || exists("s:std_in") | wincmd p | endif
	autocmd BufEnter * if winnr('$') == 1 && exists('b:NERDTree') && b:NERDTree.isTabTree() | call feedkeys(":quit\<CR>:\<BS>") | endif
	autocmd BufWinEnter * if &buftype != 'quickfix' && getcmdwintype() == '' | silent NERDTreeMirror | endif
]])

-- Colorscheme
vim.cmd('colorscheme gruvdark')

