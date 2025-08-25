# cppnight.nvim

A modern, dark Neovim colorscheme specifically designed for C++ development and optimized for long coding sessions.

## ✨ Features

- **C++ Optimized**: Distinctive colors for C++ syntax elements including modern C++11/14/17/20/23 features
- **Eye-friendly**: Carefully chosen dark palette designed for comfort during extended coding sessions
- **Treesitter Support**: Full support for nvim-treesitter with accurate C++ syntax highlighting
- **LSP Integration**: Enhanced highlighting for LSP diagnostics and semantic tokens
- **Plugin Support**: Comprehensive integration with popular Neovim plugins
- **LazyVim Compatible**: Designed to work seamlessly with LazyVim setups

## 🎨 Color Palette

The color scheme features a carefully crafted palette:

- **Background**: Deep dark (`#0d1117`) for reduced eye strain
- **Keywords**: Warm red (`#ff7b72`) for control flow
- **Types**: Bright blue (`#79c0ff`) for type definitions
- **Functions**: Purple (`#d2a8ff`) for function names
- **Constants**: Light blue (`#a5d6ff`) for constants
- **Preprocessor**: Orange (`#ffa657`) for preprocessor directives
- **Namespaces**: Green (`#7ee787`) for namespaces
- **Templates**: Pink (`#ffa198`) for template syntax

## 📦 Installation

### Using [lazy.nvim](https://github.com/folke/lazy.nvim)

```lua
{
  "your-username/cppnight.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    vim.cmd("colorscheme cppnight")
  end,
}
```

### Using [packer.nvim](https://github.com/wbthomason/packer.nvim)

```lua
use {
  "your-username/cppnight.nvim",
  config = function()
    vim.cmd("colorscheme cppnight")
  end,
}
```

### Manual Installation

1. Clone the repository to your Neovim configuration directory:
```bash
git clone https://github.com/your-username/cppnight.nvim.git ~/.config/nvim/pack/plugins/start/cppnight.nvim
```

2. Add to your `init.lua`:
```lua
vim.cmd("colorscheme cppnight")
```

## ⚙️ Configuration

You can customize the colorscheme using the setup function:

```lua
require('cppnight').setup({
  -- Enable/disable features
  transparent_background = false,
  terminal_colors = true,
  undercurl = true,
  underline = true,
  bold = true,
  italic = true,
  
  -- Plugin integrations
  integrations = {
    bufferline = true,
    lualine = true,
    gitsigns = true,
    trouble = true,
    blink_cmp = true,
    todo_comments = true,
    which_key = true,
    flash = true,
    -- ... more integrations
  },
  
  -- Override specific colors
  palette_overrides = {},
  
  -- Override specific highlight groups
  overrides = {},
})
```

## 🔧 Supported Plugins

cppnight.nvim provides dedicated highlighting for:

### UI Plugins
- [bufferline.nvim](https://github.com/akinsho/bufferline.nvim)
- [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim)
- [noice.nvim](https://github.com/folke/noice.nvim)
- [trouble.nvim](https://github.com/folke/trouble.nvim)
- [nui.nvim](https://github.com/MunifTanjim/nui.nvim)
- [snacks.nvim](https://github.com/folke/snacks.nvim)

### Editing / Motions
- [flash.nvim](https://github.com/folke/flash.nvim)
- [mini.ai](https://github.com/echasnovski/mini.ai)
- [mini.pairs](https://github.com/echasnovski/mini.pairs)
- [ts-comments.nvim](https://github.com/folke/ts-comments.nvim)
- [which-key.nvim](https://github.com/folke/which-key.nvim)

### Treesitter + LSP
- [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter)
- [nvim-treesitter-textobjects](https://github.com/nvim-treesitter/nvim-treesitter-textobjects)
- [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig)
- [mason.nvim](https://github.com/williamboman/mason.nvim)
- [mason-lspconfig.nvim](https://github.com/williamboman/mason-lspconfig.nvim)

### Completion + Snippets
- [blink.cmp](https://github.com/saghen/blink.cmp)
- [friendly-snippets](https://github.com/rafamadriz/friendly-snippets)

### Formatting + Linting
- [conform.nvim](https://github.com/stevearc/conform.nvim)
- [nvim-lint](https://github.com/mfussenegger/nvim-lint)

### Git
- [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim)

### Utils
- [todo-comments.nvim](https://github.com/folke/todo-comments.nvim)
- [persistence.nvim](https://github.com/folke/persistence.nvim)
- [plenary.nvim](https://github.com/nvim-lua/plenary.nvim)
- [grug-far.nvim](https://github.com/MagicDuck/grug-far.nvim)
- [lazydev.nvim](https://github.com/folke/lazydev.nvim)
- [nvim-ts-autotag](https://github.com/windwp/nvim-ts-autotag)

## 🎯 C++ Specific Features

The colorscheme provides distinctive highlighting for:

### Core C++ Elements
- **Keywords**: Control flow (`if`, `else`, `for`, `while`, `return`)
- **Types**: Built-in and user-defined types (`int`, `class`, `struct`)
- **Functions**: Function names and method calls
- **Constants**: Numeric and symbolic constants
- **Preprocessor**: Directives (`#include`, `#define`, `#pragma`)
- **Macros**: Macro definitions and usage
- **Namespaces**: Namespace declarations and scope resolution
- **Templates**: Template syntax and parameters

### Modern C++ Features
- **Auto keyword**: C++11 auto type deduction
- **Lambda expressions**: C++11 lambda syntax
- **Concepts**: C++20 concepts
- **Coroutines**: C++20 coroutine keywords (`co_await`, `co_yield`, `co_return`)
- **Modules**: C++20 module syntax
- **Attributes**: C++11 attributes (`[[deprecated]]`, `[[nodiscard]]`)
- **Smart pointers**: STL smart pointer types
- **Range-based for**: C++11 range-based for loops

## 🚀 LazyVim Integration

For LazyVim users, add this to your colorscheme configuration:

```lua
-- lua/plugins/colorscheme.lua
return {
  {
    "your-username/cppnight.nvim",
    lazy = false,
    priority = 1000,
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "cppnight",
    },
  },
}
```

## 🛠️ Development

To contribute or modify the colorscheme:

1. Clone the repository
2. Make your changes
3. Test with: `:lua require('cppnight').dev_reload()`
4. Submit a pull request

## 📸 Screenshots

*Add screenshots of the colorscheme in action with C++ code*

## 🙏 Credits

Inspired by:
- [catppuccin/nvim](https://github.com/catppuccin/nvim)
- [folke/tokyonight.nvim](https://github.com/folke/tokyonight.nvim)
- [datsfilipe/nvim-colorscheme-template](https://github.com/datsfilipe/nvim-colorscheme-template)

## 📄 License

MIT License - see [LICENSE](LICENSE) file for details.