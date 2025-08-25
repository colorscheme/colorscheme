-- Gitsigns.nvim integration for cppforge colorscheme

local M = {}

function M.setup()
  local c = require("cppforge.palette").colors
  
  -- Helper function to set highlight groups
  local function hl(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end
  
  -- Sign column highlights
  hl("GitSignsAdd", { fg = c.git_add, bg = c.bg })
  hl("GitSignsChange", { fg = c.git_change, bg = c.bg })
  hl("GitSignsDelete", { fg = c.git_delete, bg = c.bg })
  hl("GitSignsTopdelete", { fg = c.git_delete, bg = c.bg })
  hl("GitSignsChangedelete", { fg = c.git_change, bg = c.bg })
  hl("GitSignsUntracked", { fg = c.hint, bg = c.bg })
  
  -- Line highlights (when enabled)
  hl("GitSignsAddLn", { bg = c.bg_highlight })
  hl("GitSignsChangeLn", { bg = c.bg_highlight })
  hl("GitSignsDeleteLn", { bg = c.bg_highlight })
  hl("GitSignsUntrackedLn", { bg = c.bg_highlight })
  
  -- Number highlights (when enabled)
  hl("GitSignsAddNr", { fg = c.git_add, bg = c.bg })
  hl("GitSignsChangeNr", { fg = c.git_change, bg = c.bg })
  hl("GitSignsDeleteNr", { fg = c.git_delete, bg = c.bg })
  hl("GitSignsUntrackedNr", { fg = c.hint, bg = c.bg })
  
  -- Word diff highlights
  hl("GitSignsAddInline", { fg = c.bg, bg = c.git_add })
  hl("GitSignsChangeInline", { fg = c.bg, bg = c.git_change })
  hl("GitSignsDeleteInline", { fg = c.bg, bg = c.git_delete })
  
  -- Virtual text (when enabled)
  hl("GitSignsAddVirtLn", { fg = c.git_add, italic = true })
  hl("GitSignsChangeVirtLn", { fg = c.git_change, italic = true })
  hl("GitSignsDeleteVirtLn", { fg = c.git_delete, italic = true })
  
  -- Current line blame
  hl("GitSignsCurrentLineBlame", { fg = c.fg_dim, italic = true })
  
  -- Preview highlights
  hl("GitSignsAddPreview", { fg = c.git_add })
  hl("GitSignsDeletePreview", { fg = c.git_delete })
end

return M