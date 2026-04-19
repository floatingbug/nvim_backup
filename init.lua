-- ~/.config/nvim/init.lua

--------------------------------------------------
-- Leader Keys
--------------------------------------------------
vim.g.mapleader = 't'
vim.g.maplocalleader = '\\'
vim.g.user_emmet_leader_key = ','

--------------------------------------------------
-- Basisoptionen
--------------------------------------------------
vim.cmd('filetype plugin indent on')
vim.cmd('syntax on')

vim.opt.termguicolors = true
vim.opt.number = true

-- Indentation
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.expandtab = true
vim.opt.smartindent = true
vim.opt.autoindent = true

-- Files
vim.opt.backup = false
vim.opt.swapfile = false

-- Folding
vim.opt.foldmethod = "indent"
vim.opt.foldlevelstart = 99

-- Nerdtree
vim.g.NERDTreeWinSize = 50

--------------------------------------------------
-- Keymaps (ohne LuaSnip!)
--------------------------------------------------
vim.keymap.set('n', '<leader>h', ':tabm -1<CR>', { noremap = true, silent = true })
vim.keymap.set('n', '<leader>l', ':tabm +1<CR>', { noremap = true, silent = true })
vim.keymap.set('n', '<C-n>', ':NERDTreeMirror<CR>:NERDTreeFocus<CR>', { noremap = true, silent = true })

--------------------------------------------------
-- lazy.nvim Bootstrap
--------------------------------------------------
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        lazypath
    })
end
vim.opt.rtp:prepend(lazypath)

--------------------------------------------------
-- Plugins
--------------------------------------------------
require("lazy").setup({

    -- NERDTree
    { 'preservim/nerdtree' },

    -- Indent Guides
    {
        'lukas-reineke/indent-blankline.nvim',
        main = "ibl",
        opts = {
            indent = { char = "│" },
            scope = { enabled = true },
        }
    },

    -- Commenting (gc, gcc)
    {
        "numToStr/Comment.nvim",
        opts = {},
        lazy = false,
    },

    -- Emmet
    {
        'mattn/emmet-vim',
        ft = {
            'html',
            'css',
            'javascript',
            'javascriptreact',
            'typescript',
            'typescriptreact',
            'vue'
        },
    },

    -- Treesitter
    {
        'nvim-treesitter/nvim-treesitter',
        build = ':TSUpdate',
        config = function()
            require('nvim-treesitter.configs').setup({
                ensure_installed = {
                    "lua",
                    "javascript",
                    "typescript",
                    "html",
                    "css",
                    "scss",
                    "vue",
                },
                highlight = { enable = true },
                indent = { enable = false },
            })
        end
    },

    -- LuaSnip
    {
        "L3MON4D3/LuaSnip",
        version = "v2.*",
        build = "make install_jsregexp",
        config = function()
            local ls = require("luasnip")
            ls.config.set_config({
                history = true,
                updateevents = "TextChanged,TextChangedI",
                enable_autosnippets = true,
            })
            require("luasnip.loaders.from_lua").load({
                paths = vim.fn.stdpath("config") .. "/snippets"
            })
        end
    },

    {
        "followLemmi/cyberpunk-2077.nvim",
        lazy = false,
        priority = 1000,
        config = function()
        require("cyberpunk-2077").setup({
            transparent = true,
          -- your configuration here
        })
        vim.cmd.colorscheme("cyberpunk-2077")
        end,
    },
})

--------------------------------------------------
-- LuaSnip Keymaps (NACH lazy.setup!)
--------------------------------------------------
local ls = require("luasnip")

vim.keymap.set({ "i", "s" }, "<Tab>", function()
    if ls.expand_or_jumpable() then
        ls.expand_or_jump()
    else
        vim.api.nvim_feedkeys(
            vim.api.nvim_replace_termcodes("<Tab>", true, false, true),
            "n",
            false
        )
    end
end, { silent = true })

vim.keymap.set({ "i", "s" }, "<S-Tab>", function()
    if ls.jumpable(-1) then
        ls.jump(-1)
    end
end, { silent = true })

--------------------------------------------------
-- NERDTree Autocommands
--------------------------------------------------
vim.g.NERDTreeShowHidden = 1

vim.cmd([[
    autocmd StdinReadPre * let s:std_in=1
    autocmd VimEnter * NERDTree | if argc() > 0 || exists("s:std_in") | wincmd p | endif
    autocmd BufEnter * if winnr('$') == 1 && exists('b:NERDTree') && b:NERDTree.isTabTree() | call feedkeys(":quit\<CR>:\<BS>") | endif
    autocmd BufWinEnter * if &buftype != 'quickfix' && getcmdwintype() == '' | silent NERDTreeMirror | endif
]])

--------------------------------------------------
-- Colorscheme
--------------------------------------------------
vim.cmd('colorscheme gruvdark')
