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

-- no plugin here is written in Python, Node, Ruby or Perl; skipping those hosts
-- saves startup time and quiets :checkhealth
vim.g.loaded_python3_provider = 0
vim.g.loaded_node_provider = 0
vim.g.loaded_ruby_provider = 0
vim.g.loaded_perl_provider = 0

require('config.options')
require('config.keymaps')
require('config.autocmds')
require('config.lazy')
