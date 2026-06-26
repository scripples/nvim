-- Database UI via vim-dadbod-ui (built on tpope's vim-dadbod). Open the drawer
-- with <leader>D or `:DBUIToggle`. vim-dadbod-completion feeds SQL completion;
-- it's wired into blink.cmp as a per-filetype source in plugin/autocomplete.lua.
--
-- Set before load so the UI uses nerd-font icons.
vim.g.db_ui_use_nerd_fonts = 1

vim.pack.add({
  { src = 'https://github.com/tpope/vim-dadbod' },
  { src = 'https://github.com/kristijanhusak/vim-dadbod-ui' },
  { src = 'https://github.com/kristijanhusak/vim-dadbod-completion' },
})

vim.keymap.set('n', '<leader>D', '<cmd>DBUIToggle<CR>', { desc = '[D]atabase UI toggle' })
