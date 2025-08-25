local M = {}

function M.get(p, opts)
  local italic = opts.italic_comments and "italic" or nil

  return {
    -- Core UI
    Normal = { fg = p.fg, bg = p.bg },
    NormalNC = { fg = p.fg, bg = p.bg },
    NormalFloat = { fg = p.fg, bg = p.bg_float },
    FloatBorder = { fg = p.border, bg = p.bg_float },
    FloatTitle = { fg = p.blue, bg = p.bg_float, bold = true },
    ColorColumn = { bg = p.cursorline },
    CursorLine = { bg = p.cursorline },
    CursorColumn = { bg = p.cursorline },
    Visual = { bg = p.bg_visual },
    VisualNOS = { bg = p.bg_visual },
    LineNr = { fg = p.fg_muted },
    CursorLineNr = { fg = p.fg, bold = true },
    SignColumn = { bg = p.bg },
    FoldColumn = { fg = p.fg_muted, bg = p.bg },
    Folded = { fg = p.fg_muted, bg = p.bg_alt },
    VertSplit = { fg = p.border, bg = p.bg },
    WinSeparator = { fg = p.border },
    StatusLine = { fg = p.fg, bg = p.bg_alt },
    StatusLineNC = { fg = p.fg_muted, bg = p.bg_alt },
    TabLine = { fg = p.fg_muted, bg = p.bg_alt },
    TabLineSel = { fg = p.fg, bg = p.bg, bold = true },
    TabLineFill = { bg = p.bg_alt },

    Pmenu = { fg = p.fg, bg = p.bg_float },
    PmenuSel = { fg = p.fg, bg = p.bg_visual },
    PmenuSbar = { bg = p.bg_alt },
    PmenuThumb = { bg = p.border },

    Search = { fg = p.bg, bg = p.yellow },
    IncSearch = { fg = p.bg, bg = p.orange, bold = true },
    CurSearch = { fg = p.bg, bg = p.orange, bold = true },
    MatchParen = { fg = p.purple_bright, bold = true },

    Comment = { fg = p.comment, bg = p.none, italic = italic ~= nil },
    Todo = { fg = p.bg, bg = p.yellow, bold = true },
    Error = { fg = p.red, bold = true },
    WarningMsg = { fg = p.warn, bold = true },
    ErrorMsg = { fg = p.error, bold = true },
    Whitespace = { fg = p.fg_muted },
    NonText = { fg = p.fg_muted },

    Directory = { fg = p.blue },
    SpecialKey = { fg = p.teal },
    Title = { fg = p.blue, bold = true },
    Underlined = { fg = p.blue, underline = true },
  }
end

return M

