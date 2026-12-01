return {
  "sontungexpt/url-open",
  event = "VeryLazy",
  config = function()
    require("url-open").setup({
      native_mapping = false,
      highlight = {
        link = { enabled = false },
        active = { enabled = true },
      },
      excluded = {
        filetypes = { "NvimTree", "neo-tree", "oil", "minifiles", "TelescopePrompt", "notify" },
      },
    })
  end,
  keys = {
    {
      "gz",
      function() require("url-open").open_url_under_cursor() end,
      desc = "Open URL",
    },
  },
}
