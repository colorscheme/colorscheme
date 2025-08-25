-- lua/cppnight/highlights.lua
-- Core highlight groups for cppnight colorscheme

local M = {}
local palette = require('cppnight.palette').colors

-- Apply highlight group with optional styles
local function hl(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

M.setup = function()
  -- Clear existing highlights
  vim.cmd("highlight clear")
  if vim.fn.exists("syntax_on") then
    vim.cmd("syntax reset")
  end
  
  -- Set colorscheme name
  vim.g.colors_name = "cppnight"
  
  -- Core UI highlights
  hl("Normal", { fg = palette.fg, bg = palette.bg })
  hl("NormalFloat", { fg = palette.fg, bg = palette.bg_alt })
  hl("NormalNC", { fg = palette.fg, bg = palette.bg })
  
  -- Cursor and line highlights
  hl("Cursor", { fg = palette.bg, bg = palette.cursor })
  hl("CursorLine", { bg = palette.cursor_line })
  hl("CursorLineNr", { fg = palette.cursor, bg = palette.cursor_line, bold = true })
  hl("LineNr", { fg = palette.fg_dark })
  
  -- Visual selection
  hl("Visual", { bg = palette.selection })
  hl("VisualNOS", { bg = palette.selection })
  
  -- Search
  hl("Search", { fg = palette.bg, bg = palette.search })
  hl("IncSearch", { fg = palette.bg, bg = palette.inc_search })
  hl("CurSearch", { fg = palette.bg, bg = palette.inc_search })
  
  -- Folding
  hl("Folded", { fg = palette.fg_dark, bg = palette.bg_alt })
  hl("FoldColumn", { fg = palette.fg_dark, bg = palette.bg })
  
  -- Diff colors
  hl("DiffAdd", { fg = palette.git_add, bg = palette.bg })
  hl("DiffChange", { fg = palette.git_change, bg = palette.bg })
  hl("DiffDelete", { fg = palette.git_delete, bg = palette.bg })
  hl("DiffText", { fg = palette.git_change, bg = palette.bg_highlight })
  
  -- Messages and prompts
  hl("ErrorMsg", { fg = palette.error })
  hl("WarningMsg", { fg = palette.warning })
  hl("ModeMsg", { fg = palette.fg_alt })
  hl("MoreMsg", { fg = palette.info })
  hl("Question", { fg = palette.info })
  
  -- Tabs and status
  hl("TabLine", { fg = palette.fg_alt, bg = palette.bg_alt })
  hl("TabLineFill", { bg = palette.bg_alt })
  hl("TabLineSel", { fg = palette.fg, bg = palette.bg })
  
  -- Window elements
  hl("WinSeparator", { fg = palette.border })
  hl("VertSplit", { fg = palette.border })
  hl("SignColumn", { fg = palette.fg_dark, bg = palette.bg })
  hl("ColorColumn", { bg = palette.bg_highlight })
  
  -- Popup menu
  hl("Pmenu", { fg = palette.fg, bg = palette.menu_bg })
  hl("PmenuSel", { fg = palette.fg, bg = palette.menu_sel })
  hl("PmenuSbar", { bg = palette.bg_highlight })
  hl("PmenuThumb", { bg = palette.fg_dark })
  
  -- Wildmenu
  hl("WildMenu", { fg = palette.bg, bg = palette.cursor })
  
  -- Spelling
  hl("SpellBad", { undercurl = true, sp = palette.error })
  hl("SpellCap", { undercurl = true, sp = palette.warning })
  hl("SpellLocal", { undercurl = true, sp = palette.info })
  hl("SpellRare", { undercurl = true, sp = palette.hint })
  
  -- Core syntax groups (Vim's built-in syntax highlighting)
  hl("Comment", { fg = palette.comment, italic = true })
  hl("Constant", { fg = palette.constant })
  hl("String", { fg = palette.string })
  hl("Character", { fg = palette.string })
  hl("Number", { fg = palette.number })
  hl("Boolean", { fg = palette.constant })
  hl("Float", { fg = palette.number })
  
  hl("Identifier", { fg = palette.identifier })
  hl("Function", { fg = palette.func })
  
  hl("Statement", { fg = palette.keyword })
  hl("Conditional", { fg = palette.keyword })
  hl("Repeat", { fg = palette.keyword })
  hl("Label", { fg = palette.keyword })
  hl("Operator", { fg = palette.operator })
  hl("Keyword", { fg = palette.keyword })
  hl("Exception", { fg = palette.keyword })
  
  hl("PreProc", { fg = palette.preproc })
  hl("Include", { fg = palette.preproc })
  hl("Define", { fg = palette.macro })
  hl("Macro", { fg = palette.macro })
  hl("PreCondit", { fg = palette.preproc })
  
  hl("Type", { fg = palette.type })
  hl("StorageClass", { fg = palette.keyword })
  hl("Structure", { fg = palette.type })
  hl("Typedef", { fg = palette.type })
  
  hl("Special", { fg = palette.operator })
  hl("SpecialChar", { fg = palette.escape })
  hl("Tag", { fg = palette.func })
  hl("Delimiter", { fg = palette.delimiter })
  hl("SpecialComment", { fg = palette.comment, bold = true })
  hl("Debug", { fg = palette.error })
  
  -- Underlined and bold
  hl("Underlined", { underline = true })
  hl("Bold", { bold = true })
  hl("Italic", { italic = true })
  
  -- Error
  hl("Error", { fg = palette.error })
  hl("Todo", { fg = palette.warning, bold = true })
  
  -- C/C++ specific syntax (traditional syntax highlighting)
  hl("cIncluded", { fg = palette.string })
  hl("cInclude", { fg = palette.preproc })
  hl("cPreProc", { fg = palette.preproc })
  hl("cDefine", { fg = palette.macro })
  hl("cCppInElse2", { fg = palette.preproc })
  hl("cCppOutIf2", { fg = palette.preproc })
  hl("cCppSkip", { fg = palette.preproc })
  
  -- C++ keywords
  hl("cppStatement", { fg = palette.keyword })
  hl("cppAccess", { fg = palette.keyword })
  hl("cppType", { fg = palette.type })
  hl("cppExceptions", { fg = palette.keyword })
  hl("cppOperator", { fg = palette.operator })
  hl("cppCast", { fg = palette.operator })
  hl("cppStorageClass", { fg = palette.keyword })
  hl("cppStructure", { fg = palette.type })
  hl("cppBoolean", { fg = palette.constant })
  hl("cppNumber", { fg = palette.number })
  hl("cppRawString", { fg = palette.string })
  
  -- Modern C++ features
  hl("cppModifier", { fg = palette.keyword })
  hl("cppSTLnamespace", { fg = palette.namespace })
  hl("cppSTLtype", { fg = palette.type })
  hl("cppSTLexception", { fg = palette.keyword })
  hl("cppSTLfunctional", { fg = palette.func })
  hl("cppSTLconstant", { fg = palette.constant })
  hl("cppSTLiterator", { fg = palette.type })
  
  -- Additional utility highlights
  hl("NonText", { fg = palette.fg_dark })
  hl("SpecialKey", { fg = palette.fg_dark })
  hl("Title", { fg = palette.func, bold = true })
  hl("Directory", { fg = palette.namespace })
  hl("Conceal", { fg = palette.fg_dark })
  hl("MatchParen", { fg = palette.fg, bg = palette.bg_highlight, bold = true })
end

return M