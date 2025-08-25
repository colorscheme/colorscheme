-- lua/cppnight/init.lua
-- Main initialization file for cppnight colorscheme

local M = {}

-- Configuration options
M.config = {
  -- Enable/disable specific features
  transparent_background = false,
  terminal_colors = true,
  undercurl = true,
  underline = true,
  bold = true,
  italic = true,
  strikethrough = true,
  invert_selection = false,
  invert_signs = false,
  invert_tabline = false,
  invert_intend_guides = false,
  inverse = true,
  contrast = "", -- can be "hard", "soft" or empty string
  palette_overrides = {},
  overrides = {},
  
  -- Plugin integrations (enabled by default)
  integrations = {
    bufferline = true,
    lualine = true,
    gitsigns = true,
    trouble = true,
    blink_cmp = true,
    todo_comments = true,
    which_key = true,
    flash = true,
    noice = true,
    nui = true,
    snacks = true,
    mini_ai = true,
    mini_pairs = true,
    ts_comments = true,
    nvim_treesitter = true,
    nvim_treesitter_textobjects = true,
    nvim_lspconfig = true,
    mason = true,
    mason_lspconfig = true,
    friendly_snippets = true,
    conform = true,
    nvim_lint = true,
    persistence = true,
    plenary = true,
    grug_far = true,
    ini_icons = true,
    lazydev = true,
    nvim_ts_autotag = true,
  }
}

-- Setup function that can be called with user configuration
M.setup = function(opts)
  -- Merge user config with defaults
  if opts then
    M.config = vim.tbl_deep_extend("force", M.config, opts)
  end
  
  -- Don't do anything if colorscheme is already loaded
  if vim.g.colors_name == "cppnight" then
    return
  end
  
  -- Reset highlighting
  vim.cmd("highlight clear")
  if vim.fn.exists("syntax_on") then
    vim.cmd("syntax reset")
  end
  
  -- Set colorscheme name
  vim.g.colors_name = "cppnight"
  
  -- Enable termguicolors for 24-bit color support
  vim.opt.termguicolors = true
  
  -- Load core highlights
  require('cppnight.highlights').setup()
  
  -- Load treesitter highlights
  require('cppnight.treesitter').setup()
  
  -- Load LSP highlights
  require('cppnight.lsp').setup()
  
  -- Load plugin integrations based on configuration
  local integrations = M.config.integrations
  
  if integrations.bufferline then
    require('cppnight.integrations.bufferline').setup()
  end
  
  if integrations.lualine then
    require('cppnight.integrations.lualine').setup()
  end
  
  if integrations.gitsigns then
    require('cppnight.integrations.gitsigns').setup()
  end
  
  if integrations.trouble then
    require('cppnight.integrations.trouble').setup()
  end
  
  if integrations.blink_cmp then
    require('cppnight.integrations.blink_cmp').setup()
  end
  
  if integrations.todo_comments then
    require('cppnight.integrations.todo_comments').setup()
  end
  
  if integrations.which_key then
    require('cppnight.integrations.which_key').setup()
  end
  
  if integrations.flash then
    require('cppnight.integrations.flash').setup()
  end
  
  -- Load remaining integrations (basic ones)
  local basic_integrations = {
    "noice", "nui", "snacks", "mini_ai", "mini_pairs", "ts_comments",
    "nvim_treesitter", "nvim_treesitter_textobjects", "nvim_lspconfig",
    "mason", "mason_lspconfig", "friendly_snippets", "conform", "nvim_lint",
    "persistence", "plenary", "grug_far", "ini_icons", "lazydev", "nvim_ts_autotag"
  }
  
  for _, integration in ipairs(basic_integrations) do
    if integrations[integration] then
      local ok, mod = pcall(require, 'cppnight.integrations.' .. integration)
      if ok and type(mod.setup) == "function" then
        mod.setup()
      end
    end
  end
  
  -- Set terminal colors if enabled
  if M.config.terminal_colors then
    M.set_terminal_colors()
  end
  
  -- Apply user overrides
  if M.config.overrides and type(M.config.overrides) == "table" then
    for group, settings in pairs(M.config.overrides) do
      vim.api.nvim_set_hl(0, group, settings)
    end
  end
end

-- Set terminal colors for better experience in terminal emulators
M.set_terminal_colors = function()
  local palette = require('cppnight.palette').colors
  
  vim.g.terminal_color_0 = palette.bg
  vim.g.terminal_color_1 = palette.error
  vim.g.terminal_color_2 = palette.git_add
  vim.g.terminal_color_3 = palette.warning
  vim.g.terminal_color_4 = palette.cursor
  vim.g.terminal_color_5 = palette.template
  vim.g.terminal_color_6 = palette.namespace
  vim.g.terminal_color_7 = palette.fg
  vim.g.terminal_color_8 = palette.fg_dark
  vim.g.terminal_color_9 = palette.error
  vim.g.terminal_color_10 = palette.git_add
  vim.g.terminal_color_11 = palette.warning
  vim.g.terminal_color_12 = palette.cursor
  vim.g.terminal_color_13 = palette.template
  vim.g.terminal_color_14 = palette.namespace
  vim.g.terminal_color_15 = palette.fg
end

-- Load colorscheme (main entry point)
M.load = function()
  M.setup()
end

-- Utility function to get colors (useful for other plugins)
M.get_colors = function()
  return require('cppnight.palette').colors
end

-- Utility function to get specific color groups
M.get_highlights = function()
  return {
    palette = require('cppnight.palette').colors,
    syntax = require('cppnight.palette').syntax,
  }
end

-- Development helper to reload the colorscheme
M.dev_reload = function()
  -- Clear module cache
  for module_name, _ in pairs(package.loaded) do
    if module_name:match("^cppnight") then
      package.loaded[module_name] = nil
    end
  end
  
  -- Reload colorscheme
  M.setup()
  
  print("cppnight colorscheme reloaded!")
end

-- Autocommand to set up colorscheme when colorscheme changes
local augroup = vim.api.nvim_create_augroup("CppnightColorscheme", { clear = true })
vim.api.nvim_create_autocmd("ColorScheme", {
  group = augroup,
  pattern = "cppnight",
  callback = function()
    M.setup()
  end,
})

return M