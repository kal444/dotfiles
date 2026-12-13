-- Neovim config. Lives alongside the Vim setup (~/.vimrc) rather than
-- replacing it: Neovim reads only this directory (~/.config/nvim).
--
-- lua/config/  options, key mappings and autocommands, ported from link/vimrc
-- lua/plugins/ plugin specs for lazy.nvim, one file per area

-- leader keys have to be set before plugins load their mappings
vim.g.mapleader = ','
vim.g.maplocalleader = ','

-- nvim-tree replaces netrw; it asks for netrw to be disabled early
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

require('config.options')
require('config.keymaps')
require('config.autocmds')
require('config.lazy')
