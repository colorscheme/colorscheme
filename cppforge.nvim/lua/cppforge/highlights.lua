-- Core highlight groups for cppforge colorscheme
-- Optimized for C++ syntax with Neovim 0.11.3 API

local M = {}

function M.setup()
  local c = require("cppforge.palette").colors
  
  -- Helper function to set highlight groups
  local function hl(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end
  
  -- Clear existing highlights
  vim.cmd("highlight clear")
  if vim.fn.exists("syntax_on") then
    vim.cmd("syntax reset")
  end
  
  vim.g.colors_name = "cppforge"
  
  -- Core UI highlights
  hl("Normal", { fg = c.fg, bg = c.bg })
  hl("NormalFloat", { fg = c.fg, bg = c.bg_alt })
  hl("NormalNC", { fg = c.fg, bg = c.bg })
  
  -- Cursor and lines
  hl("Cursor", { fg = c.bg, bg = c.cursor })
  hl("CursorLine", { bg = c.cursor_line })
  hl("CursorColumn", { bg = c.cursor_line })
  hl("ColorColumn", { bg = c.bg_highlight })
  hl("LineNr", { fg = c.line_number })
  hl("CursorLineNr", { fg = c.line_number_current, bold = true })
  hl("SignColumn", { fg = c.line_number, bg = c.bg })
  
  -- Visual selection
  hl("Visual", { bg = c.bg_visual })
  hl("VisualNOS", { bg = c.bg_visual })
  
  -- Search and matching
  hl("Search", { fg = c.bg, bg = c.match })
  hl("IncSearch", { fg = c.bg, bg = c.match })
  hl("CurSearch", { fg = c.bg, bg = c.match })
  hl("MatchParen", { fg = c.match, bold = true })
  
  -- Folds
  hl("Folded", { fg = c.fold, bg = c.bg_highlight })
  hl("FoldColumn", { fg = c.fold, bg = c.bg })
  
  -- Diff
  hl("DiffAdd", { fg = c.git_add, bg = c.bg })
  hl("DiffChange", { fg = c.git_change, bg = c.bg })
  hl("DiffDelete", { fg = c.git_delete, bg = c.bg })
  hl("DiffText", { fg = c.git_change, bg = c.bg_highlight })
  
  -- Messages
  hl("ErrorMsg", { fg = c.error })
  hl("WarningMsg", { fg = c.warning })
  hl("ModeMsg", { fg = c.fg })
  hl("MoreMsg", { fg = c.info })
  hl("Question", { fg = c.info })
  
  -- Popup menu
  hl("Pmenu", { fg = c.fg, bg = c.pmenu })
  hl("PmenuSel", { fg = c.fg, bg = c.pmenu_sel, bold = true })
  hl("PmenuSbar", { bg = c.bg_highlight })
  hl("PmenuThumb", { bg = c.fg_dim })
  
  -- Splits and windows
  hl("WinSeparator", { fg = c.border })
  hl("VertSplit", { fg = c.border })
  
  -- Tabs
  hl("TabLine", { fg = c.fg_dim, bg = c.bg_alt })
  hl("TabLineFill", { bg = c.bg_alt })
  hl("TabLineSel", { fg = c.fg, bg = c.bg, bold = true })
  
  -- Status line
  hl("StatusLine", { fg = c.fg, bg = c.bg_alt })
  hl("StatusLineNC", { fg = c.fg_dim, bg = c.bg_alt })
  
  -- Spell checking
  hl("SpellBad", { fg = c.error, undercurl = true })
  hl("SpellCap", { fg = c.warning, undercurl = true })
  hl("SpellLocal", { fg = c.info, undercurl = true })
  hl("SpellRare", { fg = c.hint, undercurl = true })
  
  -- Core syntax groups (fallback for non-treesitter)
  hl("Comment", { fg = c.comment, italic = true })
  hl("Constant", { fg = c.constant })
  hl("String", { fg = c.string })
  hl("Character", { fg = c.string })
  hl("Number", { fg = c.number })
  hl("Boolean", { fg = c.constant })
  hl("Float", { fg = c.number })
  
  hl("Identifier", { fg = c.identifier })
  hl("Function", { fg = c.function_name })
  
  hl("Statement", { fg = c.keyword })
  hl("Conditional", { fg = c.keyword })
  hl("Repeat", { fg = c.keyword })
  hl("Label", { fg = c.keyword })
  hl("Operator", { fg = c.operator })
  hl("Keyword", { fg = c.keyword })
  hl("Exception", { fg = c.keyword })
  
  hl("PreProc", { fg = c.preproc })
  hl("Include", { fg = c.preproc })
  hl("Define", { fg = c.macro })
  hl("Macro", { fg = c.macro })
  hl("PreCondit", { fg = c.preproc })
  
  hl("Type", { fg = c.type })
  hl("StorageClass", { fg = c.keyword })
  hl("Structure", { fg = c.type })
  hl("Typedef", { fg = c.type })
  
  hl("Special", { fg = c.function_name })
  hl("SpecialChar", { fg = c.constant })
  hl("Tag", { fg = c.type })
  hl("Delimiter", { fg = c.punctuation })
  hl("SpecialComment", { fg = c.comment, bold = true })
  hl("Debug", { fg = c.error })
  
  hl("Underlined", { fg = c.info, underline = true })
  hl("Ignore", { fg = c.fg_dim })
  hl("Error", { fg = c.error })
  hl("Todo", { fg = c.bg, bg = c.warning, bold = true })
  
  -- C++ specific syntax groups
  hl("cppStatement", { fg = c.keyword })
  hl("cppType", { fg = c.type })
  hl("cppStorageClass", { fg = c.keyword })
  hl("cppStructure", { fg = c.type })
  hl("cppOperator", { fg = c.operator })
  hl("cppAccess", { fg = c.keyword })
  hl("cppExceptions", { fg = c.keyword })
  hl("cppBoolean", { fg = c.constant })
  hl("cppNumber", { fg = c.number })
  hl("cppRawString", { fg = c.string })
  hl("cppString", { fg = c.string })
  hl("cppCharacter", { fg = c.string })
  
  -- Modern C++ features
  hl("cppModifier", { fg = c.keyword })
  hl("cppCast", { fg = c.function_name })
  hl("cppModule", { fg = c.namespace_scope })
  
  -- Template syntax
  hl("cppSTLtype", { fg = c.type })
  hl("cppSTLnamespace", { fg = c.namespace_scope })
  hl("cppSTLconstant", { fg = c.constant })
  hl("cppSTLiterator", { fg = c.type })
  
  -- Namespace highlights
  hl("cppNamespace", { fg = c.namespace_scope })
  hl("cppNamespaceStd", { fg = c.namespace_scope })
  
  -- LSP semantic tokens (fallback)
  hl("LspSemanticToken", { fg = c.fg })