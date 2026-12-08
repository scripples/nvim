-- Statusline via lualine. nvim-web-devicons (already pulled in by neotree/octo)
-- provides the filetype glyphs.
vim.pack.add({
  { src = 'https://github.com/nvim-tree/nvim-web-devicons' },
  { src = 'https://github.com/nvim-lualine/lualine.nvim' },
})

-- Directories kept ahead of the filename before the path is elided.
local MAX_DIRS = 3

-- Keeps the trailing segments; lualine's "[+]"/"[RO]" flags ride on the last one.
local function trim_path(path)
  local parts = vim.split(path, '/', { plain = true })
  if #parts <= MAX_DIRS + 1 then
    return path
  end
  return '…/' .. table.concat(vim.list_slice(parts, #parts - MAX_DIRS), '/')
end

require('lualine').setup({
  options = {
    icons_enabled = true,
    theme = 'auto',
    globalstatus = true,
  },
  sections = {
    lualine_c = {
      -- shorting_target = 0: lualine's letter-squashing runs before fmt and mangles it.
      { 'filename', path = 1, shorting_target = 0, fmt = trim_path },
    },
  },
})
