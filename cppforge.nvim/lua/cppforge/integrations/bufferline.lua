-- Bufferline.nvim integration for cppforge colorscheme

local M = {}

function M.setup()
  local c = require("cppforge.palette").colors
  
  -- Helper function to set highlight groups
  local function hl(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end
  
  -- Buffer line highlights
  hl("BufferLineFill", { bg = c.bg_alt })
  hl("BufferLineBackground", { fg = c.fg_dim, bg = c.bg_alt })
  hl("BufferLineTab", { fg = c.fg_dim, bg = c.bg_alt })
  hl("BufferLineTabSelected", { fg = c.fg, bg = c.bg, bold = true })
  hl("BufferLineTabClose", { fg = c.error, bg = c.bg_alt })
  
  -- Buffer states
  hl("BufferLineBuffer", { fg = c.fg_dim, bg = c.bg_alt })
  hl("BufferLineBufferSelected", { fg = c.fg, bg = c.bg, bold = true })
  hl("BufferLineBufferVisible", { fg = c.fg_alt, bg = c.bg_highlight })
  
  -- Modified buffers
  hl("BufferLineModified", { fg = c.git_change, bg = c.bg_alt })
  hl("BufferLineModifiedSelected", { fg = c.git_change, bg = c.bg, bold = true })
  hl("BufferLineModifiedVisible", { fg = c.git_change, bg = c.bg_highlight })
  
  -- Close buttons
  hl("BufferLineCloseButton", { fg = c.fg_dim, bg = c.bg_alt })
  hl("BufferLineCloseButtonSelected", { fg = c.error, bg = c.bg })
  hl("BufferLineCloseButtonVisible", { fg = c.fg_dim, bg = c.bg_highlight })
  
  -- Pick highlights
  hl("BufferLinePick", { fg = c.match, bg = c.bg_alt, bold = true })
  hl("BufferLinePickSelected", { fg = c.match, bg = c.bg, bold = true })
  hl("BufferLinePickVisible", { fg = c.match, bg = c.bg_highlight, bold = true })
  
  -- Numbers
  hl("BufferLineNumbers", { fg = c.fg_dim, bg = c.bg_alt })
  hl("BufferLineNumbersSelected", { fg = c.fg, bg = c.bg, bold = true })
  hl("BufferLineNumbersVisible", { fg = c.fg_alt, bg = c.bg_highlight })
  
  -- Diagnostics
  hl("BufferLineDiagnostic", { fg = c.fg_dim, bg = c.bg_alt })
  hl("BufferLineDiagnosticSelected", { fg = c.fg, bg = c.bg })
  hl("BufferLineDiagnosticVisible", { fg = c.fg_alt, bg = c.bg_highlight })
  
  -- Hints
  hl("BufferLineHint", { fg = c.hint, bg = c.bg_alt })
  hl("BufferLineHintSelected", { fg = c.hint, bg = c.bg })
  hl("BufferLineHintVisible", { fg = c.hint, bg = c.bg_highlight })
  hl("BufferLineHintDiagnostic", { fg = c.hint, bg = c.bg_alt })
  hl("BufferLineHintDiagnosticSelected", { fg = c.hint, bg = c.bg })
  hl("BufferLineHintDiagnosticVisible", { fg = c.hint, bg = c.bg_highlight })
  
  -- Info
  hl("BufferLineInfo", { fg = c.info, bg = c.bg_alt })
  hl("BufferLineInfoSelected", { fg = c.info, bg = c.bg })
  hl("BufferLineInfoVisible", { fg = c.info, bg = c.bg_highlight })
  hl("BufferLineInfoDiagnostic", { fg = c.info, bg = c.bg_alt })
  hl("BufferLineInfoDiagnosticSelected", { fg = c.info, bg = c.bg })
  hl("BufferLineInfoDiagnosticVisible", { fg = c.info, bg = c.bg_highlight })
  
  -- Warnings
  hl("BufferLineWarning", { fg = c.warning, bg = c.bg_alt })
  hl("BufferLineWarningSelected", { fg = c.warning, bg = c.bg })
  hl("BufferLineWarningVisible", { fg = c.warning, bg = c.bg_highlight })
  hl("BufferLineWarningDiagnostic", { fg = c.warning, bg = c.bg_alt })
  hl("BufferLineWarningDiagnosticSelected", { fg = c.warning, bg = c.bg })
  hl("BufferLineWarningDiagnosticVisible", { fg = c.warning, bg = c.bg_highlight })
  
  -- Errors
  hl("BufferLineError", { fg = c.error, bg = c.bg_alt })
  hl("BufferLineErrorSelected", { fg = c.error, bg = c.bg })
  hl("BufferLineErrorVisible", { fg = c.error, bg = c.bg_highlight })
  hl("BufferLineErrorDiagnostic", { fg = c.error, bg = c.bg_alt })
  hl("BufferLineErrorDiagnosticSelected", { fg = c.error, bg = c.bg })
  hl("BufferLineErrorDiagnosticVisible", { fg = c.error, bg = c.bg_highlight })
  
  -- Duplicates
  hl("BufferLineDuplicate", { fg = c.fg_dim, bg = c.bg_alt, italic = true })
  hl("BufferLineDuplicateSelected", { fg = c.fg, bg = c.bg, italic = true })
  hl("BufferLineDuplicateVisible", { fg = c.fg_alt, bg = c.bg_highlight, italic = true })
  
  -- Separators
  hl("BufferLineSeparator", { fg = c.border, bg = c.bg_alt })
  hl("BufferLineSeparatorSelected", { fg = c.border, bg = c.bg })
  hl("BufferLineSeparatorVisible", { fg = c.border, bg = c.bg_highlight })
  
  -- Indicators
  hl("BufferLineIndicatorSelected", { fg = c.mode_normal, bg = c.bg })
  hl("BufferLineIndicatorVisible", { fg = c.border, bg = c.bg_highlight })
  
  -- Group separators
  hl("BufferLineGroupSeparator", { fg = c.border, bg = c.bg_alt })
  hl("BufferLineGroupLabel", { fg = c.function_name, bg = c.bg_alt, bold = true })
  
  -- Trunc marker
  hl("BufferLineTruncMarker", { fg = c.warning, bg = c.bg_alt, bold = true })
end

return M