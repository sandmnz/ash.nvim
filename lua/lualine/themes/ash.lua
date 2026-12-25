--- Statusline in Ash colors. Same look in every mode.
local c = require("ash").get_palette()
local normal = {
  a = { fg = c.bg, bg = c.accent, gui = "bold" },
  b = { fg = c.fg, bg = c.overlay },
  c = { fg = c.soft, bg = c.surface },
}
local inactive = { fg = c.muted, bg = c.surface }
return {
  normal = normal,
  insert = normal,
  visual = normal,
  replace = normal,
  command = normal,
  terminal = normal,
  inactive = { a = inactive, b = inactive, c = inactive },
}
