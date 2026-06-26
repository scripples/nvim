vim.pack.add({
  { src = 'https://github.com/akinsho/toggleterm.nvim', version = vim.version.range '*' },
})

require('toggleterm').setup()

local map = vim.keymap.set

-- Directional terminals.
map('n', '<leader>tv', '<cmd>ToggleTerm direction=vertical size=50<CR>', { desc = 'ToggleTerm vertical' })
map('n', '<leader>th', '<cmd>ToggleTerm direction=horizontal size=10<CR>', { desc = 'ToggleTerm horizontal' })
map('n', '<leader>tf', '<cmd>ToggleTerm direction=float<CR>', { desc = 'ToggleTerm float' })

-- Numbered terminals: <leader>t1 .. <leader>t6 each toggle their own terminal.
-- The count prefix (e.g. `2ToggleTerm`) is how toggleterm selects terminal #N.
for i = 1, 6 do
  map('n', '<leader>t' .. i, string.format('<cmd>%dToggleTerm<CR>', i), { desc = 'ToggleTerm terminal ' .. i })
end
