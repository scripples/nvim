local ok, term = pcall(require, 'image/utils/term')
if ok then
  term.get_tty = function() return nil end
end
