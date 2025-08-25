# CppNight.nvim Plugin Structure

## 📁 Directory Layout

```
cppnight.nvim/
├── colors/
│   └── cppnight.lua              # Colorscheme entry point
├── lua/
│   └── cppnight/
│       ├── init.lua              # Main plugin module
│       ├── palette.lua           # Color palette definition
│       ├── highlights.lua        # Core highlight groups
│       ├── treesitter.lua        # Treesitter highlights
│       ├── lsp.lua              # LSP semantic highlights
│       └── integrations/         # Plugin integrations
│           ├── bufferline.lua    # bufferline.nvim
│           ├── lualine.lua       # lualine.nvim
│           ├── noice.lua         # noice.nvim
│           ├── gitsigns.lua      # gitsigns.nvim
│           ├── trouble.lua       # trouble.nvim
│           ├── which_key.lua     # which-key.nvim
│           ├── flash.lua         # flash.nvim
│           ├── blink_cmp.lua     # blink.cmp
│           ├── todo_comments.lua # todo-comments.nvim
│           ├── mason.lua         # mason.nvim
│           └── nvim_treesitter.lua # nvim-treesitter
├── README.md                     # Documentation
├── LICENSE                       # MIT License
├── lazy-plugin-spec.lua         # LazyVim configuration
├── example.cpp                  # C++ syntax demo
├── .gitignore                   # Git ignore rules
└── PLUGIN_STRUCTURE.md          # This file
```

## 🎨 Color Palette (Original Design)

| Element | Purpose | Color | Hex Code |
|---------|---------|-------|----------|
| **Background** | Main editor background | Deep Dark | `#0d1117` |
| **Foreground** | Main text color | Light Gray | `#e6edf3` |
| **Keywords** | `if`, `else`, `for`, `return` | Pink | `#ff6b9d` |
| **Types** | `int`, `class`, `struct` | Blue | `#58a6ff` |
| **Functions** | Function/method names | Green | `#7ce38b` |
| **Constants** | Numeric/symbolic constants | Orange | `#ffa657` |
| **Preprocessor** | `#include`, `#pragma` | Purple | `#d2a8ff` |
| **Macros** | `#define`, macros | Red | `#ff7b72` |
| **Identifiers** | Variables | Light Gray | `#f0f6fc` |
| **Namespaces** | Namespace identifiers | Light Blue | `#79c0ff` |
| **Templates** | Template parameters | Purple | `#d2a8ff` |
| **Strings** | String literals | Light Blue | `#a5d6ff` |
| **Comments** | Code comments | Gray | `#8b949e` |
| **Operators** | `+`, `-`, `*`, etc. | Pink | `#ff6b9d` |

## 🔧 Core Features

### C++ Syntax Support
- ✅ Basic C++ keywords and operators
- ✅ Modern C++ features (C++11/14/17/20/23)
- ✅ Templates and concepts
- ✅ Coroutines and modules
- ✅ Preprocessor directives
- ✅ STL types and functions

### Treesitter Integration
- ✅ Enhanced syntax highlighting
- ✅ Semantic token support
- ✅ C++ specific capture groups
- ✅ Modern language features

### LSP Support
- ✅ Semantic highlighting
- ✅ Diagnostic colors
- ✅ Code lens styling
- ✅ Hover and signature help
- ✅ Reference highlighting

### Plugin Integrations
- ✅ **bufferline.nvim** - Buffer tabs styling
- ✅ **lualine.nvim** - Status line theme
- ✅ **noice.nvim** - Enhanced UI notifications
- ✅ **gitsigns.nvim** - Git diff indicators
- ✅ **trouble.nvim** - Diagnostics window
- ✅ **which-key.nvim** - Key binding help
- ✅ **flash.nvim** - Enhanced motion
- ✅ **blink.cmp** - Completion menu
- ✅ **todo-comments.nvim** - TODO highlighting
- ✅ **mason.nvim** - LSP installer UI
- ✅ **nvim-treesitter** - Syntax highlighting

## 🚀 Installation & Usage

### Quick Setup with LazyVim
```lua
{
  "yourusername/cppnight.nvim",
  name = "cppnight",
  lazy = false,
  priority = 1000,
  config = function()
    require("cppnight").setup()
    vim.cmd("colorscheme cppnight")
  end,
}
```

### Configuration Options
```lua
require("cppnight").setup({
  style = "default",        -- "default" | "darker" | "lighter"
  transparent = false,      -- Enable transparency
  terminal_colors = true,   -- Set terminal colors
  integrations = {          -- Enable/disable integrations
    bufferline = true,
    lualine = true,
    -- ... other integrations
  },
  color_overrides = {},     -- Override colors
  highlight_overrides = {}, -- Override highlights
})
```

## 📝 Development Notes

### Design Philosophy
- **C++ First**: Optimized specifically for C++ development
- **Modern Features**: Full support for modern C++ standards
- **Eye Comfort**: Designed for long coding sessions
- **High Contrast**: Clear distinction between syntax elements
- **Plugin Harmony**: Seamless integration with popular plugins

### Color Selection Rationale
1. **Pink Keywords**: Stand out for control flow elements
2. **Blue Types**: Professional, clean appearance for type information
3. **Green Functions**: Natural association with "go/action"
4. **Orange Constants**: Warm color for literal values
5. **Purple Preprocessor**: Distinctive for meta-programming elements
6. **Red Macros**: Alert color for potentially dangerous constructs

### File Organization
- **Modular Structure**: Each component in separate files
- **Integration Isolation**: Plugin integrations are optional and isolated
- **Configuration Driven**: Everything configurable through setup()
- **Lazy Loading**: Integrations only load if plugins are available

This structure follows modern Neovim plugin development best practices and provides a solid foundation for a C++ optimized colorscheme.