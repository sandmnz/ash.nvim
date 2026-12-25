# ash.nvim

A Neovim colorscheme in warm grays and orange, with dark and light variants. Most code is gray; orange marks keywords.

## Requirements

- Neovim 0.8 or later (tested on 0.13)
- A terminal with 24-bit color

## Installation

With [lazy.nvim](https://github.com/folke/lazy.nvim); replace `USER` with the account hosting the repository:

```lua
{
  "USER/ash.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    require("ash").setup()
    vim.cmd.colorscheme("ash")
  end,
}
```

`vim.o.background` selects the variant: `"dark"` or `"light"`. The theme reloads itself when it changes.

## Configuration

Call `setup()` before `:colorscheme ash`. Defaults:

```lua
require("ash").setup({
  terminal_colors = true, -- :terminal colors
  undercurl = true,
  underline = true,
  bold = true,
  italic = {
    strings = false,
    emphasis = true, -- italics and quotes in Markdown
    comments = true,
    operators = false,
    folds = false,
  },
  strikethrough = true,
  palette_overrides = { dark = {}, light = {} },
  overrides = {},
  dim_inactive = false, -- different background in unfocused windows
  transparent_mode = false, -- true: do not set a background
})
```

`palette_overrides` changes [palette](lua/ash/palette.lua) colors per variant. `overrides` changes or creates highlight
groups, using `nvim_set_hl()` attributes:

```lua
require("ash").setup({
  palette_overrides = {
    dark = { accent = "#ff8800" },
  },
  overrides = {
    SignColumn = { bg = "#131210" },
    ["@lsp.type.method"] = { link = "AshAccent" },
  },
})
```

Groups to link to: `AshFg`, `AshBright`, `AshSoft`, `AshMuted`, `AshBorder`, `AshOverlay`, `AshAccent`, `AshAmber`,
`AshClay`, `AshRed` and `AshGreen`.

`require("ash").get_palette()` returns the palette of the current variant.

## Supported

- Treesitter, LSP semantic tokens and legacy syntax
- **Statusline:** lualine (`theme = "ash"`), mini.statusline
- **Completion:** blink.cmp, nvim-cmp, coc.nvim
- **Files and search:** telescope, snacks (picker), nvim-tree, neo-tree, NERDTree, netrw, carbon, dirvish
- **Git:** gitsigns, neogit, diffview
- **LSP and debugging:** nvim-dap, nvim-dap-ui, lspsaga, trouble, nvim-navic, mason
- **UI:** noice, nvim-notify, which-key, indent-blankline, nvim-treesitter-context, rainbow-delimiters, blink.pairs,
  blink.indent, vim-illuminate, dashboard-nvim, vim-startify
- mini.nvim

## Development

`make test` runs the tests and downloads plenary.nvim into `vendor/`. Set `PLENARY_DIR` to use another copy.

## Credits

Based on [gruvbox.nvim](https://github.com/ellisonleao/gruvbox.nvim). [MIT](LICENSE) license.
