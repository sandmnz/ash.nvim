--- Treesitter captures. LSP semantic tokens link to them by default.
--- Anything missing here falls back to its parent capture (@keyword.import -> @keyword) or to Neovim's default link.
---@param c AshPalette
---@param config AshConfig
return function(c, config)
  local bold, underline, italic = config.bold, config.underline, config.italic

  return {
    ["@none"] = { bg = "NONE", fg = "NONE" },
    ["@comment"] = { link = "Comment" },
    ["@comment.todo"] = { link = "Todo" },
    ["@comment.note"] = { link = "DiagnosticInfo" },
    ["@comment.warning"] = { link = "DiagnosticWarn" },
    ["@comment.error"] = { link = "DiagnosticError" },

    -- Identifiers
    ["@variable"] = { fg = c.fg },
    ["@variable.builtin"] = { fg = c.clay },
    ["@variable.parameter"] = { fg = c.fg },
    ["@variable.member"] = { fg = c.soft },
    ["@property"] = { fg = c.soft },
    ["@module"] = { fg = c.soft },
    ["@constant"] = { link = "Constant" },

    -- Literals
    ["@string"] = { link = "String" },
    ["@string.escape"] = { fg = c.clay, bold = bold },
    ["@string.special"] = { link = "SpecialChar" },
    ["@string.special.url"] = { link = "Underlined" },
    ["@character"] = { link = "Character" },
    ["@character.special"] = { link = "SpecialChar" },
    ["@boolean"] = { link = "Boolean" },
    ["@number"] = { link = "Number" },
    ["@number.float"] = { link = "Float" },

    -- Functions and types
    ["@function"] = { link = "Function" },
    ["@function.builtin"] = { fg = c.bright },
    ["@constructor"] = { fg = c.soft },
    ["@type"] = { link = "Type" },
    ["@type.definition"] = { link = "Typedef" },
    ["@attribute"] = { link = "Macro" },

    -- Keywords and punctuation
    ["@keyword"] = { link = "Keyword" },
    ["@label"] = { link = "Label" },
    ["@operator"] = { link = "Operator" },
    ["@punctuation"] = { link = "Delimiter" },
    ["@punctuation.special"] = { link = "Special" },

    -- Tags (HTML, Vue, JSX)
    ["@tag"] = { fg = c.accent },
    ["@tag.attribute"] = { fg = c.soft },
    ["@tag.delimiter"] = { fg = c.muted },

    -- Markup (Markdown, LaTeX)
    ["@markup.strong"] = { bold = bold },
    ["@markup.italic"] = { italic = italic.emphasis },
    ["@markup.underline"] = { underline = underline },
    ["@markup.strikethrough"] = { strikethrough = config.strikethrough },
    ["@markup.heading"] = { fg = c.accent, bold = bold },
    ["@markup.quote"] = { fg = c.muted, italic = italic.emphasis },
    ["@markup.raw"] = { fg = c.amber },
    ["@markup.link"] = { fg = c.accent, underline = underline },

    ["@diff.plus"] = { link = "Added" },
    ["@diff.minus"] = { link = "Removed" },
    ["@diff.delta"] = { link = "Changed" },

    -- Old nvim-treesitter names (Neovim < 0.10)
    ["@field"] = { link = "@property" },
    ["@parameter"] = { link = "@variable.parameter" },
    ["@namespace"] = { link = "@module" },
    ["@symbol"] = { link = "Constant" },
    ["@float"] = { link = "Float" },
    ["@method"] = { link = "Function" },
    ["@conditional"] = { link = "Conditional" },
    ["@repeat"] = { link = "Repeat" },
    ["@exception"] = { link = "Exception" },
    ["@include"] = { link = "Include" },
    ["@define"] = { link = "Define" },
    ["@macro"] = { link = "Macro" },
    ["@preproc"] = { link = "PreProc" },
    ["@debug"] = { link = "Debug" },
    ["@storageclass"] = { link = "StorageClass" },
    ["@structure"] = { link = "Structure" },
    ["@text.strong"] = { link = "@markup.strong" },
    ["@text.emphasis"] = { link = "@markup.italic" },
    ["@text.underline"] = { link = "@markup.underline" },
    ["@text.strike"] = { link = "@markup.strikethrough" },
    ["@text.title"] = { link = "@markup.heading" },
    ["@text.quote"] = { link = "@markup.quote" },
    ["@text.literal"] = { link = "@markup.raw" },
    ["@text.uri"] = { link = "@markup.link" },
    ["@text.reference"] = { link = "@markup.link" },
    ["@text.math"] = { link = "Special" },
    ["@text.environment"] = { link = "Macro" },
    ["@text.environment.name"] = { link = "Type" },
    ["@text.todo"] = { link = "Todo" },
    ["@text.todo.checked"] = { link = "Special" },
    ["@text.todo.unchecked"] = { link = "Special" },
    ["@text.note"] = { link = "@comment.note" },
    ["@text.warning"] = { link = "@comment.warning" },
    ["@text.danger"] = { link = "@comment.error" },
    ["@text.diff.add"] = { link = "@diff.plus" },
    ["@text.diff.delete"] = { link = "@diff.minus" },
  }
end
