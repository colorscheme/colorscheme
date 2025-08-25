# Installation Guide for cppnight.nvim

## Quick Start for LazyVim Users

Add this to your LazyVim plugin configuration:

```lua
-- lua/plugins/colorscheme.lua
return {
  {
    "your-username/cppnight.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require('cppnight').setup({
        -- Optional configuration
        integrations = {
          bufferline = true,
          lualine = true,
          gitsigns = true,
          trouble = true,
          blink_cmp = true,
          todo_comments = true,
          which_key = true,
          flash = true,
        }
      })
      vim.cmd("colorscheme cppnight")
    end,
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "cppnight",
    },
  },
}
```

## Manual Testing

To test the plugin locally:

1. Clone or copy the `cppnight.nvim` directory to your Neovim configuration:
```bash
cp -r cppnight.nvim ~/.config/nvim/pack/plugins/start/
```

2. Start Neovim and run:
```vim
:lua require('cppnight').setup()
:colorscheme cppnight
```

3. Test with the provided C++ example:
```vim
:edit ~/.config/nvim/pack/plugins/start/cppnight.nvim/examples/test.cpp
```

## Verification

Run the test script to verify installation:
```vim
:lua dofile('~/.config/nvim/pack/plugins/start/cppnight.nvim/test_install.lua')
```

## Plugin Features Checklist

- ✅ Original dark color palette optimized for C++
- ✅ Comprehensive C++ syntax highlighting
- ✅ Modern C++ features support (C++11/14/17/20/23)
- ✅ Treesitter integration
- ✅ LSP semantic highlighting
- ✅ Plugin integrations (25+ plugins supported)
- ✅ LazyVim compatibility
- ✅ Configurable options
- ✅ Terminal color support

## Next Steps

1. **Publish**: Upload to GitHub and make available via plugin managers
2. **Screenshots**: Add screenshots to README showing C++ code highlighting
3. **CI/CD**: Set up automated testing
4. **Documentation**: Expand documentation with more examples
5. **Community**: Gather feedback and iterate on the design