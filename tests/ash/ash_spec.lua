local ash = require("ash")
local original = require("tests.fixtures.original")

local function hl(name)
  local out = {}
  for key, value in pairs(vim.api.nvim_get_hl(0, { name = name, link = false })) do
    if key == "fg" or key == "bg" or key == "sp" then
      out[key] = string.format("#%06x", value)
    elseif value == true and key ~= "default" then
      out[key] = true
    end
  end
  return out
end

local function load(background, config)
  vim.o.background = background
  ash.setup(config)
  ash.load()
end

local function terminal_colors()
  local colors = {}
  for i = 0, 15 do
    colors[i + 1] = vim.g["terminal_color_" .. i]
  end
  return colors
end

describe("ash", function()
  for _, background in ipairs({ "dark", "light" }) do
    it("matches the original theme when transparent: " .. background, function()
      load(background, { transparent_mode = true })
      for group, expected in pairs(original[background]) do
        if group == "terminal" then
          assert.are.same(expected, terminal_colors())
        else
          assert.are.same({ group, expected }, { group, hl(group) })
        end
      end
    end)

    it("sets a solid background by default: " .. background, function()
      load(background)
      local bg = require("ash.palette")[background].bg
      for _, group in ipairs({ "Normal", "NormalNC", "NormalFloat", "Pmenu" }) do
        assert.are.same({ group, bg }, { group, hl(group).bg })
      end
    end)
  end

  it("reloads itself when background changes", function()
    ash.setup()
    vim.o.background = "dark"
    vim.cmd.colorscheme("ash")
    vim.o.background = "light"
    assert.are.same("ash", vim.g.colors_name)
    assert.are.same(require("ash.palette").light.fg, hl("Normal").fg)
  end)

  it("has no links to missing Ash groups", function()
    load("dark")
    local groups = vim.api.nvim_get_hl(0, {})
    for name, def in pairs(groups) do
      if def.link and def.link:match("^Ash") then
        assert.is_truthy(groups[def.link], name .. " -> " .. def.link)
      end
    end
  end)

  it("starts from the defaults on every setup() call", function()
    ash.setup()
    local default = vim.deepcopy(ash.config)
    ash.setup({ undercurl = false, italic = { comments = false }, overrides = { Normal = { fg = "#00ff00" } } })
    assert.is_false(ash.config.undercurl)
    assert.is_false(ash.config.italic.comments)
    assert.is_true(ash.config.italic.emphasis)
    ash.setup()
    assert.are.same(default, ash.config)
  end)

  it("changes, creates and unlinks groups through overrides", function()
    load("dark", {
      overrides = {
        ColorColumn = { bg = "#ff9900" },
        New = { fg = "#ff9900" },
        TelescopePreviewBorder = { fg = "#990000" },
        Search = { link = "Visual" },
      },
    })
    assert.are.same({ bg = "#ff9900" }, hl("ColorColumn"))
    assert.are.same({ fg = "#ff9900" }, hl("New"))
    assert.are.same({ fg = "#990000" }, hl("TelescopePreviewBorder"))
    assert.are.same(hl("Visual"), hl("Search"))
  end)

  it("makes float borders and titles follow the NormalFloat background", function()
    load("dark", { overrides = { NormalFloat = { bg = "#ff9900" } } })
    assert.are.same("#ff9900", hl("FloatTitle").bg)
    assert.are.same("#ff9900", hl("FloatBorder").bg)
  end)

  it("applies palette_overrides per background without leaking", function()
    local config = { palette_overrides = { dark = { muted = "#ff9900" } } }
    load("dark", config)
    assert.are.same("#ff9900", hl("Comment").fg)
    load("light", config)
    assert.are.same(require("ash.palette").light.muted, hl("Comment").fg)
    load("dark")
    assert.are.same(require("ash.palette").dark.muted, hl("Comment").fg)
  end)

  it("respects disabled styles", function()
    load("dark", { bold = false, undercurl = false, italic = { comments = false } })
    assert.is_nil(hl("Function").bold)
    assert.is_nil(hl("SpellBad").undercurl)
    assert.is_nil(hl("Comment").italic)
  end)

  it("leaves terminal colors alone when terminal_colors is false", function()
    for i = 0, 15 do
      vim.g["terminal_color_" .. i] = nil
    end
    load("dark", { terminal_colors = false })
    assert.are.same({}, terminal_colors())
  end)

  it("has a lualine theme that follows background", function()
    ash.setup()
    for _, background in ipairs({ "dark", "light" }) do
      vim.o.background = background
      local theme = dofile("lua/lualine/themes/ash.lua")
      assert.are.same(require("ash.palette")[background].accent, theme.normal.a.bg)
    end
  end)

  it("has no gruvbox code left", function()
    for _, file in ipairs(vim.fn.glob("{lua,colors}/**/*.lua", true, true)) do
      for _, line in ipairs(vim.fn.readfile(file)) do
        local credit = line:find("Structure based on gruvbox.nvim", 1, true)
        assert.is_true(credit ~= nil or not line:lower():find("gruvbox"), file .. ": " .. line)
      end
    end
  end)
end)
