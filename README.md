# nature.nvim

> THIS IS AI VIBE CODING SLOP (claude sonnet 4.5 high thinking, specifically)(5 min of human review tops)
> Claude has assured me that this repo is Lazy/Mason ready

Neovim LSP integration for the [Nature programming language](https://nature-lang.org/).

It just loads the `nls` binary from your path, and does whatever `nls` does. If you are reading this, you
are most likely a power user & know your way around linux/neovim/lazy/blinkcmp/lsp.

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
- Nature LSP binary (`nls`) in your PATH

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
