return {
  'gruvw/strudel.nvim',
  dir = '~/.config/nvim/strudel.nvim/',
  build = 'npm install',
  config = function()
    require('strudel').setup {
      update_on_save = true,
      -- headless = true,
    }
    local strudel = require 'strudel'

    vim.keymap.set('n', '<leader>xl', strudel.launch, { desc = 'Launch Strudel' })
    vim.keymap.set('n', '<leader>xq', strudel.quit, { desc = 'Quit Strudel' })
    vim.keymap.set('n', '<leader>xt', strudel.toggle, { desc = 'Strudel Toggle Play/Stop' })
    vim.keymap.set('n', '<leader>xu', strudel.update, { desc = 'Strudel Update' })
    vim.keymap.set('n', '<leader>xs', strudel.stop, { desc = 'Strudel Stop Playback' })
    vim.keymap.set('n', '<leader>xb', strudel.set_buffer, { desc = 'Strudel set current buffer' })
    vim.keymap.set('n', '<leader>xx', strudel.execute, { desc = 'Strudel set current buffer and update' })
  end,
}
