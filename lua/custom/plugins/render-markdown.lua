return {
  'MeanderingProgrammer/render-markdown.nvim',
  dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-mini/mini.nvim' },
  keys = {
    { '<leader>rm', '<cmd>RenderMarkdown toggle<cr>', desc = 'Toggle render-markdown' },
  },
  ---@module 'render-markdown'
  ---@type render.md.UserConfig
  opts = {},
}
