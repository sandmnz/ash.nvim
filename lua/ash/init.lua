--- Ash: warm grays and orange. Structure based on gruvbox.nvim (MIT).
---@class Ash
---@field config AshConfig
local Ash = {}

---@class AshItalicConfig
---@field strings boolean?
---@field comments boolean?
---@field operators boolean?
---@field folds boolean?
---@field emphasis boolean?

---@class AshPaletteOverrides
---@field dark table<string, string>?
---@field light table<string, string>?

---@class AshConfig
---@field terminal_colors boolean?
---@field undercurl boolean?
---@field underline boolean?
---@field bold boolean?
---@field italic AshItalicConfig?
---@field strikethrough boolean?
---@field palette_overrides AshPaletteOverrides?
---@field overrides table<string, vim.api.keyset.highlight>?
---@field dim_inactive boolean?
---@field transparent_mode boolean?
local default_config = {
  terminal_colors = true,
  undercurl = true,
  underline = true,
  bold = true,
  italic = {
    strings = false,
    emphasis = true,
    comments = true,
    operators = false,
    folds = false,
  },
  strikethrough = true,
  palette_overrides = { dark = {}, light = {} },
  overrides = {},
  dim_inactive = false,
  transparent_mode = false,
}

local group_modules = { "editor", "syntax", "treesitter", "languages", "plugins" }

Ash.config = vim.deepcopy(default_config)

---@param config AshConfig?
function Ash.setup(config)
  Ash.config = vim.tbl_deep_extend("force", vim.deepcopy(default_config), config or {})
end

--- Palette for the given background (the current one by default), with palette_overrides applied.
---@param background "dark"|"light"?
---@return AshPalette
function Ash.get_palette(background)
  background = background or vim.o.background
  return vim.tbl_extend("force", require("ash.palette")[background], Ash.config.palette_overrides[background] or {})
end

---@param c AshPalette
local function set_terminal_colors(c)
  -- stylua: ignore
  local colors = {
    c.overlay, c.red, c.green, c.amber, c.accent, c.clay, c.soft, c.fg,
    c.muted, c.red, c.green, c.amber, c.accent, c.clay, c.soft, c.bright,
  }
  for i, color in ipairs(colors) do
    vim.g["terminal_color_" .. (i - 1)] = color
  end
end

---@return table<string, vim.api.keyset.highlight>
local function get_groups()
  local config = Ash.config
  local c = Ash.get_palette()
  local groups = {}

  for _, name in ipairs(group_modules) do
    for group, hl in pairs(require("ash.groups." .. name)(c, config)) do
      groups[group] = hl
    end
  end

  for group, hl in pairs(config.overrides) do
    local base = groups[group] or {}
    -- "link" cannot be mixed with other attributes (:h hi-link)
    if base.link or hl.link then
      base = {}
    end
    groups[group] = vim.tbl_extend("force", base, hl)
  end

  return groups
end

function Ash.load()
  if vim.fn.has("nvim-0.8") == 0 then
    vim.notify_once("ash.nvim: Neovim 0.8 or later is required", vim.log.levels.ERROR)
    return
  end

  vim.cmd("highlight clear")
  vim.g.colors_name = "ash"
  vim.o.termguicolors = true

  if Ash.config.terminal_colors then
    set_terminal_colors(Ash.get_palette())
  end
  for group, hl in pairs(get_groups()) do
    vim.api.nvim_set_hl(0, group, hl)
  end
end

return Ash
