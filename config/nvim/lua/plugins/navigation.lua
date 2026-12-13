-- Finding and moving: files, search, file tree, symbols, jumps, undo tree.
-- Vim equivalents: ctrlp.vim + ack.vim -> fzf-lua; nerdtree -> nvim-tree;
-- tagbar -> aerial; vim-easymotion -> flash; vim-mundo -> built-in :Undotree.
vim.cmd.packadd('nvim.undotree') -- ships with Neovim 0.12+
vim.keymap.set('n', '<leader>u', '<Cmd>Undotree<CR>', { desc = 'undo tree' })

return {
  {
    'ibhagwan/fzf-lua', -- uses the fzf and rg binaries
    cmd = 'FzfLua',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    opts = {},
    init = function()
      -- :Rg / :Ack [pattern] search the project with ripgrep, like ack.vim did;
      -- with no pattern, search as you type
      local function grep(o)
        if o.args == '' then require('fzf-lua').live_grep() else require('fzf-lua').grep({ search = o.args }) end
      end
      vim.api.nvim_create_user_command('Rg', grep, { nargs = '?' })
      vim.api.nvim_create_user_command('Ack', grep, { nargs = '?' })
    end,
    keys = {
      { '<C-p>', '<Cmd>FzfLua files<CR>', desc = 'find files' },
      { '<leader>t', '<Cmd>FzfLua files<CR>', desc = 'find files' },
      { '<leader>T', '<Cmd>FzfLua files<CR>', desc = 'find files' },
      { '<leader>b', '<Cmd>FzfLua buffers<CR>', desc = 'find buffers' },
      { '<leader>a', '<Cmd>FzfLua grep_cword<CR>', desc = 'search for the word under the cursor' },
      { '<leader>fh', '<Cmd>FzfLua oldfiles<CR>', desc = 'recent files' },
      { '<leader>fs', '<Cmd>FzfLua lsp_document_symbols<CR>', desc = 'symbols in this file' },
    },
  },
  {
    'nvim-tree/nvim-tree.lua',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    cmd = { 'NvimTreeToggle', 'NvimTreeFindFile' },
    opts = {},
    keys = {
      { '<leader>nt', '<Cmd>NvimTreeToggle<CR>', desc = 'file tree' },
      { '<leader>ntf', '<Cmd>NvimTreeFindFile<CR>', desc = 'show this file in the tree' },
    },
  },
  {
    'stevearc/aerial.nvim', -- outline from the language server or Tree-sitter
    cmd = 'AerialToggle',
    opts = {},
    keys = { { '<leader>tb', '<Cmd>AerialToggle<CR>', desc = 'symbol outline' } },
  },
  {
    'folke/flash.nvim',
    opts = { modes = { search = { enabled = false } } }, -- leave / and ? alone
    keys = {
      { 's', function() require('flash').jump() end, mode = { 'n', 'x', 'o' }, desc = 'jump (flash)' },
      { '<leader>j', function()
          require('flash').jump({ search = { mode = 'search', max_length = 0 }, label = { after = { 0, 0 } }, pattern = '^' })
        end, mode = { 'n', 'x', 'o' }, desc = 'jump to a line' },
      { '<leader>k', function()
          require('flash').jump({ search = { mode = 'search', max_length = 0, forward = false }, label = { after = { 0, 0 } }, pattern = '^' })
        end, mode = { 'n', 'x', 'o' }, desc = 'jump to a line above' },
    },
  },
  { 'christoomey/vim-tmux-navigator', lazy = false }, -- Ctrl-H/J/K/L across vim and tmux panes
  {
    'preservim/vimux',
    cmd = { 'VimuxRunCommand', 'VimuxPromptCommand' },
    keys = {
      { '<leader>vi', '<Cmd>VimuxInspectRunner<CR>', desc = 'vimux: inspect runner' },
      { '<leader>vl', '<Cmd>VimuxRunLastCommand<CR>', desc = 'vimux: run last command' },
      { '<leader>vp', '<Cmd>VimuxPromptCommand<CR>', desc = 'vimux: run a command' },
      { '<leader>vz', '<Cmd>VimuxZoomRunner<CR>', desc = 'vimux: zoom runner' },
    },
  },
}
