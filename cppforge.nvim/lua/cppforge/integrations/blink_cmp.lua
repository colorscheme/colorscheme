-- Blink.cmp integration for cppforge colorscheme

local M = {}

function M.setup()
  local c = require("cppforge.palette").colors
  
  -- Helper function to set highlight groups
  local function hl(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end
  
  -- Completion menu
  hl("BlinkCmpMenu", { fg = c.fg, bg = c.pmenu })
  hl("BlinkCmpMenuBorder", { fg = c.border, bg = c.pmenu })
  hl("BlinkCmpMenuSelection", { fg = c.fg, bg = c.pmenu_sel, bold = true })
  
  -- Completion item kinds
  hl("BlinkCmpKind", { fg = c.function_name })
  hl("BlinkCmpKindText", { fg = c.fg })
  hl("BlinkCmpKindMethod", { fg = c.function_name })
  hl("BlinkCmpKindFunction", { fg = c.function_name })
  hl("BlinkCmpKindConstructor", { fg = c.function_name, bold = true })
  hl("BlinkCmpKindField", { fg = c.identifier })
  hl("BlinkCmpKindVariable", { fg = c.identifier })
  hl("BlinkCmpKindClass", { fg = c.type, bold = true })
  hl("BlinkCmpKindInterface", { fg = c.type, italic = true })
  hl("BlinkCmpKindModule", { fg = c.namespace_scope })
  hl("BlinkCmpKindProperty", { fg = c.identifier })
  hl("BlinkCmpKindUnit", { fg = c.type })
  hl("BlinkCmpKindValue", { fg = c.constant })
  hl("BlinkCmpKindEnum", { fg = c.type })
  hl("BlinkCmpKindKeyword", { fg = c.keyword, bold = true })
  hl("BlinkCmpKindSnippet", { fg = c.string })
  hl("BlinkCmpKindColor", { fg = c.preproc })
  hl("BlinkCmpKindFile", { fg = c.fg })
  hl("BlinkCmpKindReference", { fg = c.type })
  hl("BlinkCmpKindFolder", { fg = c.namespace_scope })
  hl("BlinkCmpKindEnumMember", { fg = c.constant })
  hl("BlinkCmpKindConstant", { fg = c.constant, bold = true })
  hl("BlinkCmpKindStruct", { fg = c.type, bold = true })
  hl("BlinkCmpKindEvent", { fg = c.type })
  hl("BlinkCmpKindOperator", { fg = c.operator, bold = true })
  hl("BlinkCmpKindTypeParameter", { fg = c.template, italic = true })
  
  -- C++ specific kinds
  hl("BlinkCmpKindNamespace", { fg = c.namespace_scope })
  hl("BlinkCmpKindTemplate", { fg = c.template })
  hl("BlinkCmpKindMacro", { fg = c.macro })
  hl("BlinkCmpKindConcept", { fg = c.concept, bold = true })
  
  -- Documentation window
  hl("BlinkCmpDoc", { fg = c.fg, bg = c.bg_alt })
  hl("BlinkCmpDocBorder", { fg = c.border, bg = c.bg_alt })
  hl("BlinkCmpDocCursorLine", { bg = c.cursor_line })
  
  -- Signature help
  hl("BlinkCmpSignatureHelp", { fg = c.fg, bg = c.bg_alt })
  hl("BlinkCmpSignatureHelpBorder", { fg = c.border, bg = c.bg_alt })
  hl("BlinkCmpSignatureHelpActiveParameter", { fg = c.function_name, bold = true })
  
  -- Source indicators
  hl("BlinkCmpSource", { fg = c.fg_dim, italic = true })
  hl("BlinkCmpSourceLSP", { fg = c.info })
  hl("BlinkCmpSourceSnippet", { fg = c.string })
  hl("BlinkCmpSourceBuffer", { fg = c.identifier })
  hl("BlinkCmpSourcePath", { fg = c.namespace_scope })
  
  -- Scrollbar
  hl("BlinkCmpScrollbar", { bg = c.bg_highlight })
  hl("BlinkCmpScrollbarThumb", { bg = c.fg_dim })
  
  -- Label and details
  hl("BlinkCmpLabel", { fg = c.fg })
  hl("BlinkCmpLabelDetail", { fg = c.fg_dim, italic = true })
  hl("BlinkCmpLabelDescription", { fg = c.comment, italic = true })
  hl("BlinkCmpLabelMatch", { fg = c.match, bold = true })
  
  -- Ghost text (preview)
  hl("BlinkCmpGhostText", { fg = c.fg_dim, italic = true })
end

return M