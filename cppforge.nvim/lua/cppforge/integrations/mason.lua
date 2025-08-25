-- Mason.nvim integration for cppforge colorscheme

local M = {}

function M.setup()
  local c = require("cppforge.palette").colors
  
  -- Helper function to set highlight groups
  local function hl(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end
  
  -- Mason UI highlights
  hl("MasonNormal", { fg = c.fg, bg = c.bg })
  hl("MasonHeader", { fg = c.bg, bg = c.function_name, bold = true })
  hl("MasonHeaderSecondary", { fg = c.bg, bg = c.mode_normal, bold = true })
  
  -- Package status
  hl("MasonHighlight", { fg = c.function_name, bold = true })
  hl("MasonHighlightBlock", { fg = c.bg, bg = c.function_name })
  hl("MasonHighlightBlockBold", { fg = c.bg, bg = c.function_name, bold = true })
  hl("MasonHighlightSecondary", { fg = c.mode_normal })
  hl("MasonHighlightBlockSecondary", { fg = c.bg, bg = c.mode_normal })
  hl("MasonHighlightBlockBoldSecondary", { fg = c.bg, bg = c.mode_normal, bold = true })
  
  -- Package states
  hl("MasonMuted", { fg = c.fg_dim })
  hl("MasonMutedBlock", { fg = c.bg, bg = c.fg_dim })
  hl("MasonMutedBlockBold", { fg = c.bg, bg = c.fg_dim, bold = true })
  
  -- Errors and warnings
  hl("MasonError", { fg = c.error })
  hl("MasonWarning", { fg = c.warning })
  
  -- Progress and loading
  hl("MasonPendingUpdateCount", { fg = c.bg, bg = c.warning })
  hl("MasonLink", { fg = c.info, underline = true })
end

return M