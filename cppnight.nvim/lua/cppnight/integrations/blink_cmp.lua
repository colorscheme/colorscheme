-- lua/cppnight/integrations/blink_cmp.lua
-- Integration with blink.cmp

local M = {}
local palette = require('cppnight.palette').colors

-- Apply highlight group with optional styles
local function hl(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

M.setup = function()
  -- Completion menu
  hl("BlinkCmpMenu", { fg = palette.fg, bg = palette.menu_bg })
  hl("BlinkCmpMenuBorder", { fg = palette.border, bg = palette.menu_bg })
  hl("BlinkCmpMenuSelection", { fg = palette.fg, bg = palette.menu_sel, bold = true })
  
  -- Scrollbar
  hl("BlinkCmpScrollBarThumb", { bg = palette.fg_dark })
  hl("BlinkCmpScrollBarGutter", { bg = palette.bg_highlight })
  
  -- Label (the main text of completion items)
  hl("BlinkCmpLabel", { fg = palette.fg })
  hl("BlinkCmpLabelDeprecated", { fg = palette.fg_dark, strikethrough = true })
  hl("BlinkCmpLabelMatch", { fg = palette.search, bold = true })
  hl("BlinkCmpLabelDetail", { fg = palette.fg_alt, italic = true })
  hl("BlinkCmpLabelDescription", { fg = palette.comment, italic = true })
  
  -- Kind icons and text (completion item types)
  hl("BlinkCmpKind", { fg = palette.func })
  hl("BlinkCmpKindText", { fg = palette.string })
  hl("BlinkCmpKindMethod", { fg = palette.func })
  hl("BlinkCmpKindFunction", { fg = palette.func })
  hl("BlinkCmpKindConstructor", { fg = palette.func, bold = true })
  hl("BlinkCmpKindField", { fg = palette.identifier })
  hl("BlinkCmpKindVariable", { fg = palette.identifier })
  hl("BlinkCmpKindClass", { fg = palette.type, bold = true })
  hl("BlinkCmpKindInterface", { fg = palette.type })
  hl("BlinkCmpKindModule", { fg = palette.namespace })
  hl("BlinkCmpKindProperty", { fg = palette.identifier })
  hl("BlinkCmpKindUnit", { fg = palette.constant })
  hl("BlinkCmpKindValue", { fg = palette.constant })
  hl("BlinkCmpKindEnum", { fg = palette.type })
  hl("BlinkCmpKindKeyword", { fg = palette.keyword })
  hl("BlinkCmpKindSnippet", { fg = palette.template })
  hl("BlinkCmpKindColor", { fg = palette.string })
  hl("BlinkCmpKindFile", { fg = palette.func })
  hl("BlinkCmpKindReference", { fg = palette.func })
  hl("BlinkCmpKindFolder", { fg = palette.namespace })
  hl("BlinkCmpKindEnumMember", { fg = palette.constant })
  hl("BlinkCmpKindConstant", { fg = palette.constant })
  hl("BlinkCmpKindStruct", { fg = palette.type, bold = true })
  hl("BlinkCmpKindEvent", { fg = palette.func })
  hl("BlinkCmpKindOperator", { fg = palette.operator })
  hl("BlinkCmpKindTypeParameter", { fg = palette.template })
  
  -- C++ specific kinds
  hl("BlinkCmpKindMacro", { fg = palette.macro })
  hl("BlinkCmpKindNamespace", { fg = palette.namespace })
  hl("BlinkCmpKindTemplate", { fg = palette.template })
  hl("BlinkCmpKindConcept", { fg = palette.concept })
  hl("BlinkCmpKindUnion", { fg = palette.type })
  hl("BlinkCmpKindTypeAlias", { fg = palette.type })
  
  -- Source indicators (where completion comes from)
  hl("BlinkCmpSource", { fg = palette.comment, italic = true })
  hl("BlinkCmpSourceLSP", { fg = palette.info })
  hl("BlinkCmpSourcePath", { fg = palette.namespace })
  hl("BlinkCmpSourceSnippets", { fg = palette.template })
  hl("BlinkCmpSourceBuffer", { fg = palette.fg_alt })
  hl("BlinkCmpSourceCmdline", { fg = palette.warning })
  hl("BlinkCmpSourceCmdlineHistory", { fg = palette.fg_dark })
  hl("BlinkCmpSourceNvimLua", { fg = palette.func })
  hl("BlinkCmpSourceTreesitter", { fg = palette.namespace })
  
  -- Documentation window
  hl("BlinkCmpDoc", { fg = palette.fg, bg = palette.bg_alt })
  hl("BlinkCmpDocBorder", { fg = palette.border, bg = palette.bg_alt })
  hl("BlinkCmpDocSeparator", { fg = palette.border })
  hl("BlinkCmpDocCursorLine", { bg = palette.cursor_line })
  
  -- Signature help
  hl("BlinkCmpSignatureHelp", { fg = palette.fg, bg = palette.menu_bg })
  hl("BlinkCmpSignatureHelpBorder", { fg = palette.border, bg = palette.menu_bg })
  hl("BlinkCmpSignatureHelpActiveParameter", { fg = palette.func, bold = true, underline = true })
  
  -- Ghost text (inline suggestions)
  hl("BlinkCmpGhostText", { fg = palette.fg_dark, italic = true })
  
  -- Fuzzy matching highlights
  hl("BlinkCmpFuzzyMatch", { fg = palette.search, bold = true })
  hl("BlinkCmpFuzzyMatchHighlight", { fg = palette.inc_search, bold = true })
  
  -- Item details and extra info
  hl("BlinkCmpItemAbbr", { fg = palette.fg })
  hl("BlinkCmpItemAbbrDeprecated", { fg = palette.fg_dark, strikethrough = true })
  hl("BlinkCmpItemAbbrMatch", { fg = palette.search, bold = true })
  hl("BlinkCmpItemAbbrMatchFuzzy", { fg = palette.search })
  hl("BlinkCmpItemKind", { fg = palette.func })
  hl("BlinkCmpItemMenu", { fg = palette.comment, italic = true })
  
  -- Preview window (for showing completion item details)
  hl("BlinkCmpPreview", { fg = palette.fg, bg = palette.bg_alt })
  hl("BlinkCmpPreviewBorder", { fg = palette.border, bg = palette.bg_alt })
  hl("BlinkCmpPreviewTitle", { fg = palette.func, bold = true })
  
  -- Error states
  hl("BlinkCmpError", { fg = palette.error })
  hl("BlinkCmpWarning", { fg = palette.warning })
  
  -- Loading and progress indicators
  hl("BlinkCmpLoading", { fg = palette.cursor })
  hl("BlinkCmpProgress", { fg = palette.cursor })
  
  -- Custom highlights for different completion contexts
  hl("BlinkCmpFunction", { fg = palette.func })
  hl("BlinkCmpMethod", { fg = palette.func })
  hl("BlinkCmpVariable", { fg = palette.identifier })
  hl("BlinkCmpKeyword", { fg = palette.keyword })
  hl("BlinkCmpType", { fg = palette.type })
  hl("BlinkCmpConstant", { fg = palette.constant })
  hl("BlinkCmpMacro", { fg = palette.macro })
  hl("BlinkCmpNamespace", { fg = palette.namespace })
  hl("BlinkCmpTemplate", { fg = palette.template })
  
  -- LSP-specific completion highlights
  hl("BlinkCmpLspSymbol", { fg = palette.func })
  hl("BlinkCmpLspType", { fg = palette.type })
  hl("BlinkCmpLspKeyword", { fg = palette.keyword })
  hl("BlinkCmpLspSnippet", { fg = palette.template })
  hl("BlinkCmpLspOperator", { fg = palette.operator })
end

return M