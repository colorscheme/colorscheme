-- Todo-comments.nvim integration for cppforge colorscheme

local M = {}

function M.setup()
  local c = require("cppforge.palette").colors
  
  -- Helper function to set highlight groups
  local function hl(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end
  
  -- Main todo comment highlights
  hl("TodoBgFIX", { fg = c.bg, bg = c.error, bold = true })
  hl("TodoFgFIX", { fg = c.error, bold = true })
  hl("TodoSignFIX", { fg = c.error, bg = c.bg })
  
  hl("TodoBgTODO", { fg = c.bg, bg = c.info, bold = true })
  hl("TodoFgTODO", { fg = c.info, bold = true })
  hl("TodoSignTODO", { fg = c.info, bg = c.bg })
  
  hl("TodoBgHACK", { fg = c.bg, bg = c.warning, bold = true })
  hl("TodoFgHACK", { fg = c.warning, bold = true })
  hl("TodoSignHACK", { fg = c.warning, bg = c.bg })
  
  hl("TodoBgWARN", { fg = c.bg, bg = c.warning, bold = true })
  hl("TodoFgWARN", { fg = c.warning, bold = true })
  hl("TodoSignWARN", { fg = c.warning, bg = c.bg })
  
  hl("TodoBgPERF", { fg = c.bg, bg = c.function_name, bold = true })
  hl("TodoFgPERF", { fg = c.function_name, bold = true })
  hl("TodoSignPERF", { fg = c.function_name, bg = c.bg })
  
  hl("TodoBgNOTE", { fg = c.bg, bg = c.hint, bold = true })
  hl("TodoFgNOTE", { fg = c.hint, bold = true })
  hl("TodoSignNOTE", { fg = c.hint, bg = c.bg })
  
  hl("TodoBgTEST", { fg = c.bg, bg = c.git_add, bold = true })
  hl("TodoFgTEST", { fg = c.git_add, bold = true })
  hl("TodoSignTEST", { fg = c.git_add, bg = c.bg })
  
  -- Additional todo types for C++ development
  hl("TodoBgBUG", { fg = c.bg, bg = c.error, bold = true })
  hl("TodoFgBUG", { fg = c.error, bold = true })
  hl("TodoSignBUG", { fg = c.error, bg = c.bg })
  
  hl("TodoBgOPTIMIZE", { fg = c.bg, bg = c.preproc, bold = true })
  hl("TodoFgOPTIMIZE", { fg = c.preproc, bold = true })
  hl("TodoSignOPTIMIZE", { fg = c.preproc, bg = c.bg })
  
  hl("TodoBgDEPRECATED", { fg = c.bg, bg = c.fg_dim, bold = true })
  hl("TodoFgDEPRECATED", { fg = c.fg_dim, bold = true, strikethrough = true })
  hl("TodoSignDEPRECATED", { fg = c.fg_dim, bg = c.bg })
  
  hl("TodoBgFIXME", { fg = c.bg, bg = c.error, bold = true })
  hl("TodoFgFIXME", { fg = c.error, bold = true })
  hl("TodoSignFIXME", { fg = c.error, bg = c.bg })
  
  hl("TodoBgREVIEW", { fg = c.bg, bg = c.git_change, bold = true })
  hl("TodoFgREVIEW", { fg = c.git_change, bold = true })
  hl("TodoSignREVIEW", { fg = c.git_change, bg = c.bg })
end

return M