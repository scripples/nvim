-- Statusline via lualine. nvim-web-devicons (already pulled in by neotree/octo)
-- provides the filetype glyphs.
vim.pack.add({
  { src = 'https://github.com/nvim-tree/nvim-web-devicons' },
  { src = 'https://github.com/nvim-lualine/lualine.nvim' },
})

require('lualine').setup({
  options = {
    icons_enabled = true,
    theme = 'auto',
    globalstatus = true,
  },
})
