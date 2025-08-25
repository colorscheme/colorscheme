local M = {}

function M.get(p, opts)
  return {
    -- Diagnostics
    DiagnosticError = { fg = p.error },
    DiagnosticWarn = { fg = p.warn },
    DiagnosticInfo = { fg = p.info },
    DiagnosticHint = { fg = p.hint },

    DiagnosticVirtualTextError = { fg = p.error },
    DiagnosticVirtualTextWarn = { fg = p.warn },
    DiagnosticVirtualTextInfo = { fg = p.info },
    DiagnosticVirtualTextHint = { fg = p.hint },

    DiagnosticUnderlineError = { undercurl = true, sp = p.error },
    DiagnosticUnderlineWarn = { undercurl = true, sp = p.warn },
    DiagnosticUnderlineInfo = { undercurl = true, sp = p.info },
    DiagnosticUnderlineHint = { undercurl = true, sp = p.hint },

    LspReferenceText = { bg = p.bg_visual },
    LspReferenceRead = { bg = p.bg_visual },
    LspReferenceWrite = { bg = p.bg_visual },

    -- Semantic tokens
    ["@lsp.type.class"] = { link = "Type" },
    ["@lsp.type.struct"] = { link = "Type" },
    ["@lsp.type.enum"] = { link = "Type" },
    ["@lsp.type.type"] = { link = "Type" },
    ["@lsp.type.typeParameter"] = { link = "@type.parameter" },

    ["@lsp.type.function"] = { link = "Function" },
    ["@lsp.type.method"] = { link = "@function.method" },
    ["@lsp.type.macro"] = { link = "Macro" },
    ["@lsp.type.enumMember"] = { link = "Constant" },
    ["@lsp.type.variable"] = { link = "Identifier" },
    ["@lsp.type.parameter"] = { link = "@variable.parameter" },
    ["@lsp.type.property"] = { link = "Identifier" },
    ["@lsp.type.namespace"] = { link = "@namespace" },
  }
end

return M

