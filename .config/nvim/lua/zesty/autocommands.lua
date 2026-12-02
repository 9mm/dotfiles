-- remember last location in file
vim.api.nvim_create_autocmd("BufReadPost", {
  callback = function(args)
    local mark = vim.fn.line([['"]])
    local valid_line = mark >= 1 and mark <= vim.fn.line("$")
    local not_commit = vim.bo[args.buf].filetype ~= "gitcommit"

    if valid_line and not_commit then
      vim.cmd([[normal! g`"]])
    end
  end,
})

-- normalize line endings and strip BOM
vim.api.nvim_create_autocmd("BufWritePre", {
  callback = function()
    if vim.bo.modifiable and not vim.bo.binary then
      local view = vim.fn.winsaveview()
      vim.cmd([[keeppatterns %s/\r//ge]])
      vim.fn.winrestview(view)
      vim.bo.fileformat = "unix"
      vim.bo.bomb = false
    end
  end,
})
