-- LSP and diagnostic highlights for cppforge colorscheme

local M = {}

function M.setup()
  local c = require("cppforge.palette").colors
  
  -- Helper function to set highlight groups
  local function hl(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end
  
  -- LSP diagnostics
  hl("DiagnosticError", { fg = c.error })
  hl("DiagnosticWarn", { fg = c.warning })
  hl("DiagnosticInfo", { fg = c.info })
  hl("DiagnosticHint", { fg = c.hint })
  hl("DiagnosticOk", { fg = c.git_add })
  
  -- LSP diagnostic signs
  hl("DiagnosticSignError", { fg = c.error, bg = c.bg })
  hl("DiagnosticSignWarn", { fg = c.warning, bg = c.bg })
  hl("DiagnosticSignInfo", { fg = c.info, bg = c.bg })
  hl("DiagnosticSignHint", { fg = c.hint, bg = c.bg })
  hl("DiagnosticSignOk", { fg = c.git_add, bg = c.bg })
  
  -- LSP diagnostic virtual text
  hl("DiagnosticVirtualTextError", { fg = c.error, bg = c.bg, italic = true })
  hl("DiagnosticVirtualTextWarn", { fg = c.warning, bg = c.bg, italic = true })
  hl("DiagnosticVirtualTextInfo", { fg = c.info, bg = c.bg, italic = true })
  hl("DiagnosticVirtualTextHint", { fg = c.hint, bg = c.bg, italic = true })
  hl("DiagnosticVirtualTextOk", { fg = c.git_add, bg = c.bg, italic = true })
  
  -- LSP diagnostic underlines
  hl("DiagnosticUnderlineError", { undercurl = true, sp = c.error })
  hl("DiagnosticUnderlineWarn", { undercurl = true, sp = c.warning })
  hl("DiagnosticUnderlineInfo", { undercurl = true, sp = c.info })
  hl("DiagnosticUnderlineHint", { undercurl = true, sp = c.hint })
  hl("DiagnosticUnderlineOk", { undercurl = true, sp = c.git_add })
  
  -- LSP floating windows
  hl("DiagnosticFloatingError", { fg = c.error, bg = c.bg_alt })
  hl("DiagnosticFloatingWarn", { fg = c.warning, bg = c.bg_alt })
  hl("DiagnosticFloatingInfo", { fg = c.info, bg = c.bg_alt })
  hl("DiagnosticFloatingHint", { fg = c.hint, bg = c.bg_alt })
  hl("DiagnosticFloatingOk", { fg = c.git_add, bg = c.bg_alt })
  
  -- LSP references
  hl("LspReferenceText", { bg = c.bg_highlight })
  hl("LspReferenceRead", { bg = c.bg_highlight })
  hl("LspReferenceWrite", { bg = c.bg_visual })
  
  -- LSP signature help
  hl("LspSignatureActiveParameter", { fg = c.function_name, bold = true })
  
  -- LSP code lens
  hl("LspCodeLens", { fg = c.fg_dim, italic = true })
  hl("LspCodeLensSeparator", { fg = c.fg_dim })
  
  -- LSP inlay hints
  hl("LspInlayHint", { fg = c.fg_dim, bg = c.bg_highlight, italic = true })
  
  -- LSP semantic token types
  hl("@lsp.type.class", { fg = c.type, bold = true })
  hl("@lsp.type.decorator", { fg = c.attribute })
  hl("@lsp.type.enum", { fg = c.type })
  hl("@lsp.type.enumMember", { fg = c.constant })
  hl("@lsp.type.function", { fg = c.function_name })
  hl("@lsp.type.interface", { fg = c.type, italic = true })
  hl("@lsp.type.macro", { fg = c.macro })
  hl("@lsp.type.method", { fg = c.function_name })
  hl("@lsp.type.namespace", { fg = c.namespace_scope })
  hl("@lsp.type.parameter", { fg = c.identifier, italic = true })
  hl("@lsp.type.property", { fg = c.identifier })
  hl("@lsp.type.struct", { fg = c.type, bold = true })
  hl("@lsp.type.type", { fg = c.type })
  hl("@lsp.type.typeParameter", { fg = c.template, italic = true })
  hl("@lsp.type.variable", { fg = c.identifier })
  
  -- C++ specific LSP semantic tokens
  hl("@lsp.type.concept.cpp", { fg = c.concept, bold = true })
  hl("@lsp.type.template.cpp", { fg = c.template })
  hl("@lsp.type.templateParameter.cpp", { fg = c.template, italic = true })
  hl("@lsp.type.operator.cpp", { fg = c.operator })
  hl("@lsp.type.lambda.cpp", { fg = c.lambda })
  
  -- LSP semantic token modifiers
  hl("@lsp.mod.defaultLibrary", { italic = true })
  hl("@lsp.mod.deprecated", { fg = c.fg_dim, strikethrough = true })
  hl("@lsp.mod.readonly", { italic = true })
  hl("@lsp.mod.static", { bold = true })
  hl("@lsp.mod.abstract", { italic = true })
  hl("@lsp.mod.virtual", { italic = true })
  
  -- LSP hover and completion documentation
  hl("LspHover", { fg = c.fg, bg = c.bg_alt })
  hl("LspHoverBorder", { fg = c.border, bg = c.bg_alt })
  
  -- LSP progress
  hl("LspProgressTitle", { fg = c.function_name, bold = true })
  hl("LspProgressMessage", { fg = c.fg })
  hl("LspProgressPercentage", { fg = c.info })
  hl("LspProgressSpinner", { fg = c.info })
  
  -- LSP document highlight
  hl("LspDocumentHighlight", { bg = c.bg_highlight })
  hl("LspDocumentHighlightText", { bg = c.bg_highlight })
  hl("LspDocumentHighlightRead", { bg = c.bg_highlight })
  hl("LspDocumentHighlightWrite", { bg = c.bg_visual })
  
  -- Legacy LSP diagnostics (for compatibility)
  hl("LspDiagnosticsDefaultError", { fg = c.error })
  hl("LspDiagnosticsDefaultWarning", { fg = c.warning })
  hl("LspDiagnosticsDefaultInformation", { fg = c.info })
  hl("LspDiagnosticsDefaultHint", { fg = c.hint })
  
  hl("LspDiagnosticsVirtualTextError", { fg = c.error, italic = true })
  hl("LspDiagnosticsVirtualTextWarning", { fg = c.warning, italic = true })
  hl("LspDiagnosticsVirtualTextInformation", { fg = c.info, italic = true })
  hl("LspDiagnosticsVirtualTextHint", { fg = c.hint, italic = true })
  
  hl("LspDiagnosticsUnderlineError", { undercurl = true, sp = c.error })
  hl("LspDiagnosticsUnderlineWarning", { undercurl = true, sp = c.warning })
  hl("LspDiagnosticsUnderlineInformation", { undercurl = true, sp = c.info })
  hl("LspDiagnosticsUnderlineHint", { undercurl = true, sp = c.hint })
  
  hl("LspDiagnosticsSignError", { fg = c.error, bg = c.bg })
  hl("LspDiagnosticsSignWarning", { fg = c.warning, bg = c.bg })
  hl("LspDiagnosticsSignInformation", { fg = c.info, bg = c.bg })
  hl("LspDiagnosticsSignHint", { fg = c.hint, bg = c.bg })
end

return M