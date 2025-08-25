local M = {}

function M.get(palette, config, utils)
  local bg = config.transparent_background and "NONE" or palette.bg
  
  return {
    -- Base editor groups
    Normal = { fg = palette.fg, bg = bg },
    NormalFloat = { fg = palette.fg, bg = palette.bg_float },
    NormalNC = { fg = palette.fg, bg = bg },
    
    -- Cursor and selection
    Cursor = { fg = palette.bg, bg = palette.cursor },
    lCursor = { link = "Cursor" },
    CursorIM = { link = "Cursor" },
    CursorLine = { bg = palette.cursor_line },
    CursorColumn = { link = "CursorLine" },
    Visual = { bg = palette.selection },
    VisualNOS = { link = "Visual" },
    
    -- Line numbers
    LineNr = { fg = palette.line_number },
    CursorLineNr = { fg = palette.fg, bold = true },
    
    -- Status line
    StatusLine = { fg = palette.fg, bg = palette.bg_statusline },
    StatusLineNC = { fg = palette.fg_muted, bg = palette.bg_statusline },
    StatusLineTerm = { link = "StatusLine" },
    StatusLineTermNC = { link = "StatusLineNC" },
    
    -- Windows and borders
    WinBar = { fg = palette.fg, bg = bg },
    WinBarNC = { fg = palette.fg_muted, bg = bg },
    WinSeparator = { fg = palette.border, bg = bg },
    VertSplit = { fg = palette.border, bg = bg },
    
    -- Folding
    Folded = { fg = palette.fg_muted, bg = palette.bg_alt },
    FoldColumn = { fg = palette.line_number, bg = bg },
    
    -- Search and replace
    Search = { fg = palette.bg, bg = palette.function_name },
    IncSearch = { fg = palette.bg, bg = palette.warning },
    Substitute = { fg = palette.bg, bg = palette.error },
    
    -- Messages
    ModeMsg = { fg = palette.fg },
    MoreMsg = { fg = palette.success },
    ErrorMsg = { fg = palette.error, bold = true },
    WarningMsg = { fg = palette.warning },
    Question = { fg = palette.info },
    
    -- Popup menu
    Pmenu = { fg = palette.fg, bg = palette.bg_popup },
    PmenuSel = { fg = palette.bg, bg = palette.function_name },
    PmenuSbar = { bg = palette.bg_alt },
    PmenuThumb = { bg = palette.fg_dim },
    
    -- Quickfix
    QuickFixLine = { fg = palette.function_name, bold = true },
    qfLineNr = { fg = palette.type },
    qfFileName = { fg = palette.function_name },
    
    -- Signs
    SignColumn = { fg = palette.fg, bg = bg },
    
    -- Conceal
    Conceal = { fg = palette.fg_muted },
    
    -- Spell
    SpellBad = { sp = palette.error, undercurl = true },
    SpellCap = { sp = palette.warning, undercurl = true },
    SpellLocal = { sp = palette.info, undercurl = true },
    SpellRare = { sp = palette.success, undercurl = true },
    
    -- Diff
    DiffAdd = { bg = utils.blend(palette.diff_add, palette.bg, 0.2) },
    DiffChange = { bg = utils.blend(palette.diff_change, palette.bg, 0.2) },
    DiffDelete = { bg = utils.blend(palette.diff_delete, palette.bg, 0.2) },
    DiffText = { bg = utils.blend(palette.diff_change, palette.bg, 0.3) },
    
    -- End of buffer
    EndOfBuffer = { fg = palette.bg_alt },
    
    -- Non-text
    NonText = { fg = palette.fg_dim },
    SpecialKey = { fg = palette.fg_dim },
    
    -- Whitespace
    Whitespace = { fg = palette.fg_dim },
    
    -- Wild menu
    WildMenu = { fg = palette.bg, bg = palette.function_name },
    
    -- Tab line
    TabLine = { fg = palette.fg_muted, bg = palette.bg_alt },
    TabLineFill = { bg = palette.bg_alt },
    TabLineSel = { fg = palette.fg, bg = palette.bg, bold = true },
    
    -- Title
    Title = { fg = palette.function_name, bold = true },
    
    -- Directory
    Directory = { fg = palette.function_name },
    
    -- Match parenthesis
    MatchParen = { fg = palette.error, bg = palette.bg_alt, bold = true },
    
    -- Color column
    ColorColumn = { bg = palette.bg_alt },
    
    -- Health check
    healthError = { fg = palette.error },
    healthSuccess = { fg = palette.success },
    healthWarning = { fg = palette.warning },
    
    -- Float border
    FloatBorder = { fg = palette.border, bg = palette.bg_float },
    
    -- Redraw debug
    RedrawDebugNormal = { link = "Normal" },
    RedrawDebugClear = { bg = palette.warning },
    RedrawDebugComposed = { bg = palette.success },
    RedrawDebugRecompose = { bg = palette.error },
  }
end

return M