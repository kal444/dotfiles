-- Look: color scheme, status line, indent guides.
-- Vim equivalents: dracula/vim, lightline.vim, vim-indent-guides.
return {
  {
    'Mofiqul/dracula.nvim',
    lazy = false,
    priority = 1000, -- load before everything else so other plugins pick up its colors
    config = function() vim.cmd.colorscheme('dracula') end,
  },
  {
    'nvim-lualine/lualine.nvim',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    opts = {
      options = { theme = 'dracula-nvim' },
      sections = {
        lualine_b = { 'branch', 'diff', 'diagnostics' },
      },
    },
  },
  {
    'lukas-reineke/indent-blankline.nvim',
    main = 'ibl',
    event = { 'BufReadPost', 'BufNewFile' },
    opts = {},
    keys = { { '<leader>ig', '<Cmd>IBLToggle<CR>', desc = 'toggle indent guides' } },
  },
}
