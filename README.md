# nature.nvim

> THIS IS AI VIBE CODING SLOP (claude sonnet 4.5 high thinking, specifically)

Neovim LSP integration for the [Nature programming language](https://github.com/Araozu/nature).

## ✨ Features

- 🚀 Full LSP integration via `nls` (Nature Language Server)
- 📝 Automatic filetype detection for `.n` files
- 📁 Smart root directory detection for project-aware editing
- ⚙️ Fully configurable LSP settings
- 🔧 Mason integration ready
- ⚡ Lazy loading support

## 📋 Prerequisites

- Neovim 0.11+
- [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig)
- Nature LSP binary (`nls`) - Install from [Araozu/nature](https://github.com/Araozu/nature)

## 📦 Installation

### Using [lazy.nvim](https://github.com/folke/lazy.nvim)

```lua
{
  "Araozu/nature.nvim",
  dependencies = {
    "neovim/nvim-lspconfig",
  },
  ft = { "nature" },
  config = function()
    require("nature").setup({
      -- Optional: Override default configuration
      -- cmd = { "/custom/path/to/nls" },
      -- on_attach = function(client, bufnr)
      --   -- Your custom on_attach function
      -- end,
      -- capabilities = require('cmp_nvim_lsp').default_capabilities(),
    })
  end,
}
```

### With [nvim-cmp](https://github.com/hrsh7th/nvim-cmp) completion

```lua
{
  "Araozu/nature.nvim",
  dependencies = {
    "neovim/nvim-lspconfig",
    "hrsh7th/nvim-cmp",
    "hrsh7th/cmp-nvim-lsp",
  },
  ft = { "nature" },
  config = function()
    local capabilities = require("cmp_nvim_lsp").default_capabilities()
    
    require("nature").setup({
      capabilities = capabilities,
      on_attach = function(client, bufnr)
        -- Enable completion triggered by <c-x><c-o>
        vim.bo[bufnr].omnifunc = "v:lua.vim.lsp.omnifunc"
        
        -- Buffer local mappings
        local opts = { buffer = bufnr, noremap = true, silent = true }
        vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
        vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
        vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
        vim.keymap.set("n", "<C-k>", vim.lsp.buf.signature_help, opts)
        vim.keymap.set("n", "<space>wa", vim.lsp.buf.add_workspace_folder, opts)
        vim.keymap.set("n", "<space>wr", vim.lsp.buf.remove_workspace_folder, opts)
        vim.keymap.set("n", "<space>wl", function()
          print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
        end, opts)
        vim.keymap.set("n", "<space>D", vim.lsp.buf.type_definition, opts)
        vim.keymap.set("n", "<space>rn", vim.lsp.buf.rename, opts)
        vim.keymap.set("n", "<space>ca", vim.lsp.buf.code_action, opts)
        vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
        vim.keymap.set("n", "<space>f", function()
          vim.lsp.buf.format({ async = true })
        end, opts)
      end,
    })
  end,
}
```

### Using [packer.nvim](https://github.com/wbthomason/packer.nvim)

```luause [Mason](https://github.com/williamboman/mason.nvim) for LSP management:

```lua
{
  "williamboman/mason.nvim",
  config = function()
    require("mason").setup()
  end,
},
{
  "williamboman/mason-lspconfig.nvim",
  dependencies = { "mason.nvim" },
  config = function()
    require("mason-lspconfig").setup({
      ensure_installed = {},
    })
  end,
},
{
  "Araozu/nature.nvim",
  dependencies = {
    "neovim/nvim-lspconfig",
    "williamboman/mason-lspconfig.nvim",
  },
  ft = { "nature" },
  config = function()
    require("nature").setup()
  end,
}
```

> **Note**: Mason doesn't currently manage the Nature LSP binary. You'll need to install `nls` separately from the [Nature repository](https://github.com/Araozu/nature).williamboman/mason-lspconfig.nvim",
  dependencies = { "mason.nvim" },
  config = function()
    require("mason-lspconfig").setup({
      -- Mason won't manage nature_ls, but we configure it here
      ensure_installed = {},
    })
  end,
},
```

2. Then add the Nature plugin with the integration:

```lua
{
  dir = "~/programmation/neovim/nature",
  dependencies = {
    "neovim/nvim-lspconfig",
    "williamboman/mason-lspconfig.nvim",
  },
  ft = { "nature" },
  config = function()
    require("nature").setup()
  end,
}
```

## Configuration

### Default Configuration

```lua
{
  -- LSP binary path
  cmd = { vim.fn.expand("~/bin/nature/bin/nls") },
  
  -- Filetypes to attach to
  filetypes = { "nature" },
  
  -- Root directory patterns (in order of priority)
  root_dir_patterns = { ".git", ".nature", "nature.toml", "nature.yaml" },
  
  -- LSP server settings
  settings = {
    nature = {}
  },
  
  -- Capabilities (auto-populated from nvim-cmp if available)
  capabilities = nil,
  
  -- On attach callback
  on_attach = nil,
  
  -- Additional init options
  init_options = {},
}
```

### Custom Configuration Example

```lua
require("nature").setup({
  cmd = { "/opt/nature/bin/nls", "--stdio" }, -- Custom binary path and args
  
  root_dir_patterns = { "nature.toml", ".git" }, -- Custom root patterns
  
  settings = {
    nature = {
      -- Add any Nature LSP-specific settings here
      -- trace = { server = "verbose" },
    }
  },
  
  on_attach = function(client, bufnr)
    print("Nature LSP attached to buffer " .. bufnr)
    
    -- Disable formatting if you use a different formatter
    client.server_capabilities.documentFormattingProvider = false
    
    -- Your keybindings here
  end,
  
  init_options = {
    -- Any initialization options the LSP might need
  },
})
```

## Usage

Once installed and configured, the LSP will automatically attach to any `.n` files you open.

### Testing the Installation

1. Create a test Nature file:
   ```bash
   echo "// Test Nature file" > test.n
   ```

2. Open it in Neovim:
   ```bash
   nvim test.n
   ```

3. Check LSP status:
   ```vim
   :LspInfo
   ```

You should see `nature_ls` listed as an active client.

### LSP Commands

Standard Neovim LSP commands work with Nature files:

- `:LspInfo` - Show LSP client information
- `:LspStart nature_ls` - Manually start the LSP
- `:LspStop nature_ls` - Stop the LSP
- `:LspRestart nature_ls` - Restart the LSP

## Troubleshooting

### LSP not starting

1. Verify the binary exists and is executable:
   ```bash
   ls -la ~/bin/nature/bin/nls
   ```

2. Check Neovim logs:
   ```vim
   :lua vim.cmd('e ' .. vim.lsp.get_log_path())
   ```

3. Enable verbose logging:
   ```lua
   require("nature").setup({
     settings = {
       nature = {
         trace = { server = "verbose" }
       }
     }
   })
   ```

### Filetype not detected

Check if the filetype is being set correctly:
```vim
:set filetype?
```

If it shows something other than `nature`, manually set it:
```vim
:set filetype=nature
```

## File Structure

```
nature/
├── README.md                  # This file
├── lua/
│   └── nature/
│       └── init.lua          # Main plugin logic
├── ftdetect/
│   └── nature.lua            # Filetype detection
└── plugin/
    └── nature.lua            # Auto-commands and settings
```

## License

This plugin is provided as-is for use with the Nature programming language.
🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📄 License

MIT License - see [LICENSE](LICENSE) for details.

## 🔗 Links

- [Nature Language](https://github.com/Araozu/nature) - The Nature programming language
- [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) - Collection of configurations for Neovim LSP