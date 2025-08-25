-- CppNight integration for trouble.nvim

local M = {}
local palette = require('cppnight.palette').colors

M.setup = function()
  local highlights = {
    -- Trouble window background
    TroubleNormal = { fg = palette.fg, bg = palette.bg },
    TroubleNormalNC = { fg = palette.fg_alt, bg = palette.bg },
    
    -- Text and content
    TroubleText = { fg = palette.fg },
    TroubleTextError = { fg = palette.error },
    TroubleTextWarning = { fg = palette.warning },
    TroubleTextInformation = { fg = palette.info },
    TroubleTextHint = { fg = palette.hint },
    
    -- Icons
    TroubleError = { fg = palette.error },
    TroubleWarning = { fg = palette.warning },
    TroubleInformation = { fg = palette.info },
    TroubleHint = { fg = palette.hint },
    
    -- Signs in sign column
    TroubleSignError = { fg = palette.error, bg = palette.bg },
    TroubleSignWarning = { fg = palette.warning, bg = palette.bg },
    TroubleSignInformation = { fg = palette.info, bg = palette.bg },
    TroubleSignHint = { fg = palette.hint, bg = palette.bg },
    TroubleSignOther = { fg = palette.fg_dark, bg = palette.bg },
    
    -- File names and locations
    TroubleFile = { fg = palette.type, bold = true },
    TroubleDirectory = { fg = palette.namespace_name },
    TroubleLocation = { fg = palette.fg_alt },
    TroublePos = { fg = palette.number },
    
    -- Code preview
    TroubleCode = { fg = palette.fg_alt },
    
    -- Count badges
    TroubleCount = { fg = palette.bg, bg = palette.function_name, bold = true },
    
    -- Indent guides
    TroubleIndent = { fg = palette.fg_dark },
    
    -- Fold icons
    TroubleFoldIcon = { fg = palette.fg_dark },
    
    -- Source information
    TroubleSource = { fg = palette.comment, italic = true },
    
    -- Line numbers
    TroubleLineNumber = { fg = palette.number },
    
    -- Preview highlights
    TroublePreview = { bg = palette.bg_highlight },
    
    -- Selection
    TroubleSelected = { bg = palette.selection },
    
    -- Separators
    TroubleSeparator = { fg = palette.fg_dark },
    
    -- Quick fix list specific
    TroubleQfLineNr = { fg = palette.number },
    TroubleQfFileName = { fg = palette.type },
    
    -- Location list specific  
    TroubleLocListLineNr = { fg = palette.number },
    TroubleLocListFileName = { fg = palette.type },
    
    -- LSP specific highlights
    TroubleLspKind = { fg = palette.type },
    TroubleLspSymbol = { fg = palette.function_name },
    TroubleLspDetail = { fg = palette.fg_alt, italic = true },
    
    -- TODO/FIXME/etc comments
    TroubleTodo = { fg = palette.warning, bold = true },
    TroubleFixme = { fg = palette.error, bold = true },
    TroubleNote = { fg = palette.info, bold = true },
    TroubleHack = { fg = palette.warning, bold = true },
    TroublePerf = { fg = palette.hint, bold = true },
    TroubleTest = { fg = palette.function_name, bold = true },
  }
  
  -- Apply all highlights
  for group, opts in pairs(highlights) do
    vim.api.nvim_set_hl(0, group, opts)
  end
end

return M