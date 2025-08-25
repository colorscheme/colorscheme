local M = {}

function M.get(p, opts)
  local bold_names = opts.bold_names == true

  return {
    -- Generic Tree-sitter groups
    ["@comment"] = { fg = p.comment, italic = opts.italic_comments },
    ["@punctuation"] = { fg = p.fg },
    ["@punctuation.delimiter"] = { fg = p.fg },
    ["@punctuation.bracket"] = { fg = p.fg },
    ["@punctuation.special"] = { fg = p.cyan },

    ["@operator"] = { fg = p.fg },
    ["@keyword"] = { fg = p.purple },
    ["@keyword.function"] = { fg = p.purple },
    ["@keyword.return"] = { fg = p.purple },
    ["@keyword.operator"] = { fg = p.purple },
    ["@keyword.conditional"] = { fg = p.purple },
    ["@keyword.repeat"] = { fg = p.purple },
    ["@keyword.import"] = { fg = p.yellow },

    ["@type"] = { fg = p.teal },
    ["@type.builtin"] = { fg = p.teal },
    ["@type.qualifier"] = { fg = p.purple },
    ["@type.definition"] = { fg = p.teal },
    ["@type.parameter"] = { fg = p.cyan },

    ["@namespace"] = { fg = p.teal_bright },
    ["@variable"] = { fg = p.fg },
    ["@variable.builtin"] = { fg = p.yellow },
    ["@variable.parameter"] = { fg = p.fg },
    ["@constant"] = { fg = p.orange },
    ["@constant.builtin"] = { fg = p.orange },
    ["@constant.macro"] = { fg = p.orange_bright },
    ["@attribute"] = { fg = p.cyan },

    ["@function"] = { fg = p.blue, bold = bold_names },
    ["@function.method"] = { fg = p.blue, bold = bold_names },
    ["@function.call"] = { fg = p.blue },
    ["@function.method.call"] = { fg = p.blue },
    ["@constructor"] = { fg = p.blue },

    ["@string"] = { fg = p.green },
    ["@string.escape"] = { fg = p.cyan },
    ["@string.special"] = { fg = p.cyan },

    ["@number"] = { fg = p.orange },
    ["@float"] = { fg = p.orange },

    -- Preprocessor & macros
    ["@preproc"] = { fg = p.yellow },
    ["@include"] = { fg = p.yellow },
    ["@define"] = { fg = p.orange },

    -- C++-specific refinements
    ["@keyword.cpp"] = { fg = p.purple },
    ["@type.builtin.cpp"] = { fg = p.teal },
    ["@namespace.cpp"] = { fg = p.teal_bright },
    ["@type.qualifier.cpp"] = { fg = p.purple }, -- const, volatile, mutable
    ["@operator.cpp"] = { fg = p.fg },
    ["@template.cpp"] = { fg = p.cyan }, -- template keyword
    ["@type.parameter.cpp"] = { fg = p.cyan }, -- template parameters
    ["@label.cpp"] = { fg = p.purple },
  }
end

return M

