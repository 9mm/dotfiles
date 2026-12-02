return {
  {
    "MagicDuck/grug-far.nvim",
    config = function()
      require('grug-far').setup({
        maxLineLength = -1,
      });
    end,
    keys = {
      {
        "<Leader>fr",
        function() require('grug-far').open({ prefills = { search = vim.fn.expand("<cword>") }}) end,
        desc = "Grug far",
      },
    },
  },
  {
    "kevinhwang91/nvim-hlslens",
    config = function()
      require('hlslens').setup({
        calm_down = true,
        nearest_only = true,
      })
    end,
    keys = {
      {
        "n",
        [[<Cmd>execute('normal! ' . v:count1 . 'nzz')<CR><Cmd>lua require('hlslens').start()<CR>]],
        mode = { "n" },
        desc = "Next search",
      },
      {
        "N",
        [[<Cmd>execute('normal! ' . v:count1 . 'Nzz')<CR><Cmd>lua require('hlslens').start()<CR>]],
        mode = { "n" },
        desc = "Previous search",
      },
      {
        "*",
        [[*<Cmd>lua require('hlslens').start()<CR>]],
        mode = { "n" },
        desc = "Search word under cursor",
      },
      {
        "#",
        [[#<Cmd>lua require('hlslens').start()<CR>]],
        mode = { "n" },
        desc = "Search word under cursor backwards",
      },
      {
        "g*",
        [[g*<Cmd>lua require('hlslens').start()<CR>]],
        mode = { "n" },
        desc = "Search whole word under cursor",
      },
      {
        "g#",
        [[g#<Cmd>lua require('hlslens').start()<CR>]],
        mode = { "n" },
        desc = "Search whole word under cursor backwards",
      },
    }
  },
}
