-- grug-far: ripgrep-backed search-and-replace across files. Opens a buffer where
-- you edit Search/Replace/Files, then <localleader>r applies it. Needs ripgrep >= 14.
vim.pack.add({ 'https://github.com/MagicDuck/grug-far.nvim' })

require('grug-far').setup({})

-- <leader>sr: open (normal) / seed from the visual selection (visual).
vim.keymap.set('n', '<leader>sr', function()
  require('grug-far').open()
end, { desc = 'Search & replace (grug-far)' })

vim.keymap.set('x', '<leader>sr', function()
  require('grug-far').with_visual_selection()
end, { desc = 'Search & replace selection (grug-far)' })
