-- Example LazyVim configuration for cppforge.nvim
-- Place this in your LazyVim config (e.g., lua/plugins/colorscheme.lua)

return {
  {
    "yourusername/cppforge.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("cppforge").setup({
        -- Plugin integrations (all enabled by default)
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
          nvim_treesitter = true,
          flash = true,
          mason = true,
        },
        
        -- Optional: Override specific colors
        color_overrides = {
          -- Example customizations:
          -- bg = "#0a0a0a",           -- Darker background
          -- keyword = "#ff6b6b",      -- Different keyword color
          -- function_name = "#4ecdc4", -- Different function color
        },
        
        -- Optional: Override specific highlight groups
        highlight_overrides = {
          -- Example customizations:
          -- Comment = { fg = "#6c7b7f", italic = true },
          -- ["@variable"] = { fg = "#e8e8e8" },
        },
        
        -- Enable terminal colors
        terminal_colors = true,
        
        -- Style preferences
        styles = {
          comments = { italic = true },
          keywords = { bold = true },
          functions = {},
          variables = {},
          strings = {},
        },
      })
      
      -- Set the colorscheme
      vim.cmd("colorscheme cppforge")
    end,
  },
  
  -- Optional: Configure LazyVim to use cppforge as default
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "cppforge",
    },
  },
  
  -- Optional: Lualine theme integration
  {
    "nvim-lualine/lualine.nvim",
    optional = true,
    opts = function(_, opts)
      if vim.g.colors_name == "cppforge" then
        opts.options = opts.options or {}
        opts.options.theme = require("cppforge").get_lualine_theme()
      end
    end,
  },
}