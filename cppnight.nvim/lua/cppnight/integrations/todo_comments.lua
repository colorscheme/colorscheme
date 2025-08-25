-- lua/cppnight/integrations/todo_comments.lua
-- Integration with todo-comments.nvim

local M = {}
local palette = require('cppnight.palette').colors

-- Apply highlight group with optional styles
local function hl(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

M.setup = function()
  -- Main todo comment highlights
  hl("TodoFgTODO", { fg = palette.warning, bold = true })
  hl("TodoBgTODO", { fg = palette.bg, bg = palette.warning, bold = true })
  hl("TodoSignTODO", { fg = palette.warning })
  
  hl("TodoFgFIX", { fg = palette.error, bold = true })
  hl("TodoBgFIX", { fg = palette.bg, bg = palette.error, bold = true })
  hl("TodoSignFIX", { fg = palette.error })
  
  hl("TodoFgFIXME", { fg = palette.error, bold = true })
  hl("TodoBgFIXME", { fg = palette.bg, bg = palette.error, bold = true })
  hl("TodoSignFIXME", { fg = palette.error })
  
  hl("TodoFgBUG", { fg = palette.error, bold = true })
  hl("TodoBgBUG", { fg = palette.bg, bg = palette.error, bold = true })
  hl("TodoSignBUG", { fg = palette.error })
  
  hl("TodoFgHACK", { fg = palette.template, bold = true })
  hl("TodoBgHACK", { fg = palette.bg, bg = palette.template, bold = true })
  hl("TodoSignHACK", { fg = palette.template })
  
  hl("TodoFgWARN", { fg = palette.warning, bold = true })
  hl("TodoBgWARN", { fg = palette.bg, bg = palette.warning, bold = true })
  hl("TodoSignWARN", { fg = palette.warning })
  
  hl("TodoFgWARNING", { fg = palette.warning, bold = true })
  hl("TodoBgWARNING", { fg = palette.bg, bg = palette.warning, bold = true })
  hl("TodoSignWARNING", { fg = palette.warning })
  
  hl("TodoFgPERF", { fg = palette.hint, bold = true })
  hl("TodoBgPERF", { fg = palette.bg, bg = palette.hint, bold = true })
  hl("TodoSignPERF", { fg = palette.hint })
  
  hl("TodoFgOPTIM", { fg = palette.hint, bold = true })
  hl("TodoBgOPTIM", { fg = palette.bg, bg = palette.hint, bold = true })
  hl("TodoSignOPTIM", { fg = palette.hint })
  
  hl("TodoFgNOTE", { fg = palette.info, bold = true })
  hl("TodoBgNOTE", { fg = palette.bg, bg = palette.info, bold = true })
  hl("TodoSignNOTE", { fg = palette.info })
  
  hl("TodoFgINFO", { fg = palette.info, bold = true })
  hl("TodoBgINFO", { fg = palette.bg, bg = palette.info, bold = true })
  hl("TodoSignINFO", { fg = palette.info })
  
  hl("TodoFgTEST", { fg = palette.namespace, bold = true })
  hl("TodoBgTEST", { fg = palette.bg, bg = palette.namespace, bold = true })
  hl("TodoSignTEST", { fg = palette.namespace })
  
  hl("TodoFgTESTING", { fg = palette.namespace, bold = true })
  hl("TodoBgTESTING", { fg = palette.bg, bg = palette.namespace, bold = true })
  hl("TodoSignTESTING", { fg = palette.namespace })
  
  hl("TodoFgPASSED", { fg = palette.git_add, bold = true })
  hl("TodoBgPASSED", { fg = palette.bg, bg = palette.git_add, bold = true })
  hl("TodoSignPASSED", { fg = palette.git_add })
  
  hl("TodoFgFAILED", { fg = palette.error, bold = true })
  hl("TodoBgFAILED", { fg = palette.bg, bg = palette.error, bold = true })
  hl("TodoSignFAILED", { fg = palette.error })
end

return M