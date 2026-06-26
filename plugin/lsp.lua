-- LSP. Neovim 0.12 starts language servers via `vim.lsp.enable`, which reads
-- per-server config from any `lsp/<name>.lua` on the runtimepath. nvim-lspconfig
-- ships those default configs (cmd, filetypes, root markers); Mason (see
-- plugin/mason.lua) installs the server binaries and puts them on PATH.
vim.pack.add({ 'https://github.com/neovim/nvim-lspconfig' })

vim.lsp.config('*', {
  capabilities = require('blink.cmp').get_lsp_capabilities(),
})

-- Per-buffer keymaps, set when any server attaches.
vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('lsp-attach', { clear = true }),
  desc = 'LSP keymaps',
  callback = function(event)
    local map = function(keys, fn, desc)
      vim.keymap.set('n', keys, fn, { buffer = event.buf, desc = 'LSP: ' .. desc })
    end
    map('grn', vim.lsp.buf.rename, '[R]e[n]ame')
    map('gra', vim.lsp.buf.code_action, 'Code [A]ction')
    map('K', vim.lsp.buf.hover, 'Hover docs')
    -- gd/gr/gI/gy etc. are provided by Snacks pickers in plugin/snacks.lua.

    -- Inlay (type) hints: enable on attach if the server supports them, and
    -- bind <leader>h to toggle them for the current buffer.
    local client = vim.lsp.get_client_by_id(event.data.client_id)
    if client and client:supports_method('textDocument/inlayHint') then
      vim.lsp.inlay_hint.enable(true, { bufnr = event.buf })
      map('<leader>h', function()
        local enabled = vim.lsp.inlay_hint.is_enabled({ bufnr = event.buf })
        vim.lsp.inlay_hint.enable(not enabled, { bufnr = event.buf })
      end, 'Toggle type [h]ints')
    end
  end,
})

-- Override only the bits we care about; cmd/filetypes/root come from lspconfig.
vim.lsp.config('lua_ls', {
  settings = {
    Lua = {
      completion = { callSnippet = 'Replace' },
      -- Stop lua_ls warning about Neovim's `vim` global in config files.
      diagnostics = { globals = { 'vim' } },
    },
  },
})

-- rust-analyzer is configured by rustaceanvim, not here (see plugin/rustaceanvim.lua).
