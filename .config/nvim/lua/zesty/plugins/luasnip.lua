-- examples: https://github.com/honza/vim-snippets/tree/master/snippets
-- snippet format: https://github.com/garbas/vim-snipmate/blob/master/doc/SnipMate.txt#L228

return {
  "L3MON4D3/LuaSnip",
  event = "InsertEnter",
  version = "*",
  build = "make install_jsregexp",
  config = function()
    local luasnip = require("luasnip")

    -- https://github.com/L3MON4D3/LuaSnip/blob/master/DOC.md#config-options
    luasnip.setup({
      update_events = "TextChanged,TextChangedI",
    })

    local snippets_dir = vim.fn.stdpath("config") .. "/snippets"

    require("luasnip.loaders.from_snipmate").lazy_load({
      paths = snippets_dir,
    })

    vim.keymap.set(
      "n",
      "<Leader>es",
      function()
        require("luasnip.loaders").edit_snippet_files({
          extend = function(ft, paths)
            if #paths == 0 then
              return {
                {
                  "$CONFIG/" .. ft .. ".snippets",
                  string.format("%s/%s.snippets", snippets_dir, ft),
                }
              }
            end

            return {}
          end
        })
      end,
      { desc = "Edit snippet" }
    )
  end,
}
