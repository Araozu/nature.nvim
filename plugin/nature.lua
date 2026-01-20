-- Nature plugin auto-commands and settings
-- This file is automatically loaded by Neovim

-- Create an augroup for Nature-specific settings
local augroup = vim.api.nvim_create_augroup("Nature", { clear = true })

-- Auto-command for Nature files
vim.api.nvim_create_autocmd("FileType", {
  group = augroup,
  pattern = "nature",
  callback = function()
    -- Set basic editor options for Nature files
    vim.opt_local.commentstring = "// %s"
    vim.opt_local.tabstop = 4
    vim.opt_local.shiftwidth = 4
    vim.opt_local.expandtab = true
  end,
})
