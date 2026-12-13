-- Editing helpers. Commenting (gc / gcc) is built into Neovim, so
-- vim-commentary isn't needed; nor is vim-unimpaired's basic [b ]b [q ]q.
-- Vim equivalents kept as-is: tabular, targets.vim, vim-expand-region,
-- vim-surround, vim-repeat, vim-endwise, vim-rsi. vim-bufkill -> mini.bufremove.
return {
  {
    'godlygeek/tabular',
    cmd = 'Tabularize',
    keys = { { '<leader>l', ':Tabularize /', mode = { 'n', 'x' }, desc = 'align on a pattern' } },
  },
  { 'wellle/targets.vim', event = 'VeryLazy' },
  {
    'terryma/vim-expand-region',
    keys = {
      { 'v', '<Plug>(expand_region_expand)', mode = { 'n', 'x' }, desc = 'expand selection' },
      { '<C-v>', '<Plug>(expand_region_shrink)', mode = 'x', desc = 'shrink selection' },
    },
    config = function()
      vim.fn['expand_region#custom_text_objects']({ ['a]'] = 1, ab = 1, aB = 1, ii = 0, ai = 0 })
    end,
  },
  { 'tpope/vim-surround', event = 'VeryLazy', dependencies = { 'tpope/vim-repeat' } },
  { 'tpope/vim-endwise', event = 'InsertEnter' },
  { 'tpope/vim-rsi', event = { 'InsertEnter', 'CmdlineEnter' } },
  {
    'nvim-mini/mini.bufremove',
    cmd = { 'BD', 'BW' },
    init = function()
      -- :BD / :BW delete or wipe a buffer without closing its window, like vim-bufkill
      vim.api.nvim_create_user_command('BD', function(o) require('mini.bufremove').delete(0, o.bang) end, { bang = true })
      vim.api.nvim_create_user_command('BW', function(o) require('mini.bufremove').wipeout(0, o.bang) end, { bang = true })
    end,
  },
}
