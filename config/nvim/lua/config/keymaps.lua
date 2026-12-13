-- Key mappings, following the "Key mappings" section of link/vimrc.
-- Plugin mappings are with each plugin in lua/plugins/.
-- Neovim already makes insert-mode Ctrl-U and Ctrl-W undoable, so those
-- vimrc mappings aren't needed.
local map = vim.keymap.set

map('n', "'", '`', { desc = 'jump to mark, including the column' })
map('n', 'gV', '`[v`]', { desc = 'select the last inserted text' })
map('n', 'j', 'gj', { desc = 'down one screen line' })
map('n', 'k', 'gk', { desc = 'up one screen line' })
map('i', 'jj', '<Esc>', { desc = 'leave insert mode' })
map('n', 'n', 'nzzzv', { desc = 'next match, centered' })
map('n', 'N', 'Nzzzv', { desc = 'previous match, centered' })
map('n', 'p', 'p`]', { desc = 'paste and move to the end of it' })
map('x', 'p', '"_dP`]', { desc = 'paste over the selection without yanking it' })
map('n', 'q:', ':q', { desc = 'no command-line window' })
map('n', 'Q', '<Cmd>q<CR>', { desc = 'quit' })
map('n', 'U', '<Cmd>redo<CR>', { desc = 'redo' })
map('x', 'y', 'y`]', { desc = 'yank and move to the end of the selection' })
map('x', '>', '>gv', { desc = 'indent and keep the selection' })
map('x', '<', '<gv', { desc = 'unindent and keep the selection' })
map('x', '<CR>', [[y<Cmd>let @/ = escape(@", '\/.*$^~[]')<CR><Cmd>set hlsearch<CR>]],
  { desc = 'highlight every match of the selection' })

-- leader mappings, in alphabetical order
local function strip_trailing_whitespace()
  local view = vim.fn.winsaveview()
  local search = vim.fn.getreg('/')
  vim.cmd([[keeppatterns %s/\s\+$//e]])
  vim.fn.setreg('/', search)
  vim.fn.winrestview(view)
end
map('n', '<leader><space>', strip_trailing_whitespace, { desc = 'strip trailing whitespace' })
map('n', '<leader>1', '<Cmd>set paste!<CR>', { desc = 'toggle paste mode' })
map('n', '<leader>cd', '<Cmd>cd %:p:h<CR><Cmd>pwd<CR>', { desc = "cd to the buffer's folder" })
map('x', '<leader>cel', [[:g/^\s*$/d<CR>]], { desc = 'delete empty lines in the selection' })
map('n', '<leader>hl', '<Cmd>nohlsearch<CR>', { desc = 'clear search highlight' })
map('n', '<leader>q', '<Cmd>qall<CR>', { desc = 'quit all' })
map('n', '<leader>ri', 'mqHmwgg=G`wzt`q', { desc = 're-indent the whole file' })
map('n', '<leader>rcm', [[<Cmd>%s/\r//ge<CR>]], { desc = 'remove ^M (DOS line endings)' })
map('n', '<leader>v', function() vim.cmd.edit(vim.fn.stdpath('config') .. '/init.lua') end,
  { desc = 'edit the Neovim config' })
map('n', '<leader>w', '<Cmd>w<CR>', { desc = 'write' })
map('n', '<leader>z', 'z=1<CR><CR>', { desc = 'fix spelling with the first suggestion' })

-- windows (Ctrl-H/J/K/L and Ctrl-\ come from vim-tmux-navigator)
map('n', '<C-w><C-e>', '<C-w><C-w><C-w>_<C-w>|', { desc = 'other window, maximized' })
map('n', '<C-w><C-m>', '<C-w>_<C-w>|', { desc = 'maximize this window' })

-- buffers
map('n', '<C-e>', '<Cmd>e#<CR>', { desc = 'alternate file' })
map('n', '<C-n>', '<Cmd>bnext<CR>', { desc = 'next buffer' })
