-- CppNight integration for blink.cmp

local M = {}
local palette = require('cppnight.palette').colors

M.setup = function()
  local highlights = {
    -- Completion menu
    BlinkCmpMenu = { fg = palette.fg, bg = palette.bg_alt },
    BlinkCmpMenuBorder = { fg = palette.fg_dark, bg = palette.bg_alt },
    BlinkCmpMenuSelection = { fg = palette.bg, bg = palette.function_name },
    BlinkCmpMenuScroll = { bg = palette.bg_highlight },
    
    -- Documentation window
    BlinkCmpDoc = { fg = palette.fg, bg = palette.bg_alt },
    BlinkCmpDocBorder = { fg = palette.fg_dark, bg = palette.bg_alt },
    BlinkCmpDocSeparator = { fg = palette.fg_dark },
    
    -- Signature help
    BlinkCmpSignatureHelp = { fg = palette.fg, bg = palette.bg_alt },
    BlinkCmpSignatureHelpBorder = { fg = palette.fg_dark, bg = palette.bg_alt },
    BlinkCmpSignatureHelpActiveParameter = { fg = palette.warning, bold = true },
    
    -- Kind icons and text for different completion item types
    BlinkCmpKind = { fg = palette.type },
    BlinkCmpKindText = { fg = palette.fg },
    BlinkCmpKindMethod = { fg = palette.semantic_method },
    BlinkCmpKindFunction = { fg = palette.function_name },
    BlinkCmpKindConstructor = { fg = palette.type },
    BlinkCmpKindField = { fg = palette.semantic_property },
    BlinkCmpKindVariable = { fg = palette.identifier },
    BlinkCmpKindClass = { fg = palette.semantic_class },
    BlinkCmpKindInterface = { fg = palette.semantic_interface },
    BlinkCmpKindModule = { fg = palette.namespace_name },
    BlinkCmpKindProperty = { fg = palette.semantic_property },
    BlinkCmpKindUnit = { fg = palette.number },
    BlinkCmpKindValue = { fg = palette.constant },
    BlinkCmpKindEnum = { fg = palette.semantic_enum },
    BlinkCmpKindKeyword = { fg = palette.keyword },
    BlinkCmpKindSnippet = { fg = palette.string },
    BlinkCmpKindColor = { fg = palette.constant },
    BlinkCmpKindFile = { fg = palette.type },
    BlinkCmpKindReference = { fg = palette.namespace_name },
    BlinkCmpKindFolder = { fg = palette.namespace_name },
    BlinkCmpKindEnumMember = { fg = palette.semantic_enum_member },
    BlinkCmpKindConstant = { fg = palette.constant },
    BlinkCmpKindStruct = { fg = palette.semantic_struct },
    BlinkCmpKindEvent = { fg = palette.warning },
    BlinkCmpKindOperator = { fg = palette.operator },
    BlinkCmpKindTypeParameter = { fg = palette.template },
    BlinkCmpKindConcept = { fg = palette.concept },
    BlinkCmpKindMacro = { fg = palette.macro },
    BlinkCmpKindNamespace = { fg = palette.namespace_name },
    
    -- Label and detail text
    BlinkCmpLabel = { fg = palette.fg },
    BlinkCmpLabelDeprecated = { fg = palette.fg_dark, strikethrough = true },
    BlinkCmpLabelMatch = { fg = palette.function_name, bold = true },
    BlinkCmpLabelDetail = { fg = palette.fg_alt, italic = true },
    BlinkCmpLabelDescription = { fg = palette.comment, italic = true },
    
    -- Source information
    BlinkCmpSource = { fg = palette.comment, italic = true },
    
    -- Ghost text (inline completion preview)
    BlinkCmpGhostText = { fg = palette.fg_dark, italic = true },
  }
  
  -- Apply all highlights
  for group, opts in pairs(highlights) do
    vim.api.nvim_set_hl(0, group, opts)
  end
end

return M