-- lua/cppnight/integrations/trouble.lua
-- Integration with trouble.nvim

local M = {}
local palette = require('cppnight.palette').colors

-- Apply highlight group with optional styles
local function hl(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

M.setup = function()
  -- Trouble window background and general styling
  hl("TroubleNormal", { fg = palette.fg, bg = palette.bg_alt })
  hl("TroubleNormalNC", { fg = palette.fg, bg = palette.bg_alt })
  
  -- Text styling in trouble window
  hl("TroubleText", { fg = palette.fg_alt })
  hl("TroubleCount", { fg = palette.cursor, bold = true })
  hl("TroublePreview", { bg = palette.bg_highlight })
  
  -- File and directory names
  hl("TroubleFile", { fg = palette.func, bold = true })
  hl("TroubleDirectory", { fg = palette.namespace })
  
  -- Line and column numbers
  hl("TroublePos", { fg = palette.fg_dark })
  hl("TroubleLocation", { fg = palette.fg_dark })
  
  -- Source and code context
  hl("TroubleSource", { fg = palette.comment, italic = true })
  hl("TroubleCode", { fg = palette.fg_alt })
  
  -- Indentation guides
  hl("TroubleIndent", { fg = palette.border })
  hl("TroubleFoldIcon", { fg = palette.fg_dark })
  
  -- Signs and icons
  hl("TroubleSignError", { fg = palette.error })
  hl("TroubleSignWarning", { fg = palette.warning })
  hl("TroubleSignInformation", { fg = palette.info })
  hl("TroubleSignHint", { fg = palette.hint })
  hl("TroubleSignOther", { fg = palette.fg_alt })
  
  -- Text highlights for different diagnostic levels
  hl("TroubleTextError", { fg = palette.error })
  hl("TroubleTextWarning", { fg = palette.warning })
  hl("TroubleTextInformation", { fg = palette.info })
  hl("TroubleTextHint", { fg = palette.hint })
  
  -- Specific error/warning styling
  hl("TroubleError", { fg = palette.error })
  hl("TroubleWarning", { fg = palette.warning })
  hl("TroubleInformation", { fg = palette.info })
  hl("TroubleHint", { fg = palette.hint })
  
  -- LSP and references
  hl("TroubleLspReferences", { fg = palette.func })
  hl("TroubleLspDefinition", { fg = palette.type, bold = true })
  hl("TroubleLspDeclaration", { fg = palette.type })
  hl("TroubleLspTypeDefinition", { fg = palette.type })
  hl("TroubleLspImplementation", { fg = palette.func })
  
  -- Quickfix and location list specific
  hl("TroubleQfLineNr", { fg = palette.fg_dark })
  hl("TroubleQfFileName", { fg = palette.func })
  hl("TroubleLocList", { fg = palette.fg_alt })
  
  -- Todo comments integration
  hl("TroubleTodo", { fg = palette.warning, bold = true })
  hl("TroubleNote", { fg = palette.info })
  hl("TroubleFixme", { fg = palette.error, bold = true })
  hl("TroubleHack", { fg = palette.template })
  hl("TroubleWarn", { fg = palette.warning })
  hl("TroublePerf", { fg = palette.hint })
  hl("TroubleTest", { fg = palette.namespace })
  
  -- Git integration (if using git-related trouble sources)
  hl("TroubleGitAdd", { fg = palette.git_add })
  hl("TroubleGitChange", { fg = palette.git_change })
  hl("TroubleGitDelete", { fg = palette.git_delete })
  
  -- Fold markers and expand/collapse indicators
  hl("TroubleFold", { fg = palette.fg_dark, bold = true })
  hl("TroubleExpanded", { fg = palette.cursor })
  hl("TroubleCollapsed", { fg = palette.fg_dark })
  
  -- Selection and cursor in trouble window
  hl("TroubleCursor", { bg = palette.cursor_line })
  hl("TroubleSelection", { bg = palette.selection })
  
  -- Borders and separators
  hl("TroubleBorder", { fg = palette.border, bg = palette.bg_alt })
  hl("TroubleWinBar", { fg = palette.fg, bg = palette.bg_alt, bold = true })
  hl("TroubleTitle", { fg = palette.cursor, bold = true })
  
  -- Help text and keybindings
  hl("TroubleHelp", { fg = palette.comment, italic = true })
  hl("TroubleKey", { fg = palette.func, bold = true })
  
  -- Special highlights for search and filtering
  hl("TroubleMatch", { fg = palette.search, bold = true })
  hl("TroubleFilter", { fg = palette.info, italic = true })
  
  -- Progress and loading indicators
  hl("TroubleProgress", { fg = palette.cursor })
  hl("TroubleSpinner", { fg = palette.cursor })
  
  -- Custom severity levels (if using custom diagnostics)
  hl("TroubleFatal", { fg = palette.error, bold = true, underline = true })
  hl("TroubleOk", { fg = palette.git_add })
end

return M