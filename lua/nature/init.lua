-- Nature language support for Neovim
-- This module provides Language Server Protocol integration for Nature

local M = {}

-- Default configuration
M.config = {
  -- LSP binary path (can be overridden)
  cmd = { vim.fn.expand("~/bin/nature/bin/nls") },
  
  -- Filetypes to attach to
  filetypes = { "nature" },
  
  -- Root directory patterns
  root_dir_patterns = { ".git", ".nature", "nature.toml", "nature.yaml" },
  
  -- LSP server settings
  settings = {
    nature = {}
  },
  
  -- Capabilities
  capabilities = nil,
  
  -- On attach callback
  on_attach = nil,
  
  -- Additional init options
  init_options = {},
}

-- Setup function
function M.setup(opts)
  opts = opts or {}
  M.config = vim.tbl_deep_extend("force", M.config, opts)
  
  -- Register the LSP server configuration
  local lspconfig = require("lspconfig")
  local configs = require("lspconfig.configs")
  
  -- Define the nature LSP config if it doesn't exist
  if not configs.nature_ls then
    configs.nature_ls = {
      default_config = {
        cmd = M.config.cmd,
        filetypes = M.config.filetypes,
        root_dir = function(fname)
          local util = require("lspconfig.util")
          return util.root_pattern(unpack(M.config.root_dir_patterns))(fname)
            or util.find_git_ancestor(fname)
            or util.path.dirname(fname)
        end,
        settings = M.config.settings,
        init_options = M.config.init_options,
        single_file_support = true,
      },
    }
  end
  
  -- Setup the LSP
  lspconfig.nature_ls.setup({
    capabilities = M.config.capabilities,
    on_attach = M.config.on_attach,
    settings = M.config.settings,
    cmd = M.config.cmd,
  })
end

return M
