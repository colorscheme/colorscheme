-- lua/cppnight/lsp.lua
-- LSP highlight groups for enhanced C++ development experience

local M = {}
local palette = require('cppnight.palette').colors

-- Apply highlight group with optional styles
local function hl(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

M.setup = function()
  -- LSP Diagnostic highlights
  hl("DiagnosticError", { fg = palette.error })
  hl("DiagnosticWarn", { fg = palette.warning })
  hl("DiagnosticInfo", { fg = palette.info })
  hl("DiagnosticHint", { fg = palette.hint })
  hl("DiagnosticOk", { fg = palette.git_add })
  
  -- Diagnostic virtual text
  hl("DiagnosticVirtualTextError", { fg = palette.error, italic = true })
  hl("DiagnosticVirtualTextWarn", { fg = palette.warning, italic = true })
  hl("DiagnosticVirtualTextInfo", { fg = palette.info, italic = true })
  hl("DiagnosticVirtualTextHint", { fg = palette.hint, italic = true })
  hl("DiagnosticVirtualTextOk", { fg = palette.git_add, italic = true })
  
  -- Diagnostic underlines
  hl("DiagnosticUnderlineError", { undercurl = true, sp = palette.error })
  hl("DiagnosticUnderlineWarn", { undercurl = true, sp = palette.warning })
  hl("DiagnosticUnderlineInfo", { undercurl = true, sp = palette.info })
  hl("DiagnosticUnderlineHint", { undercurl = true, sp = palette.hint })
  hl("DiagnosticUnderlineOk", { undercurl = true, sp = palette.git_add })
  
  -- Diagnostic sign column
  hl("DiagnosticSignError", { fg = palette.error })
  hl("DiagnosticSignWarn", { fg = palette.warning })
  hl("DiagnosticSignInfo", { fg = palette.info })
  hl("DiagnosticSignHint", { fg = palette.hint })
  hl("DiagnosticSignOk", { fg = palette.git_add })
  
  -- Floating window diagnostics
  hl("DiagnosticFloatingError", { fg = palette.error })
  hl("DiagnosticFloatingWarn", { fg = palette.warning })
  hl("DiagnosticFloatingInfo", { fg = palette.info })
  hl("DiagnosticFloatingHint", { fg = palette.hint })
  hl("DiagnosticFloatingOk", { fg = palette.git_add })
  
  -- LSP References highlighting
  hl("LspReferenceText", { bg = palette.bg_highlight })
  hl("LspReferenceRead", { bg = palette.bg_highlight })
  hl("LspReferenceWrite", { bg = palette.bg_highlight, underline = true })
  
  -- LSP Code lens
  hl("LspCodeLens", { fg = palette.fg_dark, italic = true })
  hl("LspCodeLensSeparator", { fg = palette.fg_dark })
  
  -- LSP Signature help
  hl("LspSignatureActiveParameter", { fg = palette.func, bold = true, underline = true })
  
  -- LSP Semantic tokens (more specific than treesitter)
  -- These provide more accurate highlighting based on semantic analysis
  
  -- Variables and parameters
  hl("@lsp.type.variable.cpp", { fg = palette.identifier })
  hl("@lsp.type.parameter.cpp", { fg = palette.identifier, italic = true })
  hl("@lsp.type.property.cpp", { fg = palette.identifier })
  hl("@lsp.type.field.cpp", { fg = palette.identifier })
  hl("@lsp.type.enumMember.cpp", { fg = palette.constant })
  
  -- Functions and methods
  hl("@lsp.type.function.cpp", { fg = palette.func })
  hl("@lsp.type.method.cpp", { fg = palette.func })
  hl("@lsp.type.member.cpp", { fg = palette.func })
  
  -- Types and classes
  hl("@lsp.type.class.cpp", { fg = palette.type, bold = true })
  hl("@lsp.type.struct.cpp", { fg = palette.type, bold = true })
  hl("@lsp.type.interface.cpp", { fg = palette.type, bold = true })
  hl("@lsp.type.enum.cpp", { fg = palette.type, bold = true })
  hl("@lsp.type.union.cpp", { fg = palette.type, bold = true })
  hl("@lsp.type.typeParameter.cpp", { fg = palette.template })
  hl("@lsp.type.concept.cpp", { fg = palette.concept })
  
  -- Namespaces and modules
  hl("@lsp.type.namespace.cpp", { fg = palette.namespace })
  hl("@lsp.type.module.cpp", { fg = palette.namespace })
  
  -- Macros and preprocessor
  hl("@lsp.type.macro.cpp", { fg = palette.macro })
  hl("@lsp.type.comment.cpp", { fg = palette.comment })
  
  -- Keywords and operators
  hl("@lsp.type.keyword.cpp", { fg = palette.keyword })
  hl("@lsp.type.operator.cpp", { fg = palette.operator })
  
  -- Modifiers (semantic analysis can provide more accurate highlighting)
  hl("@lsp.mod.declaration.cpp", { bold = true })
  hl("@lsp.mod.definition.cpp", { bold = true })
  hl("@lsp.mod.readonly.cpp", { italic = true })
  hl("@lsp.mod.static.cpp", { underline = true })
  hl("@lsp.mod.abstract.cpp", { italic = true })
  hl("@lsp.mod.virtual.cpp", { italic = true })
  hl("@lsp.mod.deprecated.cpp", { strikethrough = true, fg = palette.fg_dark })
  hl("@lsp.mod.async.cpp", { italic = true })
  hl("@lsp.mod.modification.cpp", { underline = true })
  hl("@lsp.mod.documentation.cpp", { italic = true })
  hl("@lsp.mod.defaultLibrary.cpp", { bold = true })
  
  -- LSP-specific C++ semantic highlighting
  -- Template-related
  hl("@lsp.type.templateParameter.cpp", { fg = palette.template, italic = true })
  hl("@lsp.type.templateTypeParameter.cpp", { fg = palette.template })
  hl("@lsp.type.templateValueParameter.cpp", { fg = palette.template })
  
  -- Smart pointers and containers
  hl("@lsp.type.smartPointer.cpp", { fg = palette.type, bold = true })
  hl("@lsp.type.container.cpp", { fg = palette.type })
  hl("@lsp.type.iterator.cpp", { fg = palette.type })
  
  -- Function types
  hl("@lsp.type.functionPointer.cpp", { fg = palette.func, italic = true })
  hl("@lsp.type.lambdaExpression.cpp", { fg = palette.lambda })
  
  -- Memory management
  hl("@lsp.type.allocator.cpp", { fg = palette.operator })
  hl("@lsp.type.deleter.cpp", { fg = palette.operator })
  
  -- Exception types
  hl("@lsp.type.exception.cpp", { fg = palette.type, underline = true })
  
  -- Attributes
  hl("@lsp.type.attribute.cpp", { fg = palette.macro })
  
  -- Coroutine-related (C++20)
  hl("@lsp.type.coroutine.cpp", { fg = palette.coroutine })
  hl("@lsp.type.promise.cpp", { fg = palette.coroutine })
  hl("@lsp.type.task.cpp", { fg = palette.coroutine })
  
  -- Concepts (C++20)
  hl("@lsp.type.conceptCheck.cpp", { fg = palette.concept, underline = true })
  hl("@lsp.type.conceptDefinition.cpp", { fg = palette.concept, bold = true })
  
  -- Range-based constructs
  hl("@lsp.type.range.cpp", { fg = palette.type })
  hl("@lsp.type.view.cpp", { fg = palette.type })
  
  -- Inlay hints (for parameter names, type hints, etc.)
  hl("LspInlayHint", { fg = palette.fg_dark, italic = true, bg = palette.bg_alt })
  
  -- Progress indicators
  hl("LspProgressSpinner", { fg = palette.info })
  hl("LspProgressTitle", { fg = palette.fg_alt })
  hl("LspProgressMessage", { fg = palette.fg_dark })
  hl("LspProgressPercentage", { fg = palette.info })
  
  -- LSP-specific UI elements
  hl("LspFloatWinNormal", { fg = palette.fg, bg = palette.menu_bg })
  hl("LspFloatWinBorder", { fg = palette.border, bg = palette.menu_bg })
  
  -- Hover documentation
  hl("LspHover", { fg = palette.fg, bg = palette.menu_bg })
  hl("LspHoverBorder", { fg = palette.border })
  
  -- LSP document highlighting
  hl("LspDocumentHighlight", { bg = palette.bg_highlight })
  hl("LspDocumentHighlightText", { bg = palette.bg_highlight })
  hl("LspDocumentHighlightRead", { bg = palette.bg_highlight })
  hl("LspDocumentHighlightWrite", { bg = palette.bg_highlight, underline = true })
  
  -- Legacy LSP diagnostic highlights (for compatibility)
  hl("LspDiagnosticsDefaultError", { fg = palette.error })
  hl("LspDiagnosticsDefaultWarning", { fg = palette.warning })
  hl("LspDiagnosticsDefaultInformation", { fg = palette.info })
  hl("LspDiagnosticsDefaultHint", { fg = palette.hint })
  
  hl("LspDiagnosticsVirtualTextError", { fg = palette.error, italic = true })
  hl("LspDiagnosticsVirtualTextWarning", { fg = palette.warning, italic = true })
  hl("LspDiagnosticsVirtualTextInformation", { fg = palette.info, italic = true })
  hl("LspDiagnosticsVirtualTextHint", { fg = palette.hint, italic = true })
  
  hl("LspDiagnosticsUnderlineError", { undercurl = true, sp = palette.error })
  hl("LspDiagnosticsUnderlineWarning", { undercurl = true, sp = palette.warning })
  hl("LspDiagnosticsUnderlineInformation", { undercurl = true, sp = palette.info })
  hl("LspDiagnosticsUnderlineHint", { undercurl = true, sp = palette.hint })
  
  hl("LspDiagnosticsSignError", { fg = palette.error })
  hl("LspDiagnosticsSignWarning", { fg = palette.warning })
  hl("LspDiagnosticsSignInformation", { fg = palette.info })
  hl("LspDiagnosticsSignHint", { fg = palette.hint })
end

return M