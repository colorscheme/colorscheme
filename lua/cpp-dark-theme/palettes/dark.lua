-- C++ Dark Theme Palette
-- Original colors designed for C++ development
-- Optimized for long coding sessions with good contrast and readability

return {
  -- Base colors
  bg = "#0a0a0a",           -- Main background (very dark)
  bg_alt = "#1a1a1a",       -- Alternative background
  bg_float = "#1e1e1e",     -- Floating window background
  bg_popup = "#2a2a2a",     -- Popup background
  bg_sidebar = "#151515",   -- Sidebar background
  bg_statusline = "#1a1a1a", -- Statusline background
  
  -- Text colors
  fg = "#e8e8e8",          -- Main foreground
  fg_alt = "#c8c8c8",      -- Alternative foreground
  fg_muted = "#888888",    -- Muted text
  fg_dim = "#666666",      -- Dim text
  
  -- Syntax colors for C++
  keyword = "#ff6b8a",     -- Control keywords (if, else, for, return, etc.)
  type = "#4ec9b0",        -- Built-in + user-defined types (int, float, class, struct, etc.)
  function_name = "#dcdcaa", -- Function names, method calls
  constant = "#b5cea8",    -- Numeric + symbolic constants
  preproc = "#c586c0",     -- Preprocessor directives (#include, #define, etc.)
  macro = "#d7ba7d",       -- Macros and defines
  identifier = "#9cdcfe",  -- Variables
  namespace = "#4fc1ff",   -- Namespaces and scope identifiers
  template = "#569cd6",    -- Template keywords and parameters
  
  -- Additional C++ specific colors
  string = "#ce9178",      -- String literals
  comment = "#6a9955",     -- Comments
  operator = "#d4d4d4",    -- Operators
  delimiter = "#d4d4d4",   -- Delimiters (brackets, parentheses)
  special = "#c586c0",     -- Special characters
  
  -- UI colors
  border = "#404040",      -- Window borders
  cursor = "#ffffff",      -- Cursor
  cursor_line = "#1e1e1e", -- Cursor line background
  selection = "#264f78",   -- Selection background
  line_number = "#858585", -- Line numbers
  
  -- Status colors
  error = "#f44747",       -- Error
  warning = "#ffcc02",     -- Warning
  info = "#007acc",        -- Info
  hint = "#4ec9b0",        -- Hint
  success = "#4ec9b0",     -- Success
  
  -- Diff colors
  diff_add = "#4ec9b0",    -- Added lines
  diff_delete = "#f44747", -- Deleted lines
  diff_change = "#dcdcaa", -- Changed lines
  
  -- Terminal colors
  term_black = "#000000",
  term_red = "#cd3131",
  term_green = "#0dbc79",
  term_yellow = "#e5e510",
  term_blue = "#2472c8",
  term_magenta = "#bc3fbc",
  term_cyan = "#11a8cd",
  term_white = "#e5e5e5",
  term_bright_black = "#666666",
  term_bright_red = "#f44747",
  term_bright_green = "#23d18b",
  term_bright_yellow = "#f5f543",
  term_bright_blue = "#3b8eea",
  term_bright_magenta = "#d670d6",
  term_bright_cyan = "#29b8db",
  term_bright_white = "#ffffff",
}