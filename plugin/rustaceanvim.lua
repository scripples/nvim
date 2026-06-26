-- Rust: rustaceanvim owns rust-analyzer (its own client + grouped code actions,
-- runnables, debugging). So mason-lspconfig must not also enable `rust_analyzer`
-- (see plugin/mason.lua), and we configure it only via vim.g.rustaceanvim.
--
-- Uses the rustup toolchain rust-analyzer, not mason's (doc/mason.txt). Set up once:
--   rustup component add rust-analyzer
-- cmd is explicit because mason prepends its bin to PATH and would shadow the proxy.
vim.pack.add({ 'https://github.com/mrcjkb/rustaceanvim' })

local ok_blink, blink = pcall(require, 'blink.cmp')

vim.g.rustaceanvim = {
  server = {
    cmd = { vim.fn.expand('~/.cargo/bin/rust-analyzer') },
    capabilities = ok_blink and blink.get_lsp_capabilities() or nil,
    default_settings = {
      ['rust-analyzer'] = {
        checkOnSave = true,
        check = { command = 'clippy' },
        cargo = { allFeatures = true },
      },
    },
  },
}
