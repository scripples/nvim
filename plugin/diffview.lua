-- diffview: git diff/history viewer with side-by-side file panels.
vim.pack.add { 'https://github.com/sindrets/diffview.nvim' }

require('diffview').setup {}

-- <leader>dv: toggle Diffview (open working-tree diff / close current view).
vim.keymap.set('n', '<leader>dv', function()
  if next(require('diffview.lib').views) == nil then
    vim.cmd 'DiffviewOpen'
  else
    vim.cmd 'DiffviewClose'
  end
end, { desc = 'Toggle Diffview' })
