-- Autocommands, following the end of link/vimrc.
local group = vim.api.nvim_create_augroup('dotfiles', { clear = true })
local autocmd = vim.api.nvim_create_autocmd

-- markdown: spell checking
autocmd('FileType', {
  group = group,
  pattern = 'markdown',
  callback = function() vim.opt_local.spell = true end,
})

-- Tree-sitter highlighting wherever a parser is installed. Neovim ships parsers
-- for C, Lua, Vimscript, help, Markdown, query, bash and Python; other file
-- types keep the regular syntax highlighting.
autocmd('FileType', {
  group = group,
  callback = function(args) pcall(vim.treesitter.start, args.buf) end,
})

-- go back to the last edit position when opening a file
autocmd('BufReadPost', {
  group = group,
  callback = function(args)
    local mark = vim.api.nvim_buf_get_mark(args.buf, '"')
    if mark[1] > 0 and mark[1] <= vim.api.nvim_buf_line_count(args.buf) then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

-- rebalance windows when the terminal is resized
autocmd('VimResized', { group = group, command = 'wincmd =' })

-- briefly highlight yanked text (vim.hl.hl_op is Neovim 0.13+; on_yank before)
autocmd('TextYankPost', { group = group, callback = function() (vim.hl.hl_op or vim.hl.on_yank)() end })

-- no diagnostics in diff mode, as the vimrc turned ALE off there
local function no_diagnostics_in_diff()
  if vim.o.diff then vim.diagnostic.enable(false) end
end
autocmd('VimEnter', { group = group, callback = no_diagnostics_in_diff })
autocmd('OptionSet', { group = group, pattern = 'diff', callback = no_diagnostics_in_diff })
