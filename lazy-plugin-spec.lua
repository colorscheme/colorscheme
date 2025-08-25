-- CppNight lazy.nvim plugin specification
-- Copy this configuration into your LazyVim setup

return {
  "yourusername/cppnight.nvim",
  name = "cppnight",
  lazy = false, -- Load immediately since it's a colorscheme
  priority = 1000, -- High priority to load before other plugins
  
  config = function()
    require("cppnight").setup({
      -- Style variants: "default", "darker", "lighter"
      style = "default",
      
      -- Enable transparency
      transparent = false,
      
      -- Enable terminal colors
      terminal_colors = true,
      
      -- Plugin integrations
      integrations = {
        -- UI plugins
        bufferline = true,
        lualine = true,
        noice = true,
        trouble = true,
        which_key = true,
        
        -- Motion and editing
        flash = true,
        
        -- Language features
        blink_cmp = true,
        mason = true,
        
        -- Development tools
        gitsigns = true,
        todo_comments = true,
      },
      
      -- Custom color overrides (optional)
      color_overrides = {
        -- Example: Override background color
        -- bg = "#000000",
      },
      
      -- Custom highlight overrides (optional)
      highlight_overrides = {
        -- Example: Make comments more prominent
        -- Comment = { fg = "#999999", italic = true },
      },
    })
    
    -- Set the colorscheme
    vim.cmd("colorscheme cppnight")
  end,
  
  -- Optional: Configure lualine to use CppNight theme
  dependencies = {
    {
      "nvim-lualine/lualine.nvim",
      optional = true,
      opts = function(_, opts)
        -- Use CppNight theme for lualine
        opts.options = opts.options or {}
        opts.options.theme = require('cppnight').lualine()
        return opts
      end,
    },
  },
}