-- Completion: blink.cmp renders the completion menu and (via its built-in
-- snippet support + friendly-snippets) expands snippets. LSP servers configured
-- in plugin/lsp.lua feed the completion items; blink displays and accepts them.
--
-- This file loads before plugin/lsp.lua and plugin/mason.lua (plugin/ files run
-- in alphabetical order), so plugin/lsp.lua can read blink's LSP capabilities
-- when it configures the servers.
--
-- Pinning blink.cmp to the 1.x release range matters: on a tagged release blink
-- downloads a prebuilt Rust fuzzy-matcher binary, so there's no cargo build step
-- (which vim.pack would not run anyway). If that download is unavailable,
-- `prefer_rust_with_warning` falls back to the pure-Lua matcher.
vim.pack.add({
  { src = 'https://github.com/rafamadriz/friendly-snippets' },
  { src = 'https://github.com/saghen/blink.cmp', version = vim.version.range('1') },
})

require('blink.cmp').setup({
  -- 'super-tab': tab to accept (VSCode-like). C-k/C-j select prev/next.
  keymap = {
    preset = 'super-tab',
    ['<C-k>'] = { 'select_prev', 'fallback_to_mappings' },
    ['<C-j>'] = { 'select_next', 'fallback_to_mappings' },
  },

  appearance = {
    nerd_font_variant = 'mono',
  },

  completion = { documentation = { auto_show = true } },

  sources = {
    default = { 'lsp', 'path', 'snippets', 'buffer' },
    -- vim-dadbod-completion (loaded in plugin/dadbod.lua) for SQL buffers.
    per_filetype = {
      sql = { 'dadbod', 'snippets', 'buffer' },
      mysql = { 'dadbod', 'snippets', 'buffer' },
      plsql = { 'dadbod', 'snippets', 'buffer' },
    },
    providers = {
      dadbod = { name = 'Dadbod', module = 'vim_dadbod_completion.blink' },
    },
  },

  fuzzy = { implementation = 'prefer_rust_with_warning' },
})
