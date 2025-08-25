-- CppNight Color Palette
-- An original dark colorscheme optimized for C++ development
-- Designed for comfortable long coding sessions with high contrast

local M = {}

-- Main color palette - original colors designed for C++ syntax
M.colors = {
  -- Background colors
  bg = "#0d1117",           -- Deep dark background
  bg_alt = "#161b22",       -- Slightly lighter background
  bg_highlight = "#21262d", -- Highlight background
  
  -- Foreground colors
  fg = "#e6edf3",           -- Main foreground text
  fg_alt = "#b6bcc6",       -- Secondary foreground
  fg_dark = "#7d8590",      -- Darker foreground
  
  -- Core syntax colors for C++
  keyword = "#ff6b9d",      -- Control keywords (if, else, for, return, etc.) - Pink
  type = "#58a6ff",         -- Built-in + user-defined types - Blue
  function_name = "#7ce38b", -- Function names, method calls - Green
  constant = "#ffa657",     -- Numeric + symbolic constants - Orange
  preproc = "#d2a8ff",      -- Preprocessor directives (#include, #define) - Purple
  macro = "#ff7b72",        -- Macros and defines - Red
  identifier = "#f0f6fc",   -- Variables - Light gray
  namespace_name = "#79c0ff", -- Namespaces and scope identifiers - Light blue
  template = "#d2a8ff",     -- Template keywords and parameters - Purple
  
  -- String and literals
  string = "#a5d6ff",       -- String literals - Light blue
  char = "#96d0ff",         -- Character literals - Blue
  number = "#79c0ff",       -- Numeric literals - Light blue
  boolean = "#ff7b72",      -- Boolean literals - Red
  
  -- Comments and documentation
  comment = "#8b949e",      -- Regular comments - Gray
  comment_doc = "#a5a5a5",  -- Documentation comments - Lighter gray
  
  -- Operators and delimiters
  operator = "#ff6b9d",     -- Operators (+, -, *, etc.) - Pink
  delimiter = "#c9d1d9",    -- Delimiters (brackets, parens) - Light gray
  punctuation = "#c9d1d9",  -- Punctuation - Light gray
  
  -- Special highlighting
  error = "#f85149",        -- Error highlighting - Red
  warning = "#d29922",      -- Warning highlighting - Yellow
  info = "#58a6ff",         -- Info highlighting - Blue
  hint = "#7c3aed",         -- Hint highlighting - Purple
  
  -- UI colors
  cursor = "#e6edf3",       -- Cursor color
  selection = "#264f78",    -- Visual selection
  search = "#ffd60a",       -- Search highlighting - Yellow
  match_paren = "#58a6ff",  -- Matching parentheses - Blue
  
  -- Git colors
  git_add = "#7ce38b",      -- Git additions - Green
  git_change = "#d29922",   -- Git changes - Yellow
  git_delete = "#ff7b72",   -- Git deletions - Red
  
  -- Diff colors
  diff_add = "#23863a",     -- Diff additions background
  diff_change = "#b08800",  -- Diff changes background
  diff_delete = "#da3633",  -- Diff deletions background
  diff_text = "#f0f6fc",    -- Diff text color
  
  -- Modern C++ specific
  concept = "#d2a8ff",      -- C++20 concepts - Purple
  coroutine = "#ff6b9d",    -- C++20 coroutines - Pink
  module_name = "#79c0ff",  -- C++20 modules - Light blue
  attribute = "#ffa657",    -- C++ attributes - Orange
  
  -- LSP semantic tokens
  semantic_class = "#58a6ff",        -- Class names
  semantic_struct = "#58a6ff",       -- Struct names
  semantic_interface = "#58a6ff",    -- Interface names
  semantic_enum = "#58a6ff",         -- Enum names
  semantic_enum_member = "#ffa657",  -- Enum members
  semantic_parameter = "#f0f6fc",    -- Function parameters
  semantic_property = "#f0f6fc",     -- Object properties
  semantic_method = "#7ce38b",       -- Method names
  semantic_static = "#ff6b9d",       -- Static members
  semantic_readonly = "#79c0ff",     -- Readonly variables
}

-- Color variants for different contexts
M.variants = {
  -- Darker variants
  dark = {
    bg = "#010409",
    bg_alt = "#0d1117",
    fg = "#c9d1d9",
  },
  
  -- Lighter variants (still dark theme)
  light = {
    bg = "#161b22",
    bg_alt = "#21262d",
    fg = "#f0f6fc",
  }
}

-- Helper function to get color with opacity
M.with_alpha = function(color, alpha)
  if not color or not alpha then
    return color
  end
  
  -- Convert hex to rgba if needed
  if color:sub(1, 1) == "#" then
    local r = tonumber(color:sub(2, 3), 16)
    local g = tonumber(color:sub(4, 5), 16)
    local b = tonumber(color:sub(6, 7), 16)
    return string.format("rgba(%d, %d, %d, %.2f)", r, g, b, alpha)
  end
  
  return color
end

return M