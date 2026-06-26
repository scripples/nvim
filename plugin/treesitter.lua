-- Treesitter: syntax-aware highlighting, indentation and text objects.
-- Uses the `main` branch, which is the one compatible with Neovim 0.12 /
-- vim.pack. Its API differs from the old `master` branch: there is no
-- `ensure_installed`/`highlight` opts table — you install parsers explicitly
-- and turn highlighting on per-buffer with `vim.treesitter.start()`.
vim.pack.add({
  { src = 'https://github.com/nvim-treesitter/nvim-treesitter', version = 'main' },
})

-- Parsers to keep installed/updated. `install()` is async and also handles
-- compiling; re-run `:TSUpdate` (or reload) to pick up new entries.
local ensure_installed = {
  'bash',
  'c',
  'css',
  'html',
  'javascript',
  'json',
  'lua',
  'luadoc',
  'markdown',
  'markdown_inline',
  'query',
  'rust',
  'solidity',
  'toml',
  'tsx',
  'typescript',
  'vim',
  'vimdoc',
  'wgsl',
}

require('nvim-treesitter').install(ensure_installed)

-- Enable highlighting (and treesitter-based indentation) whenever a buffer's
-- filetype has a parser available.
vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('treesitter-start', { clear = true }),
  desc = 'Start treesitter highlighting',
  callback = function(args)
    local lang = vim.treesitter.language.get_lang(vim.bo[args.buf].filetype)
    if lang and pcall(vim.treesitter.start, args.buf, lang) then
      vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end
  end,
})
