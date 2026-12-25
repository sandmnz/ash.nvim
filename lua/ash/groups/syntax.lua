--- Legacy syntax (:h group-name). Treesitter and LSP groups link to these.
---@param c AshPalette
---@param config AshConfig
return function(c, config)
  local bold, italic = config.bold, config.italic

  return {
    Comment = { fg = c.muted, italic = italic.comments },
    SpecialComment = { link = "Special" },
    Todo = { fg = c.bg, bg = c.amber, bold = bold },
    Done = { fg = c.green, bold = bold },
    Error = { fg = c.red },

    Keyword = { fg = c.accent },
    Statement = { fg = c.accent },
    Conditional = { fg = c.accent },
    Repeat = { fg = c.accent },
    Label = { link = "Statement" },
    Exception = { fg = c.accent },
    StorageClass = { fg = c.accent },
    PreProc = { fg = c.accent },
    Include = { link = "PreProc" },
    Define = { link = "PreProc" },
    Macro = { link = "PreProc" },
    PreCondit = { link = "PreProc" },

    Function = { fg = c.bright, bold = bold },
    Identifier = { fg = c.fg },
    Type = { fg = c.soft },
    Structure = { fg = c.soft },
    Typedef = { link = "Type" },

    String = { fg = c.amber, italic = italic.strings },
    Character = { fg = c.amber },
    Constant = { fg = c.clay },
    Number = { fg = c.clay },
    Float = { link = "Number" },
    Boolean = { fg = c.clay, bold = bold },

    Operator = { fg = c.muted, italic = italic.operators },
    Delimiter = { fg = c.muted },
    Special = { fg = c.clay },
    SpecialChar = { link = "Special" },
    Debug = { link = "Special" },
    Tag = { fg = c.accent },
  }
end
