return {
  "kevinhwang91/nvim-ufo",
  dependencies = {
    "kevinhwang91/promise-async",
  },
  init = function()
    vim.o.foldenable = true
    vim.o.foldcolumn = "0"
    vim.o.fillchars = "eob: ,fold: ,foldopen:▾,foldsep:│,foldclose:▸"
    vim.o.foldlevel = 99
    vim.o.foldlevelstart = 99
  end,
  opts = {
    provider_selector = function(_, _, _)
      return { "treesitter", "indent" }
    end,
  },
}
