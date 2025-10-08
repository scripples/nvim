return {
  {
    'github/copilot.vim',
    keys = {
      {
        '<leader>tc',
        function()
          vim.g.copilot_enabled = not vim.g.copilot_enabled
          local status = vim.g.copilot_enabled and 'enabled' or 'disabled'
          print('Copilot ' .. status)
        end,
        { desc = '[T]oggle [C]opilot' },
      },
    },
  },
}
