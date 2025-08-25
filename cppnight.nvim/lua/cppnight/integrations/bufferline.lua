-- lua/cppnight/integrations/bufferline.lua
-- Integration with bufferline.nvim

local M = {}
local palette = require('cppnight.palette').colors

-- Apply highlight group with optional styles
local function hl(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

M.setup = function()
  -- Bufferline background and general styling
  hl("BufferLineFill", { bg = palette.bg_alt })
  hl("BufferLineBackground", { fg = palette.fg_dark, bg = palette.bg_alt })
  
  -- Active buffer (current)
  hl("BufferLineBufferSelected", { fg = palette.fg, bg = palette.bg, bold = true })
  hl("BufferLineNumbersSelected", { fg = palette.cursor, bg = palette.bg, bold = true })
  hl("BufferLineCloseButtonSelected", { fg = palette.error, bg = palette.bg })
  hl("BufferLineModifiedSelected", { fg = palette.warning, bg = palette.bg })
  hl("BufferLineDuplicateSelected", { fg = palette.fg_alt, bg = palette.bg, italic = true })
  hl("BufferLineSeparatorSelected", { fg = palette.border, bg = palette.bg })
  hl("BufferLineIndicatorSelected", { fg = palette.cursor, bg = palette.bg })
  
  -- Visible buffer (visible in another window)
  hl("BufferLineBufferVisible", { fg = palette.fg_alt, bg = palette.bg_highlight })
  hl("BufferLineNumbersVisible", { fg = palette.fg_dark, bg = palette.bg_highlight })
  hl("BufferLineCloseButtonVisible", { fg = palette.fg_dark, bg = palette.bg_highlight })
  hl("BufferLineModifiedVisible", { fg = palette.warning, bg = palette.bg_highlight })
  hl("BufferLineDuplicateVisible", { fg = palette.fg_dark, bg = palette.bg_highlight, italic = true })
  hl("BufferLineSeparatorVisible", { fg = palette.border, bg = palette.bg_highlight })
  hl("BufferLineIndicatorVisible", { fg = palette.border, bg = palette.bg_highlight })
  
  -- Inactive buffers
  hl("BufferLineBuffer", { fg = palette.fg_dark, bg = palette.bg_alt })
  hl("BufferLineNumbers", { fg = palette.fg_dark, bg = palette.bg_alt })
  hl("BufferLineCloseButton", { fg = palette.fg_dark, bg = palette.bg_alt })
  hl("BufferLineModified", { fg = palette.warning, bg = palette.bg_alt })
  hl("BufferLineDuplicate", { fg = palette.fg_dark, bg = palette.bg_alt, italic = true })
  hl("BufferLineSeparator", { fg = palette.border, bg = palette.bg_alt })
  
  -- Tab styling
  hl("BufferLineTab", { fg = palette.fg_dark, bg = palette.bg_alt })
  hl("BufferLineTabSelected", { fg = palette.fg, bg = palette.bg, bold = true })
  hl("BufferLineTabClose", { fg = palette.error, bg = palette.bg_alt })
  hl("BufferLineTabSeparator", { fg = palette.border, bg = palette.bg_alt })
  hl("BufferLineTabSeparatorSelected", { fg = palette.border, bg = palette.bg })
  
  -- Special buffers (diagnostics, git, etc.)
  hl("BufferLineError", { fg = palette.error, bg = palette.bg_alt })
  hl("BufferLineErrorSelected", { fg = palette.error, bg = palette.bg, bold = true })
  hl("BufferLineErrorVisible", { fg = palette.error, bg = palette.bg_highlight })
  hl("BufferLineErrorDiagnostic", { fg = palette.error, bg = palette.bg_alt })
  hl("BufferLineErrorDiagnosticSelected", { fg = palette.error, bg = palette.bg })
  hl("BufferLineErrorDiagnosticVisible", { fg = palette.error, bg = palette.bg_highlight })
  
  hl("BufferLineWarning", { fg = palette.warning, bg = palette.bg_alt })
  hl("BufferLineWarningSelected", { fg = palette.warning, bg = palette.bg, bold = true })
  hl("BufferLineWarningVisible", { fg = palette.warning, bg = palette.bg_highlight })
  hl("BufferLineWarningDiagnostic", { fg = palette.warning, bg = palette.bg_alt })
  hl("BufferLineWarningDiagnosticSelected", { fg = palette.warning, bg = palette.bg })
  hl("BufferLineWarningDiagnosticVisible", { fg = palette.warning, bg = palette.bg_highlight })
  
  hl("BufferLineInfo", { fg = palette.info, bg = palette.bg_alt })
  hl("BufferLineInfoSelected", { fg = palette.info, bg = palette.bg, bold = true })
  hl("BufferLineInfoVisible", { fg = palette.info, bg = palette.bg_highlight })
  hl("BufferLineInfoDiagnostic", { fg = palette.info, bg = palette.bg_alt })
  hl("BufferLineInfoDiagnosticSelected", { fg = palette.info, bg = palette.bg })
  hl("BufferLineInfoDiagnosticVisible", { fg = palette.info, bg = palette.bg_highlight })
  
  hl("BufferLineHint", { fg = palette.hint, bg = palette.bg_alt })
  hl("BufferLineHintSelected", { fg = palette.hint, bg = palette.bg, bold = true })
  hl("BufferLineHintVisible", { fg = palette.hint, bg = palette.bg_highlight })
  hl("BufferLineHintDiagnostic", { fg = palette.hint, bg = palette.bg_alt })
  hl("BufferLineHintDiagnosticSelected", { fg = palette.hint, bg = palette.bg })
  hl("BufferLineHintDiagnosticVisible", { fg = palette.hint, bg = palette.bg_highlight })
  
  -- Pick mode (for selecting buffers)
  hl("BufferLinePick", { fg = palette.search, bg = palette.bg_alt, bold = true })
  hl("BufferLinePickSelected", { fg = palette.search, bg = palette.bg, bold = true })
  hl("BufferLinePickVisible", { fg = palette.search, bg = palette.bg_highlight, bold = true })
  
  -- Group separators and labels
  hl("BufferLineGroupSeparator", { fg = palette.border, bg = palette.bg_alt })
  hl("BufferLineGroupLabel", { fg = palette.cursor, bg = palette.bg_alt, bold = true })
  
  -- Device-specific styling (for terminal buffers, etc.)
  hl("BufferLineDevIconDefaultSelected", { fg = palette.fg, bg = palette.bg })
  hl("BufferLineDevIconDefaultInactive", { fg = palette.fg_dark, bg = palette.bg_alt })
  
  -- Truncation indicators
  hl("BufferLineTruncMarker", { fg = palette.warning, bg = palette.bg_alt, bold = true })
  
  -- Offset separators (for file explorers like nvim-tree)
  hl("BufferLineOffsetSeparator", { fg = palette.border, bg = palette.bg_alt })
end

return M