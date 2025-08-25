-- CppNight - A dark colorscheme optimized for C++ development
-- Main initialization module

local M = {}

-- Default configuration options
local default_config = {
  -- Style variants
  style = "default", -- "default" | "darker" | "lighter"
  
  -- Enable/disable specific features
  transparent = false,
  terminal_colors = true,
  
  -- Integration toggles
  integrations = {
    bufferline = true,
    lualine = true,
    noice = true,
    gitsigns = true,
    trouble = true,
    which_key = true,
    flash = true,
    blink_cmp = true,
    todo_comments = true,
    mason = true,
    nvim_treesitter = true,
    -- Add more integrations as they're implemented
  },
  
  -- Custom highlight overrides
  highlight_overrides = {},
  
  -- Color overrides
  color_overrides = {},
}

-- Current configuration
local config = default_config

-- Function to merge user config with defaults
local function merge_config(user_config)
  config = vim.tbl_deep_extend("force", default_config, user_config or {})
end

-- Apply color overrides to palette
local function apply_color_overrides(palette)
  if config.color_overrides and next(config.color_overrides) then
    palette = vim.tbl_extend("force", palette, config.color_overrides)
  end
  return palette
end

-- Apply highlight overrides
local function apply_highlight_overrides()
  if config.highlight_overrides and next(config.highlight_overrides) then
    for group, opts in pairs(config.highlight_overrides) do
      vim.api.nvim_set_hl(0, group, opts)
    end
  end
end

-- Load integrations based on configuration
local function load_integrations()
  local integrations = config.integrations
  
  -- Load each enabled integration
  if integrations.bufferline then
    pcall(require, 'cppnight.integrations.bufferline')
    pcall(function() require('cppnight.integrations.bufferline').setup() end)
  end
  
  if integrations.lualine then
    pcall(require, 'cppnight.integrations.lualine')
    pcall(function() require('cppnight.integrations.lualine').setup() end)
  end
  
  if integrations.noice then
    pcall(require, 'cppnight.integrations.noice')
    pcall(function() require('cppnight.integrations.noice').setup() end)
  end
  
  if integrations.gitsigns then
    pcall(require, 'cppnight.integrations.gitsigns')
    pcall(function() require('cppnight.integrations.gitsigns').setup() end)
  end
  
  if integrations.trouble then
    pcall(require, 'cppnight.integrations.trouble')
    pcall(function() require('cppnight.integrations.trouble').setup() end)
  end
  
  if integrations.which_key then
    pcall(require, 'cppnight.integrations.which_key')
    pcall(function() require('cppnight.integrations.which_key').setup() end)
  end
  
  if integrations.flash then
    pcall(require, 'cppnight.integrations.flash')
    pcall(function() require('cppnight.integrations.flash').setup() end)
  end
  
  if integrations.blink_cmp then
    pcall(require, 'cppnight.integrations.blink_cmp')
    pcall(function() require('cppnight.integrations.blink_cmp').setup() end)
  end
  
  if integrations.todo_comments then
    pcall(require, 'cppnight.integrations.todo_comments')
    pcall(function() require('cppnight.integrations.todo_comments').setup() end)
  end
  
  if integrations.mason then
    pcall(require, 'cppnight.integrations.mason')
    pcall(function() require('cppnight.integrations.mason').setup() end)
  end
  
  if integrations.nvim_treesitter then
    pcall(require, 'cppnight.integrations.nvim_treesitter')
    pcall(function() require('cppnight.integrations.nvim_treesitter').setup() end)
  end
end

-- Set terminal colors
local function set_terminal_colors()
  if not config.terminal_colors then
    return
  end
  
  local palette = require('cppnight.palette').colors
  
  vim.g.terminal_color_0 = palette.bg
  vim.g.terminal_color_1 = palette.error
  vim.g.terminal_color_2 = palette.git_add
  vim.g.terminal_color_3 = palette.warning
  vim.g.terminal_color_4 = palette.type
  vim.g.terminal_color_5 = palette.keyword
  vim.g.terminal_color_6 = palette.namespace_name
  vim.g.terminal_color_7 = palette.fg
  vim.g.terminal_color_8 = palette.fg_dark
  vim.g.terminal_color_9 = palette.error
  vim.g.terminal_color_10 = palette.git_add
  vim.g.terminal_color_11 = palette.warning
  vim.g.terminal_color_12 = palette.type
  vim.g.terminal_color_13 = palette.keyword
  vim.g.terminal_color_14 = palette.namespace_name
  vim.g.terminal_color_15 = palette.fg
end

-- Apply transparency settings
local function apply_transparency()
  if config.transparent then
    local transparent_groups = {
      "Normal",
      "NormalNC", 
      "SignColumn",
      "LineNr",
      "CursorLineNr",
      "EndOfBuffer",
      "Folded",
      "FoldColumn",
    }
    
    for _, group in ipairs(transparent_groups) do
      vim.api.nvim_set_hl(0, group, { bg = "NONE" })
    end
  end
end

-- Main setup function
M.setup = function(user_config)
  -- Merge user configuration
  merge_config(user_config)
  
  -- Apply color variant if specified
  local palette_module = require('cppnight.palette')
  local palette = palette_module.colors
  
  if config.style == "darker" and palette_module.variants.dark then
    palette = vim.tbl_extend("force", palette, palette_module.variants.dark)
  elseif config.style == "lighter" and palette_module.variants.light then
    palette = vim.tbl_extend("force", palette, palette_module.variants.light)
  end
  
  -- Apply color overrides
  palette = apply_color_overrides(palette)
  
  -- Set up core highlights
  require('cppnight.highlights').setup()
  require('cppnight.treesitter').setup()
  require('cppnight.lsp').setup()
  
  -- Load integrations
  load_integrations()
  
  -- Apply additional configurations
  set_terminal_colors()
  apply_transparency()
  apply_highlight_overrides()
end

-- Function to load colorscheme
M.load = function()
  M.setup()
end

-- Export configuration for other modules
M.config = config

-- Export palette access
M.palette = function()
  return require('cppnight.palette').colors
end

-- Export lualine theme
M.lualine = function()
  return require('cppnight.integrations.lualine').theme
end

return M