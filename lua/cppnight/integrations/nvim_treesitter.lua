-- CppNight integration for nvim-treesitter

local M = {}
local palette = require('cppnight.palette').colors

M.setup = function()
  local highlights = {
    -- Tree-sitter capture groups that are commonly highlighted
    TSError = { fg = palette.error },
    TSPunctDelimiter = { fg = palette.delimiter },
    TSPunctBracket = { fg = palette.delimiter },
    TSPunctSpecial = { fg = palette.delimiter },
    
    -- Constants
    TSConstant = { fg = palette.constant },
    TSConstBuiltin = { fg = palette.constant },
    TSConstMacro = { fg = palette.macro },
    TSString = { fg = palette.string },
    TSStringRegex = { fg = palette.string },
    TSStringEscape = { fg = palette.char },
    TSCharacter = { fg = palette.char },
    TSNumber = { fg = palette.number },
    TSBoolean = { fg = palette.boolean },
    TSFloat = { fg = palette.number },
    
    -- Functions
    TSFunction = { fg = palette.function_name },
    TSFuncBuiltin = { fg = palette.function_name },
    TSFuncMacro = { fg = palette.macro },
    TSParameter = { fg = palette.semantic_parameter },
    TSParameterReference = { fg = palette.semantic_parameter },
    TSMethod = { fg = palette.semantic_method },
    TSField = { fg = palette.semantic_property },
    TSProperty = { fg = palette.semantic_property },
    TSConstructor = { fg = palette.type },
    
    -- Keywords
    TSKeyword = { fg = palette.keyword },
    TSKeywordFunction = { fg = palette.keyword },
    TSKeywordReturn = { fg = palette.keyword },
    TSKeywordOperator = { fg = palette.operator },
    TSOperator = { fg = palette.operator },
    TSException = { fg = palette.keyword },
    TSType = { fg = palette.type },
    TSTypeBuiltin = { fg = palette.type },
    TSStructure = { fg = palette.type },
    TSInclude = { fg = palette.preproc },
    
    -- Variables
    TSVariable = { fg = palette.identifier },
    TSVariableBuiltin = { fg = palette.constant },
    
    -- Text
    TSText = { fg = palette.fg },
    TSStrong = { bold = true },
    TSEmphasis = { italic = true },
    TSUnderline = { underline = true },
    TSStrike = { strikethrough = true },
    TSTitle = { fg = palette.function_name, bold = true },
    TSLiteral = { fg = palette.string },
    TSURI = { fg = palette.string, underline = true },
    
    -- Tags
    TSTag = { fg = palette.type },
    TSTagDelimiter = { fg = palette.delimiter },
    TSTagAttribute = { fg = palette.attribute },
    
    -- Comments
    TSComment = { fg = palette.comment, italic = true },
    TSTodo = { fg = palette.warning, bg = palette.bg_highlight, bold = true },
    TSNote = { fg = palette.info, italic = true },
    TSWarning = { fg = palette.warning, bold = true },
    TSDanger = { fg = palette.error, bold = true },
    
    -- C++ specific
    TSNamespace = { fg = palette.namespace_name },
    TSSymbol = { fg = palette.constant },
    
    -- Markup
    TSMath = { fg = palette.number },
    TSTextReference = { fg = palette.namespace_name },
    TSEnvironment = { fg = palette.type },
    TSEnvironmentName = { fg = palette.function_name },
    
    -- Misc
    TSNone = {},
    TSDefinition = { underline = true },
    TSDefinitionUsage = { underline = true },
    TSCurrentScope = { bold = true },
  }
  
  -- Apply all highlights
  for group, opts in pairs(highlights) do
    vim.api.nvim_set_hl(0, group, opts)
  end
end

return M