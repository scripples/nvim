-- Formatting via conform.nvim, with format-on-save.
-- Per filetype: use a dedicated formatter when one is installed (stylua for
-- Lua, via Mason), otherwise fall back to the LSP server's own formatter
-- (rust-analyzer, ts_ls, clangd, solidity, ...).
vim.pack.add({ 'https://github.com/stevearc/conform.nvim' })

require('conform').setup({
  notify_on_error = false,

  format_on_save = function(bufnr)
    -- Languages without a well-standardised style — skip autoformat.
    local disable_filetypes = { c = true, cpp = true }
    local lsp_format = disable_filetypes[vim.bo[bufnr].filetype] and 'never' or 'fallback'
    return { timeout_ms = 500, lsp_format = lsp_format }
  end,

  formatters_by_ft = {
    lua = { 'stylua' },
    -- Solidity: use `forge fmt` (honours each project's foundry.toml, 120 cols)
    -- instead of the LSP's prettier-plugin-solidity default of 80.
    solidity = { 'forge_fmt' },
    -- Web filetypes: install `prettierd` (or `prettier`) via Mason/npm and add
    -- it here, e.g. `javascript = { 'prettierd', 'prettier', stop_after_first = true }`.
    -- Until then they format via their LSP server (lsp_format = 'fallback').
  },
})

-- Manual format. <leader>f is taken by the Snacks find pickers, so use <leader>cf.
vim.keymap.set('', '<leader>cf', function()
  require('conform').format({ async = true, lsp_format = 'fallback' })
end, { desc = '[C]ode [F]ormat buffer' })
