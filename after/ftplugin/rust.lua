-- rustaceanvim's :RustLsp commands (buffer-local). gra/grn/K from plugin/lsp.lua
-- still work too; these add rust-analyzer's grouped menus.
local bufnr = vim.api.nvim_get_current_buf()
local map = function(keys, cmd, desc)
  vim.keymap.set('n', keys, cmd, { silent = true, buffer = bufnr, desc = 'Rust: ' .. desc })
end

-- Grouped code actions (imports, generate, etc.) in a nested menu.
map('<leader>ra', function() vim.cmd.RustLsp('codeAction') end, 'Code action')
-- Run the bin/test/example under the cursor.
map('<leader>rr', function() vim.cmd.RustLsp('runnables') end, 'Runnables')
