-- cppforge.nvim - A dark colorscheme optimized for C++ development
-- Main initialization module

local M = {}

-- Configuration options
M.config = {
  -- Enable/disable plugin integrations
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
    -- Add more integrations as they become available
  },
  
  -- Color overrides (for customization)
  color_overrides = {},
  
  -- Highlight overrides (for customization)
  highlight_overrides = {},
  
  -- Terminal colors
  terminal_colors = true,
  
  -- Style options
  styles = {
    comments = { italic = true },
    keywords = { bold = true },
    functions = {},
    variables = {},
    strings = {},
  },
}

-- Setup function
function M.setup(opts)
  -- Merge user config with defaults
  M.config = vim.tbl_deep_extend("force", M.config, opts or {})
  
  -- Set up the colorscheme
  M.load()
end

-- Load the colorscheme
function M.load()
  local c = require("cppforge.palette").colors
  
  -- Clear existing highlights and set colorscheme name
  vim.cmd("highlight clear")
  if vim.fn.exists("syntax_on") then
    vim.cmd("syntax reset")
  end
  
  vim.g.colors_name = "cppforge"
  vim.o.termguicolors = true
  
  -- Apply color overrides
  if M.config.color_overrides then
    for color, value in pairs(M.config.color_overrides) do
      c[color] = value
    end
  end
  
  -- Set terminal colors
  if M.config.terminal_colors then
    M.set_terminal_colors(c)
  end
  
  -- Load core highlights
  require("cppforge.highlights").setup()
  
  -- Load Tree-sitter highlights
  require("cppforge.treesitter").setup()
  
  -- Load LSP highlights
  require("cppforge.lsp").setup()
  
  -- Load plugin integrations
  M.load_integrations()
  
  -- Apply highlight overrides
  if M.config.highlight_overrides then
    for group, opts in pairs(M.config.highlight_overrides) do
      vim.api.nvim_set_hl(0, group, opts)
    end
  end
end

-- Set terminal colors
function M.set_terminal_colors(colors)
  local term = colors.terminal
  
  vim.g.terminal_color_0 = term.black
  vim.g.terminal_color_1 = term.red
  vim.g.terminal_color_2 = term.green
  vim.g.terminal_color_3 = term.yellow
  vim.g.terminal_color_4 = term.blue
  vim.g.terminal_color_5 = term.magenta
  vim.g.terminal_color_6 = term.cyan
  vim.g.terminal_color_7 = term.white
  vim.g.terminal_color_8 = term.bright_black
  vim.g.terminal_color_9 = term.bright_red
  vim.g.terminal_color_10 = term.bright_green
  vim.g.terminal_color_11 = term.bright_yellow
  vim.g.terminal_color_12 = term.bright_blue
  vim.g.terminal_color_13 = term.bright_magenta
  vim.g.terminal_color_14 = term.bright_cyan
  vim.g.terminal_color_15 = term.bright_white
end

-- Load plugin integrations
function M.load_integrations()
  local integrations = M.config.integrations
  
  -- Load enabled integrations
  if integrations.bufferline then
    pcall(require, "cppforge.integrations.bufferline").setup()
  end
  
  if integrations.lualine then
    pcall(require, "cppforge.integrations.lualine").setup()
  end
  
  if integrations.noice then
    pcall(require, "cppforge.integrations.noice").setup()
  end
  
  if integrations.trouble then
    pcall(require, "cppforge.integrations.trouble").setup()
  end
  
  if integrations.gitsigns then
    pcall(require, "cppforge.integrations.gitsigns").setup()
  end
  
  if integrations.telescope then
    pcall(require, "cppforge.integrations.telescope").setup()
  end
  
  if integrations.which_key then
    pcall(require, "cppforge.integrations.which_key").setup()
  end
  
  if integrations.blink_cmp then
    pcall(require, "cppforge.integrations.blink_cmp").setup()
  end
  
  if integrations.todo_comments then
    pcall(require, "cppforge.integrations.todo_comments").setup()
  end
  
  if integrations.nvim_treesitter then
    pcall(require, "cppforge.integrations.nvim_treesitter").setup()
  end
  
  if integrations.flash then
    pcall(require, "cppforge.integrations.flash").setup()
  end
  
  if integrations.mason then
    pcall(require, "cppforge.integrations.mason").setup()
  end
end

-- Get the color palette (useful for customization)
function M.get_colors()
  return require("cppforge.palette").colors
end

-- Create a highlight group with the colorscheme's colors
function M.highlight(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

-- Helper function to get a lualine theme
function M.get_lualine_theme()
  local c = require("cppforge.palette").colors
  
  return {
    normal = {
      a = { fg = c.bg, bg = c.mode_normal, gui = "bold" },
      b = { fg = c.fg, bg = c.bg_highlight },
      c = { fg = c.fg, bg = c.bg },
    },
    insert = {
      a = { fg = c.bg, bg = c.mode_insert, gui = "bold" },
      b = { fg = c.fg, bg = c.bg_highlight },
      c = { fg = c.fg, bg = c.bg },
    },
    visual = {
      a = { fg = c.bg, bg = c.mode_visual, gui = "bold" },
      b = { fg = c.fg, bg = c.bg_highlight },
      c = { fg = c.fg, bg = c.bg },
    },
    replace = {
      a = { fg = c.bg, bg = c.mode_replace, gui = "bold" },
      b = { fg = c.fg, bg = c.bg_highlight },
      c = { fg = c.fg, bg = c.bg },
    },
    command = {
      a = { fg = c.bg, bg = c.mode_command, gui = "bold" },
      b = { fg = c.fg, bg = c.bg_highlight },
      c = { fg = c.fg, bg = c.bg },
    },
    inactive = {
      a = { fg = c.fg_dim, bg = c.bg_alt },
      b = { fg = c.fg_dim, bg = c.bg_alt },
      c = { fg = c.fg_dim, bg = c.bg },
    },
  }
end

return M