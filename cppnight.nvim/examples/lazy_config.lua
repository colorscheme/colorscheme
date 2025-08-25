-- examples/lazy_config.lua
-- Example lazy.nvim configuration for cppnight.nvim

return {
  -- Basic configuration
  {
    "your-username/cppnight.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      vim.cmd("colorscheme cppnight")
    end,
  },
  
  -- Advanced configuration with customization
  {
    "your-username/cppnight.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      -- Customize the colorscheme
      transparent_background = false,
      terminal_colors = true,
      
      -- Disable specific integrations if needed
      integrations = {
        bufferline = true,
        lualine = true,
        gitsigns = true,
        trouble = true,
        blink_cmp = true,
        todo_comments = true,
        which_key = true,
        flash = true,
        -- Set to false to disable specific integrations
        noice = false,
      },
      
      -- Override specific colors
      palette_overrides = {
        -- bg = "#000000", -- Make background pure black
        -- func = "#bb9af7", -- Change function color
      },
      
      -- Override specific highlight groups
      overrides = {
        -- Comment = { fg = "#7c7c7c", italic = true },
        -- ["@keyword"] = { fg = "#ff79c6", bold = true },
      },
    },
    config = function(_, opts)
      require('cppnight').setup(opts)
      vim.cmd("colorscheme cppnight")
    end,
  },
  
  -- For LazyVim users
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "cppnight",
    },
  },
}