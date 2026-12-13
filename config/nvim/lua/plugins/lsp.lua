-- Language servers: diagnostics, go-to-definition, completion. Replaces ALE,
-- vim-polyglot's extra file types (with Tree-sitter) and SuperTab.
--
-- Install a server with :Mason (or :MasonInstall <name>); mason-lspconfig then
-- turns it on automatically with nvim-lspconfig's settings for it.
-- Neovim's default LSP keys: K hover, grn rename, gra code action,
-- grr references, gri implementation, gO symbols, [d ]d diagnostics.
vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('dotfiles-lsp', { clear = true }),
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if client and client:supports_method('textDocument/completion') then
      vim.lsp.completion.enable(true, client.id, args.buf, { autotrigger = true })
    end
    vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { buffer = args.buf, desc = 'go to definition' })
  end,
})

-- Tab completes like SuperTab: next item if the menu is open, a file name after
-- a /, language-server or word completion after other text, else a real Tab.
vim.keymap.set('i', '<Tab>', function()
  if vim.fn.pumvisible() == 1 then return '<C-n>' end
  local before = vim.api.nvim_get_current_line():sub(1, vim.fn.col('.') - 1)
  if before:match('^%s*$') then return '<Tab>' end
  if before:match('/[^%s]*$') then return '<C-x><C-f>' end
  if vim.bo.omnifunc ~= '' then return '<C-x><C-o>' end
  return '<C-n>'
end, { expr = true, desc = 'complete or indent' })
vim.keymap.set('i', '<S-Tab>', function()
  return vim.fn.pumvisible() == 1 and '<C-p>' or '<S-Tab>'
end, { expr = true, desc = 'previous completion' })

return {
  { 'mason-org/mason.nvim', cmd = { 'Mason', 'MasonInstall' }, opts = {} },
  {
    'mason-org/mason-lspconfig.nvim',
    event = { 'BufReadPre', 'BufNewFile' },
    dependencies = { 'mason-org/mason.nvim', 'neovim/nvim-lspconfig' },
    opts = {}, -- turns on every installed server
  },
}
