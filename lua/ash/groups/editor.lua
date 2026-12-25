--- Neovim UI: windows, menus, search, diagnostics and diffs.
---@param c AshPalette
---@param config AshConfig
return function(c, config)
  local bold, underline, undercurl = config.bold, config.underline, config.undercurl
  local bg = not config.transparent_mode and c.bg or nil
  -- If the float background is overridden, borders and titles follow it
  local float_bg = (config.overrides.NormalFloat or {}).bg

  return {
    -- One group per color, to link to from overrides
    AshFg = { fg = c.fg },
    AshBright = { fg = c.bright },
    AshSoft = { fg = c.soft },
    AshMuted = { fg = c.muted },
    AshBorder = { fg = c.border },
    AshOverlay = { fg = c.overlay },
    AshAccent = { fg = c.accent },
    AshAccentBold = { fg = c.accent, bold = bold },
    AshAmber = { fg = c.amber },
    AshAmberBold = { fg = c.amber, bold = bold },
    AshClay = { fg = c.clay },
    AshRed = { fg = c.red },
    AshRedBold = { fg = c.red, bold = bold },
    AshGreen = { fg = c.green },
    AshGreenBold = { fg = c.green, bold = bold },

    -- Windows
    Normal = { fg = c.fg, bg = bg },
    NormalNC = { fg = c.fg, bg = config.dim_inactive and c.surface or bg },
    NormalFloat = { fg = c.fg, bg = bg },
    FloatBorder = { fg = c.border, bg = float_bg },
    FloatTitle = { fg = c.accent, bg = float_bg, bold = bold },
    FloatFooter = { link = "FloatTitle" },
    WinSeparator = { fg = c.border },
    WinBar = { fg = c.fg, bold = bold },
    WinBarNC = { fg = c.muted },
    StatusLine = { fg = c.fg },
    StatusLineNC = { fg = c.muted },
    TabLine = { fg = c.muted, bg = c.surface },
    TabLineFill = { bg = c.surface },
    TabLineSel = { fg = c.bg, bg = c.accent, bold = bold },

    -- Cursor, columns and auxiliary text
    Cursor = { fg = c.bg, bg = c.accent },
    vCursor = { link = "Cursor" },
    iCursor = { link = "Cursor" },
    lCursor = { link = "Cursor" },
    CursorLine = { bg = c.surface },
    CursorColumn = { bg = c.surface },
    ColorColumn = { bg = c.surface },
    LineNr = { fg = c.border },
    CursorLineNr = { fg = c.accent, bold = bold },
    SignColumn = {},
    FoldColumn = { fg = c.border },
    Folded = { fg = c.muted, bg = c.surface, italic = config.italic.folds },
    NonText = { fg = c.border },
    Whitespace = { fg = c.overlay },
    EndOfBuffer = { fg = c.border },
    SpecialKey = { fg = c.border },
    Conceal = { fg = c.muted },

    -- Selection and search
    Visual = { bg = c.selection },
    VisualNOS = { link = "Visual" },
    Search = { fg = c.bg, bg = c.amber },
    CurSearch = { fg = c.bg, bg = c.accent, bold = bold },
    IncSearch = { link = "CurSearch" },
    Substitute = { link = "CurSearch" },
    MatchParen = { fg = c.accent, bg = c.overlay, bold = bold },
    QuickFixLine = { bg = c.overlay, bold = bold },

    -- Messages
    Directory = { fg = c.accent },
    Title = { fg = c.accent, bold = bold },
    Question = { fg = c.amber },
    MoreMsg = { fg = c.amber },
    ModeMsg = { fg = c.muted },
    ErrorMsg = { fg = c.red, bold = bold },
    WarningMsg = { fg = c.amber },

    -- Completion menu
    Pmenu = { fg = c.fg, bg = bg },
    PmenuSel = { fg = c.fg, bg = c.overlay, bold = bold },
    PmenuSbar = {},
    PmenuThumb = { bg = c.border },
    PmenuMatch = { fg = c.accent, bold = bold },
    PmenuMatchSel = { fg = c.accent, bg = c.overlay, bold = bold },
    WildMenu = { link = "PmenuSel" },

    -- Spelling
    SpellBad = { undercurl = undercurl, sp = c.red },
    SpellCap = { undercurl = undercurl, sp = c.amber },
    SpellRare = { undercurl = undercurl, sp = c.clay },
    SpellLocal = { undercurl = undercurl, sp = c.muted },

    -- Diffs
    DiffAdd = { bg = c.diff_add },
    DiffDelete = { fg = c.red, bg = c.diff_delete },
    DiffChange = { bg = c.surface },
    DiffText = { bg = c.selection, bold = bold },
    Added = { fg = c.green },
    Changed = { fg = c.amber },
    Removed = { fg = c.red },

    -- Diagnostics. Signs, virtual text and floats link to these by default
    DiagnosticError = { fg = c.red },
    DiagnosticWarn = { fg = c.amber },
    DiagnosticInfo = { fg = c.soft },
    DiagnosticHint = { fg = c.muted },
    DiagnosticOk = { fg = c.green },
    DiagnosticUnderlineError = { undercurl = undercurl, sp = c.red },
    DiagnosticUnderlineWarn = { undercurl = undercurl, sp = c.amber },
    DiagnosticUnderlineInfo = { undercurl = undercurl, sp = c.soft },
    DiagnosticUnderlineHint = { undercurl = undercurl, sp = c.muted },
    DiagnosticUnderlineOk = { undercurl = undercurl, sp = c.green },
    DiagnosticUnnecessary = { fg = c.muted },
    DiagnosticDeprecated = { strikethrough = config.strikethrough, sp = c.red },

    -- LSP
    LspReferenceText = { bg = c.overlay },
    LspReferenceRead = { bg = c.overlay },
    LspReferenceWrite = { bg = c.overlay, bold = bold },
    LspReferenceTarget = { link = "LspReferenceText" },
    LspSignatureActiveParameter = { fg = c.accent, bold = bold },
    LspInlayHint = { fg = c.muted, italic = config.italic.comments },

    -- Built-in debugger (termdebug)
    debugPC = { link = "DiffAdd" },
    debugBreakpoint = { fg = c.red },

    Underlined = { fg = c.accent, underline = underline },
  }
end
