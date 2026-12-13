-- lazy.nvim: installs itself on the first start, then the plugins in
-- lua/plugins/. :Lazy opens its window; :Lazy sync installs, updates and
-- cleans. Plugin versions are pinned in lazy-lock.json.
local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'
if not vim.uv.fs_stat(lazypath) then
  local out = vim.fn.system({ 'git', 'clone', '--filter=blob:none', '--branch=stable',
    'https://github.com/folke/lazy.nvim.git', lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({ { 'Failed to clone lazy.nvim:\n' .. out, 'ErrorMsg' } }, true, {})
    return
  end
end
vim.opt.rtp:prepend(lazypath)

require('lazy').setup({
  spec = { { import = 'plugins' } },
  install = { colorscheme = { 'dracula', 'habamax' } },
  checker = { enabled = false },        -- no background update checks
  rocks = { enabled = false },          -- no plugin here needs luarocks
  change_detection = { notify = false },
})
