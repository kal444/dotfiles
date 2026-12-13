-- Git: changed-line signs and hunk actions, plus fugitive's :Git.
-- Vim equivalents: vim-gitgutter (same keys), vim-fugitive.
return {
  {
    'lewis6991/gitsigns.nvim',
    event = { 'BufReadPost', 'BufNewFile' },
    opts = {
      on_attach = function(bufnr)
        local gs = require('gitsigns')
        local function map(mode, lhs, rhs, desc)
          vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
        end
        -- ]c / [c jump between hunks, or between changes in diff mode
        map('n', ']c', function()
          if vim.wo.diff then vim.cmd.normal({ ']c', bang = true }) else gs.nav_hunk('next') end
        end, 'next hunk')
        map('n', '[c', function()
          if vim.wo.diff then vim.cmd.normal({ '[c', bang = true }) else gs.nav_hunk('prev') end
        end, 'previous hunk')
        map('n', '<leader>hs', gs.stage_hunk, 'stage hunk')
        map('n', '<leader>hu', gs.reset_hunk, 'undo hunk')
        map('n', '<leader>gg', gs.toggle_signs, 'toggle git signs')
      end,
    },
  },
  { 'tpope/vim-fugitive', cmd = { 'Git', 'G', 'Gdiffsplit', 'Gread', 'Gwrite', 'Gblame' } },
}
