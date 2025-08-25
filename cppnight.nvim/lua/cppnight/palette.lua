-- lua/cppnight/palette.lua
-- Original dark palette optimized for C++ development and long coding sessions

local M = {}

-- Core palette designed for comfort and C++ syntax clarity
M.colors = {
  -- Background variations
  bg = "#0d1117",           -- Deep dark background, easy on eyes
  bg_alt = "#161b22",       -- Slightly lighter for contrast
  bg_highlight = "#21262d", -- For selections and highlights
  bg_visual = "#1f2937",    -- Visual selection background
  
  -- Foreground variations
  fg = "#e6edf3",           -- Primary foreground, high contrast
  fg_alt = "#b1bac4",       -- Secondary text
  fg_dark = "#7d8590",      -- Comments and secondary elements
  
  -- C++ Syntax Colors - carefully chosen for distinction
  -- Keywords (if, else, for, while, return, etc.)
  keyword = "#ff7b72",      -- Warm red for control flow keywords
  
  -- Types (int, float, class, struct, etc.)
  type = "#79c0ff",         -- Bright blue for type definitions
  
  -- Functions and methods
  func = "#d2a8ff",         -- Purple for function names and calls
  
  -- Constants and literals
  constant = "#a5d6ff",     -- Light blue for constants
  
  -- Preprocessor directives (#include, #define, etc.)
  preproc = "#ffa657",      -- Orange for preprocessor
  
  -- Macros and defines
  macro = "#f0883e",        -- Distinct orange for macros
  
  -- Variables and identifiers
  identifier = "#e6edf3",   -- Same as primary fg for variables
  
  -- Namespaces and scope resolution
  namespace = "#7ee787",    -- Green for namespaces
  
  -- Template keywords and parameters
  template = "#ffa198",     -- Pink for template syntax
  
  -- Strings and character literals
  string = "#a5d6ff",       -- Light blue for strings
  
  -- Numbers
  number = "#79c0ff",       -- Blue for numeric literals
  
  -- Comments
  comment = "#8b949e",      -- Gray for comments
  
  -- Operators
  operator = "#ff7b72",     -- Red for operators
  
  -- Special characters and delimiters
  delimiter = "#c9d1d9",    -- Light gray for brackets, parens
  
  -- Error and diagnostic colors
  error = "#f85149",        -- Bright red for errors
  warning = "#d29922",      -- Yellow for warnings
  info = "#58a6ff",         -- Blue for info
  hint = "#7c3aed",         -- Purple for hints
  
  -- Git colors
  git_add = "#238636",      -- Green for additions
  git_change = "#d29922",   -- Yellow for changes
  git_delete = "#da3633",   -- Red for deletions
  
  -- UI Elements
  border = "#30363d",       -- Border color
  menu_bg = "#21262d",      -- Menu background
  menu_sel = "#1f2937",     -- Menu selection
  
  -- Cursor and selection
  cursor = "#58a6ff",       -- Cursor color
  cursor_line = "#161b22",  -- Current line highlight
  selection = "#264f78",    -- Text selection
  
  -- Search
  search = "#ffd33d",       -- Search highlight
  inc_search = "#ff7b72",   -- Incremental search
  
  -- Special syntax elements
  escape = "#79c0ff",       -- Escape sequences
  regex = "#7ee787",        -- Regular expressions
  url = "#58a6ff",          -- URLs and links
  
  -- Modern C++ specific
  concept = "#d2a8ff",      -- C++20 concepts
  coroutine = "#ffa198",    -- Coroutine keywords
  lambda = "#f0883e",       -- Lambda expressions
  auto_keyword = "#ff7b72", -- Auto keyword
}

-- Color utility functions
M.darken = function(color, amount)
  -- Simple darken function for variations
  return color
end

M.lighten = function(color, amount)
  -- Simple lighten function for variations
  return color
end

-- Semantic color mappings for better organization
M.syntax = {
  -- C++ Keywords by category
  control_flow = M.colors.keyword,      -- if, else, for, while, switch, case
  storage = M.colors.type,              -- static, const, mutable, volatile
  access = M.colors.keyword,            -- public, private, protected
  exception = M.colors.keyword,         -- try, catch, throw, noexcept
  memory = M.colors.preproc,            -- new, delete, malloc, free
  cast = M.colors.operator,             -- static_cast, dynamic_cast, etc.
  
  -- Types by category
  builtin_types = M.colors.type,        -- int, float, double, char, bool
  user_types = M.colors.type,           -- class, struct, enum, union
  template_types = M.colors.template,   -- template parameters
  pointer_ref = M.colors.operator,      -- *, &, &&
  
  -- Function categories
  member_function = M.colors.func,      -- Class member functions
  free_function = M.colors.func,        -- Free functions
  constructor = M.colors.func,          -- Constructors/destructors
  operator_overload = M.colors.operator, -- Operator overloads
  
  -- Modern C++ features
  concepts = M.colors.concept,          -- C++20 concepts
  modules = M.colors.preproc,           -- C++20 modules
  ranges = M.colors.namespace,          -- std::ranges
  coroutines = M.colors.coroutine,      -- co_await, co_yield, co_return
}

return M