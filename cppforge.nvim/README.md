# 🔥 cppforge.nvim

A modern, dark Neovim colorscheme specifically crafted for C++ development. Designed for comfort during long coding sessions with distinctive highlight groups for C++ syntax elements and modern language features.

## ✨ Features

- **C++ Optimized**: Distinctive colors for C++ specific syntax elements
- **Modern C++ Support**: Highlights for C++11/14/17/20/23 features including concepts, coroutines, templates, and more
- **Tree-sitter Compatible**: Full support for Tree-sitter C++ queries
- **LSP Ready**: Comprehensive LSP diagnostic and semantic token support
- **Plugin Integrations**: Built-in support for popular Neovim plugins
- **Comfortable**: Dark theme optimized for long coding sessions
- **Modular**: Clean, organized codebase following modern plugin practices

## 🚀 Installation

### Using [lazy.nvim](https://github.com/folke/lazy.nvim) (Recommended)

```lua
{
  "yourusername/cppforge.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    require("cppforge").setup()
    vim.cmd("colorscheme cppforge")
  end,
}
```

### Using [packer.nvim](https://github.com/wbthomason/packer.nvim)

```lua
use {
  "yourusername/cppforge.nvim",
  config = function()
    require("cppforge").setup()
    vim.cmd("colorscheme cppforge")
  end
}
```

### Using [vim-plug](https://github.com/junegunn/vim-plug)

```vim
Plug 'yourusername/cppforge.nvim'

" In your init.vim
lua << EOF
require("cppforge").setup()
vim.cmd("colorscheme cppforge")
EOF
```

## ⚙️ Configuration

CppForge comes with sensible defaults but can be customized to your preferences:

```lua
require("cppforge").setup({
  -- Enable/disable specific plugin integrations
  integrations = {
    bufferline = true,
    lualine = true,
    noice = true,
    trouble = true,
    gitsigns = true,
    telescope = true,
    which_key = true,
    blink_cmp = true,
    todo_comments = true,
  },
  
  -- Override specific colors
  color_overrides = {
    -- bg = "#000000",  -- Example: make background pure black
    -- keyword = "#ff0000",  -- Example: make keywords red
  },
  
  -- Override specific highlight groups
  highlight_overrides = {
    -- Comment = { fg = "#888888", italic = true },
  },
  
  -- Enable terminal color support
  terminal_colors = true,
  
  -- Style options
  styles = {
    comments = { italic = true },
    keywords = { bold = true },
    functions = {},
    variables = {},
    strings = {},
  },
})
```

## 🎨 C++ Syntax Highlighting

CppForge provides distinctive colors for C++ specific elements:

| Element | Description | Color |
|---------|-------------|-------|
| **Keywords** | Control flow (if, else, for, return) | Warm Red |
| **Types** | Built-in and user types (int, class, struct) | Bright Blue |
| **Functions** | Function names and calls | Purple |
| **Constants** | Numeric and symbolic constants | Cyan |
| **Preprocessor** | Directives (#include, #define) | Orange |
| **Macros** | Macro definitions | Bright Red |
| **Identifiers** | Variables and identifiers | Green |
| **Namespaces** | Namespace and scope identifiers | Blue |
| **Templates** | Template keywords and parameters | Amber |

### Modern C++ Features

- **C++11+**: `auto`, `nullptr`, `constexpr`, lambda expressions
- **C++17**: `constexpr if`, structured bindings
- **C++20**: Concepts, coroutines (`co_await`, `co_yield`, `co_return`), modules
- **C++23**: Latest language features and improvements

## 🔌 Plugin Support

CppForge includes built-in support for popular Neovim plugins:

### UI Plugins
- [bufferline.nvim](https://github.com/akinsho/bufferline.nvim)
- [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim)
- [noice.nvim](https://github.com/folke/noice.nvim)
- [trouble.nvim](https://github.com/folke/trouble.nvim)

### Development Tools
- [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim)
- [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim)
- [which-key.nvim](https://github.com/folke/which-key.nvim)
- [todo-comments.nvim](https://github.com/folke/todo-comments.nvim)

### LSP & Completion
- [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig)
- [blink.cmp](https://github.com/saghen/blink.cmp)
- [mason.nvim](https://github.com/williamboman/mason.nvim)

And many more!

## 🎯 LazyVim Integration

For LazyVim users, CppForge integrates seamlessly:

```lua
-- In your LazyVim config
return {
  {
    "yourusername/cppforge.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("cppforge").setup({
        integrations = {
          -- LazyVim specific integrations
          bufferline = true,
          lualine = true,
          noice = true,
          trouble = true,
        }
      })
    end,
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "cppforge",
    },
  },
}
```

## 🛠️ Development

CppForge is designed with modern Neovim plugin development practices:

- **Modular Structure**: Clean separation of concerns
- **Lua API**: Full Lua implementation using Neovim 0.11.3+ APIs
- **Tree-sitter First**: Optimized for Tree-sitter syntax highlighting
- **LSP Integration**: Comprehensive LSP diagnostic and semantic token support

### Project Structure

```
cppforge.nvim/
├── lua/
│   └── cppforge/
│       ├── init.lua           # Main module
│       ├── palette.lua        # Color definitions
│       ├── highlights.lua     # Core highlight groups
│       ├── treesitter.lua     # Tree-sitter highlights
│       ├── lsp.lua           # LSP highlights
│       └── integrations/     # Plugin integrations
├── colors/
│   └── cppforge.lua          # Colorscheme entry point
└── README.md
```

## 🤝 Contributing

Contributions are welcome! Please feel free to submit issues, feature requests, or pull requests.

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

Inspired by the excellent work of:
- [Catppuccin](https://github.com/catppuccin/nvim)
- [Tokyonight](https://github.com/folke/tokyonight.nvim)
- [nvim-colorscheme-template](https://github.com/datsfilipe/nvim-colorscheme-template)

---

**Happy Coding! 🚀**