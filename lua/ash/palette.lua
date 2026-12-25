--- Ash colors: warm grays and orange, in dark and light variants.

---@class AshPalette
---@field bg string background
---@field surface string slightly raised background: current line, tabs
---@field overlay string background of selected menu items
---@field selection string visual selection
---@field border string borders, line numbers
---@field fg string text
---@field bright string text that stands out: functions
---@field soft string secondary text: types, properties
---@field muted string dimmed text: comments, operators
---@field accent string orange: keywords and whatever should be seen first
---@field amber string strings and warnings
---@field clay string constants and numbers
---@field red string errors and deletions
---@field green string additions and success
---@field diff_add string background of added lines
---@field diff_delete string background of deleted lines

---@type { dark: AshPalette, light: AshPalette }
return {
  dark = {
    bg = "#040404",
    surface = "#131210",
    overlay = "#211f1c",
    selection = "#37332f",
    border = "#58524b",
    fg = "#e8dfd4",
    bright = "#faf4eb",
    soft = "#c1b9b0",
    muted = "#a3998f",
    accent = "#ff6929",
    amber = "#f7b662",
    clay = "#c69274",
    red = "#f15363",
    green = "#a4b797",
    diff_add = "#1c2417",
    diff_delete = "#2e1216",
  },
  light = {
    bg = "#edebe9",
    surface = "#dedbd8",
    overlay = "#d0ccc8",
    selection = "#fbb374",
    border = "#696159",
    fg = "#141210",
    bright = "#000000",
    soft = "#474038",
    muted = "#534a41",
    accent = "#8c2a00",
    amber = "#6f4206",
    clay = "#6b432c",
    red = "#9c0d1b",
    green = "#3d532d",
    diff_add = "#d3dfc8",
    diff_delete = "#f3d0d0",
  },
}
