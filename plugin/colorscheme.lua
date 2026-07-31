-- Colorschemes, selectable through themery.nvim.
-- Themery shows a picker (`:Themery`) that live-previews and persists the
-- chosen theme across sessions.
vim.pack.add {
  -- Themes
  'https://github.com/folke/tokyonight.nvim',
  'https://github.com/bluz71/vim-moonfly-colors',
  'https://github.com/scottmckendry/cyberdream.nvim',
  'https://github.com/nyoom-engineering/oxocarbon.nvim',
  'https://github.com/rktjmp/lush.nvim', -- dependency of zenbones
  'https://github.com/zenbones-theme/zenbones.nvim',
  'https://github.com/olivercederborg/poimandres.nvim',
  'https://github.com/savq/melange-nvim',
  'https://github.com/rebelot/kanagawa.nvim',
  'https://github.com/rose-pine/neovim',
  'https://github.com/jacoborus/tender.vim',
  -- Picker
  'https://github.com/zaldih/themery.nvim',
}

-- Local theme repos (~/code, no remote yet): runtimepath-loaded directly.
-- Switch to vim.pack.add URLs once they're pushed.
vim.opt.runtimepath:prepend '~/code/hazard.nvim'
vim.opt.runtimepath:prepend '~/code/gibson.nvim'
vim.opt.runtimepath:prepend '~/code/arbys.nvim'

-- Theme-specific options / setup that must run before the scheme is applied.
vim.g.zenbones_darken_comments = 45
require('poimandres').setup {}

-- A sane default until themery applies the persisted selection.
pcall(vim.cmd.colorscheme, 'oxocarbon')

require('themery').setup {
  livePreview = true,
  themes = {
    { name = 'Tokyo Night', colorscheme = 'tokyonight' },
    { name = 'Tokyo Night Storm', colorscheme = 'tokyonight-storm' },
    { name = 'Oxocarbon', colorscheme = 'oxocarbon' },
    { name = 'Cyberdream', colorscheme = 'cyberdream' },
    { name = 'Moonfly', colorscheme = 'moonfly' },
    { name = 'Zenbones', colorscheme = 'zenbones' },
    { name = 'Poimandres', colorscheme = 'poimandres' },
    { name = 'Melange', colorscheme = 'melange' },
    { name = 'Kanagawa', colorscheme = 'kanagawa' },
    { name = 'Rose Pine', colorscheme = 'rose-pine' },
    { name = 'Hazard', colorscheme = 'hazard' },
    { name = 'Gibson', colorscheme = 'gibson' },
    { name = "Arby's", colorscheme = 'arbys' },
    { name = "Arby's Dark", colorscheme = 'arbys-dark' },
    { name = 'Tender', colorscheme = 'tender' },
  },
}

-- Bring up the theme selector (matches the old <leader>cc colorscheme binding).
vim.keymap.set('n', '<leader>cc', '<cmd>Themery<CR>', { desc = '[C]olor[s]cheme picker (Themery)' })
