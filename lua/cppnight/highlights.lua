-- CppNight Core Highlights
-- Core highlight groups for C++ syntax and general Neovim elements

local M = {}
local palette = require('cppnight.palette').colors

M.setup = function()
  -- Clear existing highlights
  vim.cmd("highlight clear")
  if vim.fn.exists("syntax_on") then
    vim.cmd("syntax reset")
  end
  
  vim.g.colors_name = "cppnight"
  
  local highlights = {
    -- Editor colors
    Normal = { fg = palette.fg, bg = palette.bg },
    NormalFloat = { fg = palette.fg, bg = palette.bg_alt },
    NormalNC = { fg = palette.fg_alt, bg = palette.bg },
    
    -- Cursor and lines
    Cursor = { fg = palette.bg, bg = palette.cursor },
    CursorLine = { bg = palette.bg_highlight },
    CursorColumn = { bg = palette.bg_highlight },
    ColorColumn = { bg = palette.bg_highlight },
    CursorLineNr = { fg = palette.fg, bg = palette.bg_highlight, bold = true },
    LineNr = { fg = palette.fg_dark },
    SignColumn = { fg = palette.fg_dark, bg = palette.bg },
    
    -- Visual selection
    Visual = { bg = palette.selection },
    VisualNOS = { bg = palette.selection },
    
    -- Search
    Search = { fg = palette.bg, bg = palette.search },
    IncSearch = { fg = palette.bg, bg = palette.search },
    CurSearch = { fg = palette.bg, bg = palette.search, bold = true },
    
    -- Messages and command line
    MsgArea = { fg = palette.fg },
    ModeMsg = { fg = palette.fg, bold = true },
    MoreMsg = { fg = palette.info, bold = true },
    Question = { fg = palette.info, bold = true },
    WarningMsg = { fg = palette.warning, bold = true },
    ErrorMsg = { fg = palette.error, bold = true },
    
    -- Popup menu
    Pmenu = { fg = palette.fg, bg = palette.bg_alt },
    PmenuSel = { fg = palette.bg, bg = palette.function_name },
    PmenuSbar = { bg = palette.bg_highlight },
    PmenuThumb = { bg = palette.fg_dark },
    
    -- Tabs and windows
    TabLine = { fg = palette.fg_alt, bg = palette.bg_alt },
    TabLineFill = { bg = palette.bg_alt },
    TabLineSel = { fg = palette.fg, bg = palette.bg, bold = true },
    
    -- Status line
    StatusLine = { fg = palette.fg, bg = palette.bg_alt },
    StatusLineNC = { fg = palette.fg_dark, bg = palette.bg_alt },
    
    -- Folds
    Folded = { fg = palette.fg_dark, bg = palette.bg_highlight },
    FoldColumn = { fg = palette.fg_dark, bg = palette.bg },
    
    -- Diffs
    DiffAdd = { bg = palette.diff_add },
    DiffChange = { bg = palette.diff_change },
    DiffDelete = { fg = palette.git_delete, bg = palette.diff_delete },
    DiffText = { fg = palette.diff_text, bg = palette.diff_change, bold = true },
    
    -- Spell checking
    SpellBad = { undercurl = true, sp = palette.error },
    SpellCap = { undercurl = true, sp = palette.warning },
    SpellLocal = { undercurl = true, sp = palette.info },
    SpellRare = { undercurl = true, sp = palette.hint },
    
    -- Matching
    MatchParen = { fg = palette.match_paren, bold = true },
    
    -- Core C++ syntax groups
    Comment = { fg = palette.comment, italic = true },
    Constant = { fg = palette.constant },
    String = { fg = palette.string },
    Character = { fg = palette.char },
    Number = { fg = palette.number },
    Boolean = { fg = palette.boolean },
    Float = { fg = palette.number },
    
    Identifier = { fg = palette.identifier },
    Function = { fg = palette.function_name },
    
    Statement = { fg = palette.keyword },
    Conditional = { fg = palette.keyword },
    Repeat = { fg = palette.keyword },
    Label = { fg = palette.keyword },
    Operator = { fg = palette.operator },
    Keyword = { fg = palette.keyword },
    Exception = { fg = palette.keyword },
    
    PreProc = { fg = palette.preproc },
    Include = { fg = palette.preproc },
    Define = { fg = palette.macro },
    Macro = { fg = palette.macro },
    PreCondit = { fg = palette.preproc },
    
    Type = { fg = palette.type },
    StorageClass = { fg = palette.keyword },
    Structure = { fg = palette.type },
    Typedef = { fg = palette.type },
    
    Special = { fg = palette.constant },
    SpecialChar = { fg = palette.char },
    Tag = { fg = palette.type },
    Delimiter = { fg = palette.delimiter },
    SpecialComment = { fg = palette.comment_doc, italic = true },
    Debug = { fg = palette.warning },
    
    -- C++ specific groups
    cppStatement = { fg = palette.keyword },
    cppType = { fg = palette.type },
    cppStorageClass = { fg = palette.keyword },
    cppStructure = { fg = palette.type },
    cppNumber = { fg = palette.number },
    cppBoolean = { fg = palette.boolean },
    cppConstant = { fg = palette.constant },
    cppOperator = { fg = palette.operator },
    cppAccess = { fg = palette.keyword },
    cppModifier = { fg = palette.keyword },
    cppCast = { fg = palette.type },
    cppExceptions = { fg = palette.keyword },
    cppRawString = { fg = palette.string },
    
    -- Modern C++ features
    cppConcept = { fg = palette.concept },
    cppCoroutine = { fg = palette.coroutine },
    cppModule = { fg = palette.module_name },
    cppAttribute = { fg = palette.attribute },
    
    -- Namespace
    cppNamespace = { fg = palette.namespace_name },
    cppNamespaceScope = { fg = palette.operator },
    
    -- Templates
    cppTemplate = { fg = palette.template },
    cppTemplateKeyword = { fg = palette.template },
    
    -- Preprocessor
    cppInclude = { fg = palette.preproc },
    cppDefine = { fg = palette.macro },
    cppPreCondit = { fg = palette.preproc },
    
    -- Error highlighting
    Error = { fg = palette.error, bold = true },
    Todo = { fg = palette.warning, bg = palette.bg_highlight, bold = true },
    
    -- Window separators
    WinSeparator = { fg = palette.fg_dark },
    VertSplit = { fg = palette.fg_dark },
    
    -- Directory listing
    Directory = { fg = palette.type, bold = true },
    
    -- Special UI elements
    Title = { fg = palette.function_name, bold = true },
    NonText = { fg = palette.fg_dark },
    SpecialKey = { fg = palette.fg_dark },
    Whitespace = { fg = palette.fg_dark },
    
    -- Conceal
    Conceal = { fg = palette.fg_dark },
    
    -- Wild menu
    WildMenu = { fg = palette.bg, bg = palette.function_name },
    
    -- Quickfix
    QuickFixLine = { bg = palette.bg_highlight },
    qfLineNr = { fg = palette.warning },
    qfFileName = { fg = palette.type },
    
    -- Location list
    LocList = { fg = palette.fg },
    
    -- Terminal
    Terminal = { fg = palette.fg, bg = palette.bg },
  }
  
  -- Apply all highlights
  for group, opts in pairs(highlights) do
    vim.api.nvim_set_hl(0, group, opts)
  end
end

return M