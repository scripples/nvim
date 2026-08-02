-- image.nvim: renders images inline in the buffer via the kitty graphics protocol.
-- Works on markdown/html/css image links and on directly-opened image files.
--
-- processor = 'magick_cli' shells out to ImageMagick. It prefers the v7 `magick`
-- binary and falls back to v6 `convert` + `identify`, which is what is installed
-- here — so no luarocks/magick_rock setup is needed.
vim.pack.add({ 'https://github.com/3rd/image.nvim' })

require('image').setup({
  backend = 'kitty',
  processor = 'magick_cli',
  integrations = {
    markdown = {
      enabled = true,
      clear_in_insert_mode = true,
      -- Only resolve images for the file being edited; scanning every buffer
      -- turns a big note tree into a lot of ImageMagick calls.
      only_render_image_at_cursor = false,
      filetypes = { 'markdown', 'vimwiki' },
    },
    html = { enabled = false },
    css = { enabled = false },
  },
  max_width_window_percentage = 60,
  window_overlap_clear_enabled = true,
  window_overlap_clear_ft_ignore = { 'cmp_menu', 'cmp_docs', 'snacks_notif', '' },
  editor_only_render_when_focused = true,
  tmux_show_only_in_active_window = true,
  hijack_file_patterns = { '*.png', '*.jpg', '*.jpeg', '*.gif', '*.webp', '*.avif' },
})
