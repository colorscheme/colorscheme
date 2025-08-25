-- CppNight integration for bufferline.nvim

local M = {}
local palette = require('cppnight.palette').colors

M.setup = function()
  local highlights = {
    -- Buffer line background
    BufferLineBackground = { fg = palette.fg_dark, bg = palette.bg_alt },
    BufferLineFill = { bg = palette.bg },
    
    -- Active buffer
    BufferLineBufferSelected = { 
      fg = palette.fg, 
      bg = palette.bg,
      bold = true,
      italic = false 
    },
    
    -- Inactive buffers
    BufferLineBufferVisible = { fg = palette.fg_alt, bg = palette.bg_alt },
    
    -- Close buttons
    BufferLineCloseButton = { fg = palette.fg_dark, bg = palette.bg_alt },
    BufferLineCloseButtonVisible = { fg = palette.fg_alt, bg = palette.bg_alt },
    BufferLineCloseButtonSelected = { fg = palette.error, bg = palette.bg },
    
    -- Modified indicators
    BufferLineModified = { fg = palette.warning, bg = palette.bg_alt },
    BufferLineModifiedVisible = { fg = palette.warning, bg = palette.bg_alt },
    BufferLineModifiedSelected = { fg = palette.warning, bg = palette.bg },
    
    -- Duplicate indicators
    BufferLineDuplicate = { fg = palette.fg_dark, bg = palette.bg_alt, italic = true },
    BufferLineDuplicateVisible = { fg = palette.fg_alt, bg = palette.bg_alt, italic = true },
    BufferLineDuplicateSelected = { fg = palette.fg, bg = palette.bg, italic = true },
    
    -- Pick indicators
    BufferLinePick = { fg = palette.search, bg = palette.bg_alt, bold = true },
    BufferLinePickVisible = { fg = palette.search, bg = palette.bg_alt, bold = true },
    BufferLinePickSelected = { fg = palette.search, bg = palette.bg, bold = true },
    
    -- Numbers
    BufferLineNumbers = { fg = palette.fg_dark, bg = palette.bg_alt },
    BufferLineNumbersVisible = { fg = palette.fg_alt, bg = palette.bg_alt },
    BufferLineNumbersSelected = { fg = palette.fg, bg = palette.bg },
    
    -- Diagnostics
    BufferLineError = { fg = palette.error, bg = palette.bg_alt },
    BufferLineErrorVisible = { fg = palette.error, bg = palette.bg_alt },
    BufferLineErrorSelected = { fg = palette.error, bg = palette.bg },
    BufferLineErrorDiagnostic = { fg = palette.error, bg = palette.bg_alt },
    BufferLineErrorDiagnosticVisible = { fg = palette.error, bg = palette.bg_alt },
    BufferLineErrorDiagnosticSelected = { fg = palette.error, bg = palette.bg },
    
    BufferLineWarning = { fg = palette.warning, bg = palette.bg_alt },
    BufferLineWarningVisible = { fg = palette.warning, bg = palette.bg_alt },
    BufferLineWarningSelected = { fg = palette.warning, bg = palette.bg },
    BufferLineWarningDiagnostic = { fg = palette.warning, bg = palette.bg_alt },
    BufferLineWarningDiagnosticVisible = { fg = palette.warning, bg = palette.bg_alt },
    BufferLineWarningDiagnosticSelected = { fg = palette.warning, bg = palette.bg },
    
    BufferLineInfo = { fg = palette.info, bg = palette.bg_alt },
    BufferLineInfoVisible = { fg = palette.info, bg = palette.bg_alt },
    BufferLineInfoSelected = { fg = palette.info, bg = palette.bg },
    BufferLineInfoDiagnostic = { fg = palette.info, bg = palette.bg_alt },
    BufferLineInfoDiagnosticVisible = { fg = palette.info, bg = palette.bg_alt },
    BufferLineInfoDiagnosticSelected = { fg = palette.info, bg = palette.bg },
    
    BufferLineHint = { fg = palette.hint, bg = palette.bg_alt },
    BufferLineHintVisible = { fg = palette.hint, bg = palette.bg_alt },
    BufferLineHintSelected = { fg = palette.hint, bg = palette.bg },
    BufferLineHintDiagnostic = { fg = palette.hint, bg = palette.bg_alt },
    BufferLineHintDiagnosticVisible = { fg = palette.hint, bg = palette.bg_alt },
    BufferLineHintDiagnosticSelected = { fg = palette.hint, bg = palette.bg },
    
    -- Tabs
    BufferLineTab = { fg = palette.fg_dark, bg = palette.bg_alt },
    BufferLineTabSelected = { fg = palette.fg, bg = palette.bg },
    BufferLineTabClose = { fg = palette.error, bg = palette.bg_alt },
    
    -- Separators
    BufferLineSeparator = { fg = palette.bg, bg = palette.bg_alt },
    BufferLineSeparatorVisible = { fg = palette.bg, bg = palette.bg_alt },
    BufferLineSeparatorSelected = { fg = palette.bg_alt, bg = palette.bg },
    
    -- Indicators
    BufferLineIndicatorSelected = { fg = palette.function_name, bg = palette.bg },
    
    -- Special buffers
    BufferLineDevIconLua = { fg = palette.type, bg = palette.bg_alt },
    BufferLineDevIconLuaSelected = { fg = palette.type, bg = palette.bg },
    BufferLineDevIconCpp = { fg = palette.semantic_class, bg = palette.bg_alt },
    BufferLineDevIconCppSelected = { fg = palette.semantic_class, bg = palette.bg },
    BufferLineDevIconC = { fg = palette.semantic_class, bg = palette.bg_alt },
    BufferLineDevIconCSelected = { fg = palette.semantic_class, bg = palette.bg },
    BufferLineDevIconH = { fg = palette.type, bg = palette.bg_alt },
    BufferLineDevIconHSelected = { fg = palette.type, bg = palette.bg },
    BufferLineDevIconHpp = { fg = palette.type, bg = palette.bg_alt },
    BufferLineDevIconHppSelected = { fg = palette.type, bg = palette.bg },
  }
  
  -- Apply all highlights
  for group, opts in pairs(highlights) do
    vim.api.nvim_set_hl(0, group, opts)
  end
end

return M