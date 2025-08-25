local M = {}

function M.get(p, opts)
  local bold_names = opts.bold_names == true

  return {
    -- Base syntax
    Keyword = { fg = p.purple },
    Conditional = { fg = p.purple },
    Repeat = { fg = p.purple },
    Label = { fg = p.purple },
    Operator = { fg = p.fg },
    Exception = { fg = p.purple },

    Type = { fg = p.teal },
    StorageClass = { fg = p.purple },
    Structure = { fg = p.teal },
    Typedef = { fg = p.teal },

    Function = { fg = p.blue, bold = bold_names },
    Identifier = { fg = p.fg },

    Constant = { fg = p.orange },
    String = { fg = p.green },
    Character = { fg = p.green },
    Number = { fg = p.orange },
    Boolean = { fg = p.orange },
    Float = { fg = p.orange },

    PreProc = { fg = p.yellow },
    Include = { fg = p.yellow },
    Define = { fg = p.orange },
    Macro = { fg = p.orange },
    PreCondit = { fg = p.yellow },

    Special = { fg = p.cyan },
    SpecialChar = { fg = p.cyan },
    Tag = { fg = p.blue },
    Delimiter = { fg = p.fg },
    SpecialComment = { fg = p.comment },
    Debug = { fg = p.red },
  }
end

return M

