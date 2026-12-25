--- Plugin highlight groups.
---@param c AshPalette
---@param config AshConfig
return function(c, config)
  local bold, underline, undercurl = config.bold, config.underline, config.undercurl

  -- Solid color block, with the theme background as text color
  local function block(color)
    return { fg = c.bg, bg = color, bold = bold }
  end

  local groups = {
    -- blink.cmp. BlinkCmpKind* links to BlinkCmpKind: kinds stay gray
    BlinkCmpMenuBorder = { link = "FloatBorder" },
    BlinkCmpLabel = { fg = c.fg },
    BlinkCmpLabelMatch = { fg = c.accent, bold = bold },
    BlinkCmpLabelDeprecated = { fg = c.fg },
    BlinkCmpLabelDetail = { fg = c.fg },
    BlinkCmpLabelDescription = { fg = c.fg },
    BlinkCmpKind = { fg = c.muted },
    BlinkCmpSource = { fg = c.fg },
    BlinkCmpGhostText = { fg = c.border },

    -- carbon.nvim
    CarbonFile = { link = "AshFg" },
    CarbonExe = { link = "AshAmber" },
    CarbonSymlink = { link = "AshClay" },
    CarbonBrokenSymlink = { link = "AshRed" },
    CarbonIndicator = { link = "AshMuted" },
    CarbonDanger = { link = "AshRed" },
    CarbonPending = { link = "AshAmber" },

    -- coc.nvim
    CocErrorSign = { link = "DiagnosticError" },
    CocWarningSign = { link = "DiagnosticWarn" },
    CocInfoSign = { link = "DiagnosticInfo" },
    CocHintSign = { link = "DiagnosticHint" },
    CocErrorFloat = { link = "DiagnosticError" },
    CocWarningFloat = { link = "DiagnosticWarn" },
    CocInfoFloat = { link = "DiagnosticInfo" },
    CocHintFloat = { link = "DiagnosticHint" },
    CocDiagnosticsError = { link = "DiagnosticError" },
    CocDiagnosticsWarning = { link = "DiagnosticWarn" },
    CocDiagnosticsInfo = { link = "DiagnosticInfo" },
    CocDiagnosticsHint = { link = "DiagnosticHint" },
    CocErrorHighlight = { link = "DiagnosticUnderlineError" },
    CocWarningHighlight = { link = "DiagnosticUnderlineWarn" },
    CocInfoHighlight = { link = "DiagnosticUnderlineInfo" },
    CocHintHighlight = { link = "DiagnosticUnderlineHint" },
    CocSearch = { link = "AshAccentBold" },
    CocSelectedText = { link = "AshAccent" },
    CocMenuSel = { link = "PmenuSel" },
    CocCodeLens = { link = "LspCodeLens" },

    -- dashboard-nvim
    DashboardHeader = { link = "AshAccent" },
    DashboardCenter = { link = "AshFg" },
    DashboardShortCut = { link = "AshAmber" },
    DashboardFooter = { fg = c.muted, italic = config.italic.emphasis },

    -- nvim-dap and nvim-dap-ui
    DapBreakpointSymbol = { fg = c.red },
    DapStoppedSymbol = { fg = c.green },
    DapUIBreakpointsCurrentLine = { link = "AshAccentBold" },
    DapUIBreakpointsDisabledLine = { link = "AshBorder" },
    DapUIBreakpointsInfo = { link = "AshSoft" },
    DapUIBreakpointsLine = { link = "AshAmber" },
    DapUIBreakpointsPath = { link = "AshSoft" },
    DapUICurrentFrameName = { link = "AshAccentBold" },
    DapUIDecoration = { link = "AshBorder" },
    DapUIEndofBuffer = { link = "EndOfBuffer" },
    DapUIFloatBorder = { link = "FloatBorder" },
    DapUILineNumber = { link = "AshAmber" },
    DapUIModifiedValue = { link = "AshAccentBold" },
    DapUIPlayPause = { link = "AshGreen" },
    DapUIRestart = { link = "AshGreen" },
    DapUIScope = { link = "AshAccent" },
    DapUISource = { link = "AshFg" },
    DapUIStepBack = { link = "AshSoft" },
    DapUIStepInto = { link = "AshSoft" },
    DapUIStepOut = { link = "AshSoft" },
    DapUIStepOver = { link = "AshSoft" },
    DapUIStop = { link = "AshRed" },
    DapUIStoppedThread = { link = "AshAccent" },
    DapUIThread = { link = "AshGreen" },
    DapUIType = { link = "Type" },
    DapUIUnavailable = { link = "AshBorder" },
    DapUIWatchesEmpty = { link = "AshMuted" },
    DapUIWatchesError = { link = "AshRed" },
    DapUIWatchesValue = { link = "AshAmber" },
    DapUIWinSelect = { link = "AshAccentBold" },

    -- diffview.nvim
    DiffviewStatusModified = { link = "AshAmberBold" },
    DiffviewFilePanelInsertions = { link = "AshGreenBold" },
    DiffviewFilePanelDeletions = { link = "AshRedBold" },

    -- vim-dirvish
    DirvishPathTail = { link = "Directory" },
    DirvishArg = { link = "AshAmber" },

    -- gitsigns.nvim
    GitSignsAdd = { fg = c.green },
    GitSignsChange = { fg = c.amber },
    GitSignsDelete = { fg = c.red },

    -- indent-blankline.nvim
    IblIndent = { fg = c.overlay },

    -- vim-illuminate
    IlluminatedWordText = { link = "LspReferenceText" },
    IlluminatedWordRead = { link = "LspReferenceRead" },
    IlluminatedWordWrite = { link = "LspReferenceWrite" },

    -- lspsaga.nvim
    LspSagaCodeActionTitle = { link = "Title" },
    LspSagaCodeActionBorder = { link = "FloatBorder" },
    LspSagaCodeActionContent = { link = "AshFg" },
    LspSagaLspFinderBorder = { link = "FloatBorder" },
    LspSagaAutoPreview = { link = "AshAccent" },
    LspSagaDefPreviewBorder = { link = "FloatBorder" },
    LspSagaHoverBorder = { link = "FloatBorder" },
    LspSagaRenameBorder = { link = "FloatBorder" },
    LspSagaDiagnosticSource = { link = "AshMuted" },
    LspSagaDiagnosticBorder = { link = "FloatBorder" },
    LspSagaDiagnosticHeader = { link = "Title" },
    LspSagaSignatureHelpBorder = { link = "FloatBorder" },
    TargetWord = { link = "AshAccentBold" },
    FinderSeparator = { link = "AshBorder" },
    SagaShadow = { fg = c.bg },

    -- mason.nvim
    MasonHeader = block(c.accent),
    MasonHeaderSecondary = block(c.amber),
    MasonHighlight = { fg = c.accent },
    MasonHighlightBlock = { fg = c.bg, bg = c.accent },
    MasonHighlightBlockBold = block(c.accent),
    MasonHighlightSecondary = { fg = c.amber },
    MasonHighlightBlockSecondary = { fg = c.bg, bg = c.amber },
    MasonHighlightBlockBoldSecondary = block(c.amber),
    MasonMuted = { fg = c.muted },
    MasonMutedBlock = { fg = c.fg, bg = c.overlay },
    MasonMutedBlockBold = { fg = c.fg, bg = c.overlay, bold = bold },

    -- mini.nvim
    MiniAnimateCursor = { reverse = true, nocombine = true },
    MiniAnimateNormalFloat = { link = "NormalFloat" },
    MiniClueBorder = { link = "FloatBorder" },
    MiniClueDescGroup = { link = "AshAmber" },
    MiniClueDescSingle = { link = "NormalFloat" },
    MiniClueNextKey = { link = "AshAccent" },
    MiniClueNextKeyWithPostkeys = { link = "AshAccentBold" },
    MiniClueSeparator = { link = "AshBorder" },
    MiniClueTitle = { link = "FloatTitle" },
    MiniCompletionActiveParameter = { link = "LspSignatureActiveParameter" },
    MiniCursorword = { link = "LspReferenceText" },
    MiniCursorwordCurrent = { link = "LspReferenceText" },
    MiniDepsChangeAdded = { link = "Added" },
    MiniDepsChangeRemoved = { link = "Removed" },
    MiniDepsHint = { link = "DiagnosticHint" },
    MiniDepsInfo = { link = "DiagnosticInfo" },
    MiniDepsMsgBreaking = { link = "DiagnosticWarn" },
    MiniDepsPlaceholder = { link = "Comment" },
    MiniDepsTitle = { link = "Title" },
    MiniDepsTitleError = { link = "DiffDelete" },
    MiniDepsTitleSame = { link = "DiffChange" },
    MiniDepsTitleUpdate = { link = "DiffAdd" },
    MiniDiffOverAdd = { link = "DiffAdd" },
    MiniDiffOverChange = { link = "DiffText" },
    MiniDiffOverContext = { link = "DiffChange" },
    MiniDiffOverDelete = { link = "DiffDelete" },
    MiniDiffSignAdd = { link = "GitSignsAdd" },
    MiniDiffSignChange = { link = "GitSignsChange" },
    MiniDiffSignDelete = { link = "GitSignsDelete" },
    MiniFilesBorder = { link = "FloatBorder" },
    MiniFilesBorderModified = { link = "DiagnosticWarn" },
    MiniFilesCursorLine = { bg = c.overlay },
    MiniFilesDirectory = { link = "Directory" },
    MiniFilesFile = { link = "AshFg" },
    MiniFilesNormal = { link = "NormalFloat" },
    MiniFilesTitle = { fg = c.muted },
    MiniFilesTitleFocused = { link = "FloatTitle" },
    MiniHipatternsFixme = block(c.red),
    MiniHipatternsHack = block(c.amber),
    MiniHipatternsNote = block(c.muted),
    MiniHipatternsTodo = block(c.soft),
    MiniIconsAzure = { link = "AshSoft" },
    MiniIconsBlue = { link = "AshSoft" },
    MiniIconsCyan = { link = "AshMuted" },
    MiniIconsGreen = { link = "AshGreen" },
    MiniIconsGrey = { link = "AshFg" },
    MiniIconsOrange = { link = "AshAccent" },
    MiniIconsPurple = { link = "AshClay" },
    MiniIconsRed = { link = "AshRed" },
    MiniIconsYellow = { link = "AshAmber" },
    MiniIndentscopeSymbol = { fg = c.accent },
    MiniIndentscopeSymbolOff = { link = "MiniIndentscopeSymbol" },
    MiniJump = { undercurl = undercurl, sp = c.clay },
    MiniJump2dDim = { link = "AshBorder" },
    MiniJump2dSpot = { fg = c.accent, bold = bold, nocombine = true },
    MiniJump2dSpotAhead = { fg = c.clay, nocombine = true },
    MiniJump2dSpotUnique = { fg = c.amber, bold = bold, nocombine = true },
    MiniMapNormal = { link = "NormalFloat" },
    MiniMapSymbolCount = { link = "Special" },
    MiniMapSymbolLine = { link = "Title" },
    MiniMapSymbolView = { link = "Delimiter" },
    MiniNotifyBorder = { link = "FloatBorder" },
    MiniNotifyNormal = { link = "NormalFloat" },
    MiniNotifyTitle = { link = "FloatTitle" },
    MiniOperatorsExchangeFrom = { link = "IncSearch" },
    MiniPickBorder = { link = "FloatBorder" },
    MiniPickBorderBusy = { link = "DiagnosticWarn" },
    MiniPickBorderText = { link = "FloatTitle" },
    MiniPickHeader = { link = "Title" },
    MiniPickIconDirectory = { link = "Directory" },
    MiniPickIconFile = { link = "AshFg" },
    MiniPickMatchCurrent = { bg = c.overlay, bold = bold },
    MiniPickMatchMarked = { link = "Visual" },
    MiniPickMatchRanges = { link = "AshAccentBold" },
    MiniPickNormal = { link = "NormalFloat" },
    MiniPickPreviewLine = { link = "CursorLine" },
    MiniPickPreviewRegion = { link = "IncSearch" },
    MiniPickPrompt = { link = "AshAccent" },
    MiniStarterCurrent = { nocombine = true },
    MiniStarterFooter = { link = "AshMuted" },
    MiniStarterHeader = { link = "Title" },
    MiniStarterInactive = { link = "Comment" },
    MiniStarterItem = { link = "Normal" },
    MiniStarterItemBullet = { link = "Delimiter" },
    MiniStarterItemPrefix = { link = "AshAccent" },
    MiniStarterQuery = { link = "AshAmber" },
    MiniStarterSection = { link = "AshSoft" },
    MiniStatuslineDevinfo = { fg = c.fg, bg = c.overlay },
    MiniStatuslineFileinfo = { fg = c.fg, bg = c.overlay },
    MiniStatuslineFilename = { fg = c.soft, bg = c.surface },
    MiniStatuslineInactive = { fg = c.muted, bg = c.surface },
    MiniStatuslineModeCommand = block(c.accent),
    MiniStatuslineModeInsert = block(c.accent),
    MiniStatuslineModeNormal = block(c.accent),
    MiniStatuslineModeOther = block(c.accent),
    MiniStatuslineModeReplace = block(c.accent),
    MiniStatuslineModeVisual = block(c.accent),
    MiniSurround = { link = "IncSearch" },
    MiniTablineCurrent = { link = "TabLineSel" },
    MiniTablineFill = { link = "TabLineFill" },
    MiniTablineHidden = { link = "TabLine" },
    MiniTablineModifiedCurrent = block(c.amber),
    MiniTablineModifiedHidden = { fg = c.amber, bg = c.surface },
    MiniTablineModifiedVisible = { fg = c.amber, bg = c.surface, bold = bold },
    MiniTablineTabpagesection = { link = "Search" },
    MiniTablineVisible = { fg = c.fg, bg = c.surface },
    MiniTestEmphasis = { bold = bold },
    MiniTestFail = { link = "AshRedBold" },
    MiniTestPass = { link = "AshGreenBold" },
    MiniTrailspace = { bg = c.red },

    -- nvim-navic. Icons are defined at the end of this file
    NavicText = { link = "AshSoft" },
    NavicSeparator = { link = "AshBorder" },

    -- neogit
    NeogitDiffAdd = { link = "DiffAdd" },
    NeogitDiffDelete = { link = "DiffDelete" },
    NeogitHunkHeader = { fg = c.soft, bg = c.surface },
    NeogitHunkHeaderHighlight = { fg = c.accent, bg = c.overlay, bold = bold },

    -- neo-tree.nvim
    NeoTreeFloatBorder = { link = "FloatBorder" },
    NeoTreeTitleBar = { link = "TabLineSel" },
    NeoTreeDirectoryIcon = { fg = c.accent },
    NeoTreeDirectoryName = { fg = c.fg },

    -- NERDTree
    NERDTreeDir = { link = "AshFg" },
    NERDTreeDirSlash = { link = "AshAccent" },
    NERDTreeOpenable = { link = "AshAccent" },
    NERDTreeClosable = { link = "AshAccent" },
    NERDTreeFile = { link = "AshFg" },
    NERDTreeExecFile = { link = "AshAmber" },
    NERDTreeUp = { link = "AshMuted" },
    NERDTreeCWD = { link = "AshAccentBold" },
    NERDTreeHelp = { link = "AshMuted" },
    NERDTreeToggleOn = { link = "AshGreen" },
    NERDTreeToggleOff = { link = "AshRed" },

    -- netrw
    netrwDir = { link = "Directory" },
    netrwClassify = { link = "AshAccent" },
    netrwLink = { link = "AshMuted" },
    netrwSymLink = { link = "AshClay" },
    netrwExe = { link = "AshAmber" },
    netrwComment = { link = "Comment" },
    netrwList = { link = "AshSoft" },
    netrwHelpCmd = { link = "AshAccent" },
    netrwCmdSep = { link = "AshBorder" },
    netrwVersion = { link = "AshMuted" },

    -- noice.nvim. The LSP hover is told apart by its background, so its border blends in
    NoicePopup = { fg = c.fg, bg = c.overlay },
    NoicePopupBorder = { fg = c.overlay, bg = c.overlay },
    NoiceCursor = { link = "Cursor" },
    NoiceCmdlinePopupBorder = { link = "DiagnosticInfo" },
    NoiceCmdlinePopupBorderSearch = { link = "DiagnosticWarn" },
    NoiceCmdlineIcon = { link = "DiagnosticInfo" },
    NoiceCmdlineIconSearch = { link = "DiagnosticWarn" },
    NoiceConfirmBorder = { link = "DiagnosticInfo" },

    -- nvim-cmp. CmpItemKind* links to CmpItemKind
    CmpItemAbbr = { fg = c.fg },
    CmpItemAbbrDeprecated = { fg = c.muted, strikethrough = config.strikethrough },
    CmpItemAbbrMatch = { fg = c.accent, bold = bold },
    CmpItemAbbrMatchFuzzy = { fg = c.accent },
    CmpItemKind = { fg = c.muted },
    CmpItemMenu = { fg = c.muted },

    -- nvim-notify
    NotifyDEBUGBorder = { link = "AshBorder" },
    NotifyERRORBorder = { link = "AshRed" },
    NotifyINFOBorder = { link = "AshBorder" },
    NotifyTRACEBorder = { link = "AshBorder" },
    NotifyWARNBorder = { link = "AshAmber" },

    -- nvim-tree.lua
    NvimTreeFolderName = { fg = c.fg },
    NvimTreeOpenedFolderName = { fg = c.fg, bold = bold },
    NvimTreeFolderIcon = { fg = c.accent },
    NvimTreeRootFolder = { fg = c.accent, bold = bold },
    NvimTreeIndentMarker = { fg = c.border },
    NvimTreeSymlink = { fg = c.accent, underline = underline },
    NvimTreeFileIcon = { fg = c.fg }, -- no background: by default it inherits Normal's and covers the cursor line
    NvimTreeSymlinkIcon = { fg = c.fg },
    NvimTreeExecFile = { fg = c.amber },
    NvimTreeSpecialFile = { fg = c.accent, bold = bold },
    NvimTreeImageFile = { fg = c.amber },
    NvimTreeOpenedFile = { fg = c.clay },
    NvimTreeWindowPicker = block(c.accent),
    NvimTreeGitDirtyIcon = { fg = c.amber }, -- modified
    NvimTreeGitStagedIcon = { fg = c.green }, -- staged
    NvimTreeGitNewIcon = { fg = c.green }, -- new (untracked)
    NvimTreeGitDeletedIcon = { fg = c.red }, -- deleted
    NvimTreeGitRenamedIcon = { fg = c.clay }, -- renamed
    NvimTreeGitMergeIcon = { fg = c.accent }, -- merge conflict
    NvimTreeGitIgnoredIcon = { fg = c.border }, -- ignored

    -- snacks.nvim (picker)
    SnacksPicker = { link = "NormalFloat" },
    SnacksPickerBorder = { link = "FloatBorder" },
    SnacksPickerTitle = { link = "FloatTitle" },
    SnacksPickerListCursorLine = { bg = c.overlay, bold = bold },
    SnacksPickerMatch = { link = "AshAccentBold" },
    SnacksPickerPrompt = { link = "AshAccent" },
    SnacksPickerDir = { link = "AshMuted" },
    SnacksPickerPathHidden = { link = "AshMuted" },
    SnacksPickerPathIgnored = { link = "AshBorder" },
    SnacksPickerGitStatusUntracked = { link = "AshGreen" },

    -- vim-startify
    StartifyHeader = { link = "AshAccent" },
    StartifySection = { link = "Title" },
    StartifyBracket = { link = "Delimiter" },
    StartifyNumber = { link = "AshAmber" },
    StartifyFile = { link = "AshFg" },
    StartifyPath = { link = "AshMuted" },
    StartifySlash = { link = "AshMuted" },
    StartifyVar = { link = "StartifyPath" },
    StartifySelect = { link = "Title" },
    StartifySpecial = { link = "AshBorder" },
    StartifyFooter = { link = "AshBorder" },

    -- telescope.nvim
    TelescopeNormal = { link = "NormalFloat" },
    TelescopeSelection = { bg = c.overlay, bold = bold },
    TelescopeSelectionCaret = { link = "TelescopeSelection" },
    TelescopeMultiSelection = { fg = c.soft },
    TelescopeMatching = { fg = c.accent, bold = bold },
    TelescopePromptPrefix = { fg = c.accent },
    TelescopeBorder = { link = "TelescopeNormal" },
    TelescopePromptBorder = { link = "TelescopeBorder" },
    TelescopeResultsBorder = { link = "TelescopeBorder" },
    TelescopePreviewBorder = { link = "TelescopeBorder" },

    -- nvim-treesitter-context
    TreesitterContext = { bg = c.surface },

    -- trouble.nvim. No background, so the cursor line is not covered
    TroubleIconFile = { fg = c.fg },
    TroubleText = { fg = c.fg },

    -- which-key.nvim
    WhichKey = { fg = c.accent },
    WhichKeyNormal = { fg = c.fg, bg = c.surface },
    WhichKeyTitle = { fg = c.accent, bg = c.surface, bold = bold },
    WhichKeyGroup = { fg = c.amber },
    WhichKeyDesc = { fg = c.fg },
    WhichKeySeparator = { fg = c.border },
  }

  for _, level in ipairs({ "DEBUG", "ERROR", "INFO", "TRACE", "WARN" }) do
    local color = ({ ERROR = "AshRed", WARN = "AshAmber", INFO = "AshSoft" })[level] or "AshMuted"
    groups["Notify" .. level .. "Icon"] = { link = color }
    groups["Notify" .. level .. "Title"] = { link = color }
  end

  -- nvim-navic icons, by what they represent
  local navic = {
    Function = { "Constructor", "Function", "Method" },
    Type = { "Class", "Enum", "Interface", "Struct", "TypeParameter" },
    Constant = { "Boolean", "Constant", "EnumMember", "Null", "Number" },
    String = { "String" },
    Operator = { "Operator" },
    AshSoft = { "Array", "Field", "File", "Key", "Module", "Namespace", "Object", "Package", "Property" },
    AshFg = { "Variable" },
    AshAccent = { "Event" },
  }
  for target, kinds in pairs(navic) do
    for _, kind in ipairs(kinds) do
      groups["NavicIcons" .. kind] = { link = target }
    end
  end

  -- Nested brackets and indent guides
  local rainbow = {
    Red = "AshRed",
    Orange = "AshAccent",
    Yellow = "AshAmber",
    Green = "AshGreen",
    Blue = "AshSoft",
    Cyan = "AshMuted",
    Violet = "AshClay",
  }
  for name, target in pairs(rainbow) do
    local color = c[target:sub(4):lower()]
    groups["RainbowDelimiter" .. name] = { link = target }
    groups["TSRainbow" .. name] = { link = target }
    groups["BlinkPairs" .. (name == "Violet" and "Purple" or name)] = { link = target }
    groups["BlinkIndent" .. name] = { link = target }
    groups["BlinkIndent" .. name .. "Underline"] = { underline = underline, sp = color }
  end

  return groups
end
