# CppNight.nvim

![License](https://img.shields.io/badge/license-MIT-blue.svg)
![Neovim](https://img.shields.io/badge/neovim-0.11.3+-green.svg)

A dark colorscheme for Neovim specifically optimized for C++ development. CppNight provides distinctive colors for C++ syntax elements, comprehensive plugin integrations, and is designed for comfortable long coding sessions.

## ✨ Features

- **C++ Optimized**: Distinctive colors for C++ specific syntax elements
- **Modern C++ Support**: Full support for C++11/14/17/20/23 features including concepts, coroutines, modules
- **Treesitter Integration**: Enhanced syntax highlighting with nvim-treesitter
- **LSP Semantic Highlighting**: Full LSP semantic token support
- **Plugin Integrations**: Built-in support for popular Neovim plugins
- **LazyVim Compatible**: Perfect integration with LazyVim setup
- **Customizable**: Configurable options and color overrides

## 🎨 Design Philosophy

CppNight uses a carefully crafted color palette designed specifically for C++ development:

- **Keywords** (`if`, `else`, `for`, `return`) - Pink (`#ff6b9d`)
- **Types** (`int`, `float`, `class`, `struct`) - Blue (`#58a6ff`)  
- **Functions** (function names, method calls) - Green (`#7ce38b`)
- **Constants** (numeric + symbolic) - Orange (`#ffa657`)
- **Preprocessor** (`#include`, `#define`) - Purple (`#d2a8ff`)
- **Macros** - Red (`#ff7b72`)
- **Namespaces** - Light Blue (`#79c0ff`)
- **Templates** - Purple (`#d2a8ff`)
- **Modern C++** (concepts, coroutines, modules) - Specialized colors

## 📦 Installation

### With lazy.nvim (Recommended)

Add this to your LazyVim plugin configuration:

```lua
{
  "yourusername/cppnight.nvim",
  name = "cppnight",
  lazy = false,
  priority = 1000,
  config = function()
    require("cppnight").setup({
      -- Optional configuration
      style = "default", -- "default" | "darker" | "lighter"
      transparent = false,
      terminal_colors = true,
      integrations = {
        bufferline = true,
        lualine = true,
        gitsigns = true,
        trouble = true,
        which_key = true,
        flash = true,
        blink_cmp = true,
        todo_comments = true,
        mason = true,
      },
    })
    vim.cmd("colorscheme cppnight")
  end,
}
```

### With other plugin managers

#### vim-plug
```vim
Plug 'yourusername/cppnight.nvim'
```

#### packer.nvim
```lua
use {
  'yourusername/cppnight.nvim',
  config = function()
    require('cppnight').setup()
    vim.cmd('colorscheme cppnight')
  end
}
```

## ⚙️ Configuration

CppNight comes with sensible defaults, but you can customize it:

```lua
require("cppnight").setup({
  -- Style variant
  style = "default", -- "default", "darker", "lighter"
  
  -- Transparency
  transparent = false,
  
  -- Terminal colors
  terminal_colors = true,
  
  -- Plugin integrations
  integrations = {
    bufferline = true,
    lualine = true,
    gitsigns = true,
    trouble = true,
    which_key = true,
    flash = true,
    blink_cmp = true,
    todo_comments = true,
    mason = true,
  },
  
  -- Custom color overrides
  color_overrides = {
    -- Override any color in the palette
    -- bg = "#000000",
    -- fg = "#ffffff",
  },
  
  -- Custom highlight overrides
  highlight_overrides = {
    -- Override any highlight group
    -- Comment = { fg = "#888888", italic = true },
  },
})
```

## 🎯 Supported Plugins

CppNight includes built-in support for these plugins:

### UI Plugins
- **bufferline.nvim** - Buffer line styling
- **lualine.nvim** - Status line theme
- **noice.nvim** - UI enhancements
- **trouble.nvim** - Diagnostics list
- **which-key.nvim** - Key binding help

### Editing & Motions
- **flash.nvim** - Enhanced motion
- **mini.ai** - Text objects
- **mini.pairs** - Auto pairs
- **ts-comments.nvim** - Comment handling

### Language Features
- **nvim-treesitter** - Syntax highlighting
- **nvim-lspconfig** - LSP configuration
- **mason.nvim** - LSP installer
- **blink.cmp** - Completion engine

### Development Tools
- **gitsigns.nvim** - Git integration
- **todo-comments.nvim** - TODO highlighting
- **conform.nvim** - Code formatting
- **nvim-lint** - Linting

## 🚀 Usage

### Basic Usage

```lua
-- Set colorscheme
vim.cmd("colorscheme cppnight")

-- Or with setup
require("cppnight").setup()
vim.cmd("colorscheme cppnight")
```

### Lualine Integration

CppNight provides a custom lualine theme:

```lua
require('lualine').setup {
  options = {
    theme = require('cppnight').lualine()
  }
}
```

### Access Color Palette

```lua
local colors = require('cppnight').palette()
print(colors.keyword) -- #ff6b9d
```

## 🎨 Color Palette

| Element | Color | Hex Code |
|---------|-------|----------|
| Background | Deep Dark | `#0d1117` |
| Foreground | Light Gray | `#e6edf3` |
| Keywords | Pink | `#ff6b9d` |
| Types | Blue | `#58a6ff` |
| Functions | Green | `#7ce38b` |
| Constants | Orange | `#ffa657` |
| Preprocessor | Purple | `#d2a8ff` |
| Macros | Red | `#ff7b72` |
| Strings | Light Blue | `#a5d6ff` |
| Comments | Gray | `#8b949e` |
| Namespaces | Cyan | `#79c0ff` |
| Templates | Purple | `#d2a8ff` |

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📄 License

MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Inspiration

This colorscheme draws inspiration from modern dark themes while being specifically optimized for C++ development. The color choices are based on research into syntax highlighting effectiveness for programming languages.