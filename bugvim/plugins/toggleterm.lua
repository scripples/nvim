return {
  'akinsho/toggleterm.nvim',
  version = '*',
  config = function()
    require('toggleterm').setup()
  end,
  keys = {
    { '<leader>tv', '<cmd>ToggleTerm direction=vertical size=50<CR>', desc = 'ToggleTerm vertical terminal' },
    { '<leader>th', '<cmd>ToggleTerm direction=horizontal size=10<CR>', desc = 'ToggleTerm horizontal terminal' },
    { '<leader>tf', '<cmd>ToggleTerm direction=float size=50<CR>', desc = 'ToggleTerm horizontal float' },
    { '<leader>t1', '<cmd>ToggleTerm1<CR>', desc = 'ToggleTerm open terminal 1' },
    { '<leader>t2', '<cmd>ToggleTerm2<CR>', desc = 'ToggleTerm open terminal 2' },
    { '<leader>t3', '<cmd>ToggleTerm3<CR>', desc = 'ToggleTerm open terminal 3' },
  },
}
