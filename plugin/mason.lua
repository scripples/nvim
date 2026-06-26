-- Mason: a package manager for external editor tooling — LSP servers, DAP
-- adapters, linters and formatters. It only *installs* those binaries (and
-- puts them on PATH for Neovim). Open the UI with `:Mason`.
--
-- mason-lspconfig bridges Mason to Neovim's LSP: with `automatic_enable` it
-- calls `vim.lsp.enable()` for every server Mason has installed (including ones
-- you add later via `:MasonInstall`), so each attaches lazily when a matching
-- buffer opens. Per-server *settings* still live in `vim.lsp.config(...)`
-- (see plugin/lsp.lua); this only handles the enabling.
vim.pack.add({ 'https://github.com/mason-org/mason.nvim' })
vim.pack.add({ 'https://github.com/mason-org/mason-lspconfig.nvim' })

require('mason').setup()
require('mason-lspconfig').setup({
  -- rust_analyzer is excluded: rustaceanvim enables/owns it (see plugin/rustaceanvim.lua).
  automatic_enable = { exclude = { 'rust_analyzer' } },
})
