-- Trouble.nvim integration for cppforge colorscheme

local M = {}

function M.setup()
  local c = require("cppforge.palette").colors
  
  -- Helper function to set highlight groups
  local function hl(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end
  
  -- Trouble window highlights
  hl("TroubleNormal", { fg = c.fg, bg = c.bg })
  hl("TroubleText", { fg = c.fg })
  hl("TroubleCount", { fg = c.function_name, bold = true })
  hl("TroubleCode", { fg = c.fg_dim })
  
  -- Diagnostic highlights in trouble
  hl("TroubleError", { fg = c.error })
  hl("TroubleWarning", { fg = c.warning })
  hl("TroubleInformation", { fg = c.info })
  hl("TroubleHint", { fg = c.hint })
  
  -- File and location highlights
  hl("TroubleFile", { fg = c.type, bold = true })
  hl("TroubleDirectory", { fg = c.namespace_scope })
  hl("TroubleLocation", { fg = c.fg_dim })
  hl("TroubleSource", { fg = c.comment })
  
  -- Preview highlights
  hl("TroublePreview", { bg = c.bg_highlight })
  hl("TroublePreviewMatch", { fg = c.match, bg = c.bg_highlight, bold = true })
  
  -- Sign column
  hl("TroubleSignError", { fg = c.error, bg = c.bg })
  hl("TroubleSignWarning", { fg = c.warning, bg = c.bg })
  hl("TroubleSignInformation", { fg = c.info, bg = c.bg })
  hl("TroubleSignHint", { fg = c.hint, bg = c.bg })
  
  -- Indent guides
  hl("TroubleIndent", { fg = c.border })
  hl("TroubleFoldIcon", { fg = c.fg_dim })
  
  -- Selection
  hl("TroublePos", { fg = c.cursor, bold = true })
  
  -- Legacy highlights (for older versions)
  hl("LspTroubleText", { fg = c.fg })
  hl("LspTroubleCount", { fg = c.function_name, bold = true })
  hl("LspTroubleNormal", { fg = c.fg, bg = c.bg })
end

return M