vim.pack.add {
  { src = 'https://github.com/pwntester/octo.nvim' },
  'https://github.com/nvim-lua/plenary.nvim',
  'https://github.com/folke/snacks.nvim',
  'https://github.com/nvim-tree/nvim-web-devicons',
}

require('octo').setup {
  picker = 'snacks',
  -- bare Octo command opens picker of commands
  enable_builtin = true,
  use_local_fs = true,
  -- map SSH host aliases (~/.ssh/config) to their real hostname so octo
  -- resolves the gh account; the perps remote uses git@github-perps:...
  ssh_aliases = {
    ['github-perps'] = 'github.com',
  },
}

-- Skip the E325 swap prompt for octo's virtual review buffers.
vim.api.nvim_create_autocmd('SwapExists', {
  pattern = { 'octo/null', '*/octo/null', 'octo://*' },
  callback = function()
    vim.v.swapchoice = 'e'
  end,
})

local map = vim.keymap.set

map('n', '<leader>oi', '<CMD>Octo issue list<CR>', { desc = 'List GitHub Issues' })
map('n', '<leader>op', '<CMD>Octo pr list<CR>', { desc = 'List GitHub PullRequests' })
map('n', '<leader>od', '<CMD>Octo discussion list<CR>', { desc = 'List GitHub Discussions' })
map('n', '<leader>on', '<CMD>Octo notification list<CR>', { desc = 'List GitHub Notifications' })
map('n', '<leader>os', function()
  require('octo.utils').create_base_search_command { include_current_repo = true }
end, { desc = 'Search GitHub' })
