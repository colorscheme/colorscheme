-- cppforge.nvim - A dark colorscheme optimized for C++ development
-- Copyright (c) 2024
-- Original color palette designed for comfortable long coding sessions

local M = {}

-- Core palette - Original colors designed for C++ syntax highlighting
M.colors = {
  -- Base colors
  bg = "#0d1117",        -- Deep space dark background
  bg_alt = "#161b22",    -- Alternative background (sidebars, etc.)
  bg_highlight = "#21262d", -- Subtle highlight background
  bg_visual = "#264f78", -- Selection background
  
  fg = "#e6edf3",        -- Primary foreground text
  fg_alt = "#8b949e",    -- Secondary foreground (comments, etc.)
  fg_dim = "#6e7681",    -- Dimmed text
  
  -- Accent colors for C++ syntax elements
  keyword = "#ff7b72",     -- Control keywords (if, else, for, return) - warm red
  type = "#79c0ff",       -- Types (int, float, class, struct) - bright blue
  function_name = "#d2a8ff", -- Function names and calls - purple
  constant = "#a5f3fc",   -- Constants and literals - cyan
  preproc = "#ffa657",    -- Preprocessor directives - orange
  macro = "#f85149",      -- Macros and defines - bright red
  identifier = "#7ee787", -- Variables and identifiers - green
  namespace_scope = "#79c0ff", -- Namespaces and scope - blue
  template = "#f0883e",   -- Template keywords and parameters - amber
  
  -- Additional semantic colors
  string = "#a5c261",     -- String literals - soft green
  number = "#79c0ff",     -- Numeric literals - blue
  comment = "#8b949e",    -- Comments - muted gray
  operator = "#ff7b72",   -- Operators - red
  punctuation = "#e6edf3", -- Punctuation - foreground
  
  -- Modern C++ features
  concept = "#d2a8ff",    -- Concepts - purple
  coroutine = "#f85149",  -- Coroutine keywords - bright red
  lambda = "#ffa657",     -- Lambda expressions - orange
  attribute = "#79c0ff",  -- Attributes [[attr]] - blue
  
  -- Diagnostic colors
  error = "#f85149",      -- Error diagnostics
  warning = "#d29922",    -- Warning diagnostics  
  info = "#58a6ff",       -- Info diagnostics
  hint = "#7c3aed",       -- Hint diagnostics
  
  -- Git colors
  git_add = "#56d364",    -- Added lines
  git_change = "#e3b341", -- Modified lines
  git_delete = "#f85149", -- Deleted lines
  
  -- UI colors
  border = "#30363d",     -- Window borders
  cursor = "#58a6ff",     -- Cursor color
  cursor_line = "#21262d", -- Current line background
  line_number = "#6e7681", -- Line numbers
  line_number_current = "#f0f6fc", -- Current line number
  
  -- Status line colors
  mode_normal = "#58a6ff", -- Normal mode
  mode_insert = "#56d364", -- Insert mode
  mode_visual = "#d29922", -- Visual mode
  mode_replace = "#f85149", -- Replace mode
  mode_command = "#d2a8ff", -- Command mode
  
  -- Special colors for plugin integrations
  match = "#ffd700",      -- Search matches
  pmenu = "#21262d",      -- Popup menu background
  pmenu_sel = "#264f78",  -- Popup menu selection
  fold = "#6e7681",       -- Folded text
  
  -- Terminal colors (16 colors)
  terminal = {
    black = "#484f58",
    red = "#ff7b72", 
    green = "#7ee787",
    yellow = "#e3b341",
    blue = "#58a6ff",
    magenta = "#bc8cff",
    cyan = "#39c5cf",
    white = "#b1bac4",
    bright_black = "#6e7681",
    bright_red = "#ffa198",
    bright_green = "#56d364",
    bright_yellow = "#e3b341", 
    bright_blue = "#79c0ff",
    bright_magenta = "#d2a8ff",
    bright_cyan = "#56d4dd",
    bright_white = "#f0f6fc",
  }
}

return M