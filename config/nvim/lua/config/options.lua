-- Options, following link/vimrc. Neovim's defaults already cover several vimrc
-- settings (nocompatible, hidden, autoread, hlsearch, incsearch, mouse=a,
-- smarttab, wildmenu, history), so those aren't repeated here.
local o = vim.opt

-- files and buffers
o.autowrite = true
o.backup = false
o.writebackup = true
o.backupcopy = 'yes'           -- see :help crontab
o.fileformats = { 'unix', 'dos', 'mac' }
o.undofile = true              -- keep undo history between sessions (undotree uses it)

-- tabs and spaces
o.autoindent = true
o.copyindent = true
o.expandtab = true
o.shiftwidth = 2
o.softtabstop = 2
o.tabstop = 8

-- folding
o.foldenable = true
o.foldmethod = 'indent'
o.foldlevel = 10

-- display
o.background = 'dark'
o.termguicolors = true
o.conceallevel = 2
o.cursorline = true
o.list = true
o.listchars = { tab = '▸ ', extends = '›', precedes = '‹', nbsp = '·', trail = '▫' }
o.number = true
o.report = 0
o.scrolloff = 1
o.sidescrolloff = 5
o.shortmess:append('atI')
o.showmode = false             -- lualine shows the mode
o.title = true
o.ttimeoutlen = 100
o.signcolumn = 'yes'           -- room for git and diagnostic signs without the text jumping
o.wildmode = { 'longest', 'list', 'full' }
o.wildignore:append({ '*/tmp/*', '*/log/*', '*/target/*', '*/node_modules/*', '*.swp' })

-- editing
o.clipboard = 'unnamedplus'    -- system clipboard (pbcopy on macOS, wl-copy/xclip on Linux, clip.exe on Windows)
o.formatoptions:append('2j')
o.virtualedit = 'all'
o.whichwrap:append('<,>,[,]')

-- searching
o.ignorecase = true
o.smartcase = true
o.infercase = true
if vim.fn.executable('rg') == 1 then
  o.grepprg = 'rg --vimgrep'
  o.grepformat = '%f:%l:%c:%m'
end

-- completion: show a menu even for one match, don't insert until chosen
o.completeopt = { 'menu', 'menuone', 'noselect', 'popup' }

-- diagnostics (from language servers), with the signs ALE used in Vim
vim.diagnostic.config({
  virtual_text = true,
  severity_sort = true,
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = '✗',
      [vim.diagnostic.severity.WARN] = '▲',
      [vim.diagnostic.severity.INFO] = '•',
      [vim.diagnostic.severity.HINT] = '•',
    },
  },
})
