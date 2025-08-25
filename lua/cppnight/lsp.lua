-- CppNight LSP Highlights
-- LSP semantic highlighting and diagnostic colors

local M = {}
local palette = require('cppnight.palette').colors

M.setup = function()
  local highlights = {
    -- LSP Diagnostic highlights
    DiagnosticError = { fg = palette.error },
    DiagnosticWarn = { fg = palette.warning },
    DiagnosticInfo = { fg = palette.info },
    DiagnosticHint = { fg = palette.hint },
    DiagnosticOk = { fg = palette.git_add },
    
    -- LSP Diagnostic underlines
    DiagnosticUnderlineError = { undercurl = true, sp = palette.error },
    DiagnosticUnderlineWarn = { undercurl = true, sp = palette.warning },
    DiagnosticUnderlineInfo = { undercurl = true, sp = palette.info },
    DiagnosticUnderlineHint = { undercurl = true, sp = palette.hint },
    DiagnosticUnderlineOk = { undercurl = true, sp = palette.git_add },
    
    -- LSP Diagnostic virtual text
    DiagnosticVirtualTextError = { fg = palette.error, italic = true },
    DiagnosticVirtualTextWarn = { fg = palette.warning, italic = true },
    DiagnosticVirtualTextInfo = { fg = palette.info, italic = true },
    DiagnosticVirtualTextHint = { fg = palette.hint, italic = true },
    DiagnosticVirtualTextOk = { fg = palette.git_add, italic = true },
    
    -- LSP Diagnostic signs
    DiagnosticSignError = { fg = palette.error, bg = palette.bg },
    DiagnosticSignWarn = { fg = palette.warning, bg = palette.bg },
    DiagnosticSignInfo = { fg = palette.info, bg = palette.bg },
    DiagnosticSignHint = { fg = palette.hint, bg = palette.bg },
    DiagnosticSignOk = { fg = palette.git_add, bg = palette.bg },
    
    -- LSP Floating window diagnostics
    DiagnosticFloatingError = { fg = palette.error },
    DiagnosticFloatingWarn = { fg = palette.warning },
    DiagnosticFloatingInfo = { fg = palette.info },
    DiagnosticFloatingHint = { fg = palette.hint },
    DiagnosticFloatingOk = { fg = palette.git_add },
    
    -- LSP Semantic token highlights for C++
    ["@lsp.type.class.cpp"] = { fg = palette.semantic_class },
    ["@lsp.type.struct.cpp"] = { fg = palette.semantic_struct },
    ["@lsp.type.interface.cpp"] = { fg = palette.semantic_interface },
    ["@lsp.type.enum.cpp"] = { fg = palette.semantic_enum },
    ["@lsp.type.enumMember.cpp"] = { fg = palette.semantic_enum_member },
    ["@lsp.type.type.cpp"] = { fg = palette.type },
    ["@lsp.type.typeParameter.cpp"] = { fg = palette.template },
    ["@lsp.type.parameter.cpp"] = { fg = palette.semantic_parameter },
    ["@lsp.type.variable.cpp"] = { fg = palette.identifier },
    ["@lsp.type.property.cpp"] = { fg = palette.semantic_property },
    ["@lsp.type.field.cpp"] = { fg = palette.semantic_property },
    ["@lsp.type.function.cpp"] = { fg = palette.function_name },
    ["@lsp.type.method.cpp"] = { fg = palette.semantic_method },
    ["@lsp.type.macro.cpp"] = { fg = palette.macro },
    ["@lsp.type.keyword.cpp"] = { fg = palette.keyword },
    ["@lsp.type.comment.cpp"] = { fg = palette.comment },
    ["@lsp.type.string.cpp"] = { fg = palette.string },
    ["@lsp.type.number.cpp"] = { fg = palette.number },
    ["@lsp.type.regexp.cpp"] = { fg = palette.string },
    ["@lsp.type.operator.cpp"] = { fg = palette.operator },
    ["@lsp.type.decorator.cpp"] = { fg = palette.attribute },
    ["@lsp.type.namespace.cpp"] = { fg = palette.namespace_name },
    ["@lsp.type.concept.cpp"] = { fg = palette.concept },
    
    -- LSP Semantic token modifiers
    ["@lsp.mod.declaration.cpp"] = { fg = palette.type },
    ["@lsp.mod.definition.cpp"] = { fg = palette.function_name },
    ["@lsp.mod.readonly.cpp"] = { fg = palette.semantic_readonly },
    ["@lsp.mod.static.cpp"] = { fg = palette.semantic_static },
    ["@lsp.mod.deprecated.cpp"] = { fg = palette.fg_dark, strikethrough = true },
    ["@lsp.mod.abstract.cpp"] = { italic = true },
    ["@lsp.mod.async.cpp"] = { fg = palette.coroutine },
    ["@lsp.mod.modification.cpp"] = { fg = palette.warning },
    ["@lsp.mod.documentation.cpp"] = { fg = palette.comment_doc },
    ["@lsp.mod.defaultLibrary.cpp"] = { fg = palette.constant },
    
    -- LSP type modifiers combined
    ["@lsp.typemod.class.defaultLibrary.cpp"] = { fg = palette.type },
    ["@lsp.typemod.struct.defaultLibrary.cpp"] = { fg = palette.type },
    ["@lsp.typemod.enum.defaultLibrary.cpp"] = { fg = palette.type },
    ["@lsp.typemod.function.defaultLibrary.cpp"] = { fg = palette.function_name },
    ["@lsp.typemod.method.defaultLibrary.cpp"] = { fg = palette.semantic_method },
    ["@lsp.typemod.variable.defaultLibrary.cpp"] = { fg = palette.constant },
    ["@lsp.typemod.variable.readonly.cpp"] = { fg = palette.semantic_readonly },
    ["@lsp.typemod.variable.static.cpp"] = { fg = palette.semantic_static },
    ["@lsp.typemod.property.readonly.cpp"] = { fg = palette.semantic_readonly },
    ["@lsp.typemod.parameter.readonly.cpp"] = { fg = palette.semantic_readonly },
    ["@lsp.typemod.function.deprecated.cpp"] = { fg = palette.function_name, strikethrough = true },
    ["@lsp.typemod.method.deprecated.cpp"] = { fg = palette.semantic_method, strikethrough = true },
    ["@lsp.typemod.class.deprecated.cpp"] = { fg = palette.semantic_class, strikethrough = true },
    
    -- LSP Code lens
    LspCodeLens = { fg = palette.comment, italic = true },
    LspCodeLensSeparator = { fg = palette.fg_dark },
    
    -- LSP Signature help
    LspSignatureActiveParameter = { fg = palette.warning, bold = true },
    
    -- LSP Hover
    LspHover = { fg = palette.fg, bg = palette.bg_alt },
    
    -- LSP Reference highlighting
    LspReferenceText = { bg = palette.bg_highlight },
    LspReferenceRead = { bg = palette.bg_highlight },
    LspReferenceWrite = { bg = palette.selection },
    
    -- LSP Document highlights
    LspDocumentHighlight = { bg = palette.bg_highlight },
    LspDocumentHighlightText = { bg = palette.bg_highlight },
    LspDocumentHighlightRead = { bg = palette.bg_highlight },
    LspDocumentHighlightWrite = { bg = palette.selection },
    
    -- LSP Inlay hints
    LspInlayHint = { fg = palette.fg_dark, italic = true },
    
    -- C++ specific LSP semantic tokens
    ["@lsp.type.cppKeyword"] = { fg = palette.keyword },
    ["@lsp.type.cppPrimitive"] = { fg = palette.type },
    ["@lsp.type.cppClass"] = { fg = palette.semantic_class },
    ["@lsp.type.cppStruct"] = { fg = palette.semantic_struct },
    ["@lsp.type.cppEnum"] = { fg = palette.semantic_enum },
    ["@lsp.type.cppEnumConstant"] = { fg = palette.semantic_enum_member },
    ["@lsp.type.cppFunction"] = { fg = palette.function_name },
    ["@lsp.type.cppMethod"] = { fg = palette.semantic_method },
    ["@lsp.type.cppVariable"] = { fg = palette.identifier },
    ["@lsp.type.cppField"] = { fg = palette.semantic_property },
    ["@lsp.type.cppNamespace"] = { fg = palette.namespace_name },
    ["@lsp.type.cppTypeAlias"] = { fg = palette.type },
    ["@lsp.type.cppTemplate"] = { fg = palette.template },
    ["@lsp.type.cppTemplateParameter"] = { fg = palette.template },
    ["@lsp.type.cppConcept"] = { fg = palette.concept },
    ["@lsp.type.cppMacro"] = { fg = palette.macro },
    ["@lsp.type.cppLabel"] = { fg = palette.keyword },
    ["@lsp.type.cppParameter"] = { fg = palette.semantic_parameter },
    ["@lsp.type.cppProperty"] = { fg = palette.semantic_property },
    
    -- Error lens (if supported)
    ErrorLens = { fg = palette.error, italic = true },
    ErrorLensError = { fg = palette.error, italic = true },
    ErrorLensWarning = { fg = palette.warning, italic = true },
    ErrorLensInfo = { fg = palette.info, italic = true },
    ErrorLensHint = { fg = palette.hint, italic = true },
  }
  
  -- Apply all LSP highlights
  for group, opts in pairs(highlights) do
    vim.api.nvim_set_hl(0, group, opts)
  end
end

return M