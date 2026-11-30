-- possibly better way:
-- https://github.com/folke/lazy.nvim/discussions/1167#discussioncomment-8729474

return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    config = function()
      require("catppuccin").setup({
        flavour = "mocha",
        term_colors = true,
        transparent_background = not vim.g.neovide,
        show_end_of_buffer = false,
        no_italic = true,
        no_bold = false,
        no_underline = false,
        styles = {},
        color_overrides = {
          mocha = require("zesty.colors"),
        },
        highlight_overrides = {
          mocha = function(mocha)
            return {
              ["Comment"]                 = { bg = mocha.none, fg = mocha.overlay0 },
              ["@comment.note"]           = { bg = mocha.none, fg = mocha.teal },
              ["@comment.todo"]           = { bg = mocha.none, fg = mocha.lavender },
              ["@comment.warning"]        = { bg = mocha.none, fg = mocha.peach },
              ["@comment.danger"]         = { bg = mocha.none, fg = mocha.red },
              ["MiniHipatternsImportant"] = { bg = mocha.none, fg = mocha.yellow },
              ["BufferCurrentMod"]        = {}, -- barbar
              ["FloatermBorder"]          = { fg = mocha.surface2 }, -- floaterm
              ["Folded"]                  = { bg = mocha.mantle },
              ["TelescopeMatching"]       = { fg = mocha.blue                 },
              ["TelescopeSelection"]      = { bg = mocha.surface0, fg = mocha.text },
              ["TreesitterContext"]       = { bg = mocha.mantle }, -- treesitter-context
              ["UfoFoldedEllipsis"]       = { bg = mocha.none, fg = mocha.surface2 }, -- ufo
            }
          end,
        },
        -- https://github.com/catppuccin/nvim/tree/main/lua/catppuccin/groups/integrations
        integrations = {
          barbar = true,
          cmp = true,
          dap = true,
          dap_ui = true,
          grug_far = true,
          mason = true,
          native_lsp = {
            enabled = true,
            underlines = {
              errors = { "undercurl" },
              warnings = { "undercurl" },
              hints = { "undercurl" },
              information = { "undercurl" },
            },
          },
          neotree = true,
          telescope = {
            enabled = true,
          },
          treesitter = true,
          ufo = true,
          which_key = true,
        },
      })

      vim.cmd.colorscheme("catppuccin")
    end,
  },
  {
    "ellisonleao/gruvbox.nvim",
    name = "gruvbox",
    event = "User LazyColorscheme",
    config = function()
      require("gruvbox").setup()
    end
  },
}
