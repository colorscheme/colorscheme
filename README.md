# Nox.nvim

A dark, comfortable C++-focused colorscheme for long coding sessions. Softer but distinct accents, medium contrast, charcoal background, subtle cursorline dim, LSP diagnostics via virtual text. Bold function names, italic comments.

## Features

- C++-tuned Tree-sitter and LSP semantic highlights (templates, namespaces, qualifiers)
- Integrations: bufferline.nvim, lualine.nvim, noice.nvim, trouble.nvim, nui.nvim, snacks.nvim, flash.nvim, mini.*, ts-comments.nvim, which-key.nvim, nvim-treesitter(+textobjects), nvim-lspconfig, mason(+lspconfig), blink.cmp, friendly-snippets, conform.nvim, nvim-lint, gitsigns.nvim, persistence.nvim, plenary.nvim, grug-far.nvim, ini.icons, lazydev.nvim, nvim-ts-autotag, todo-comments.nvim
- Terminal ANSI colors optional

## Installation (LazyVim/Lazy.nvim)

```lua
return {
  {
    "yourname/nox.nvim",
    name = "nox",
    lazy = false,
    priority = 1000,
    opts = {
      italic_comments = true,
      bold_names = true,
      transparent = false,
      terminal_colors = true,
    },
    config = function(_, opts)
      require("nox").setup(opts)
      vim.cmd.colorscheme("nox")
    end,
  },
}
```

## Options

- `italic_comments` (default: true)
- `bold_names` (default: true)
- `transparent` (default: false)
- `terminal_colors` (default: true)

## Notes

- Only C++ is targeted; other languages may be unstyled.
- Requires Neovim 0.11.3+.

## Credits

Inspired by modern Neovim colorschemes. Palette and implementation are original.