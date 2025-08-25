-- CppNight integration for todo-comments.nvim

local M = {}
local palette = require('cppnight.palette').colors

M.setup = function()
  local highlights = {
    -- TODO comments
    TodoBgTODO = { fg = palette.bg, bg = palette.warning, bold = true },
    TodoFgTODO = { fg = palette.warning, bold = true },
    TodoSignTODO = { fg = palette.warning, bg = palette.bg },
    
    -- HACK comments
    TodoBgHACK = { fg = palette.bg, bg = palette.error, bold = true },
    TodoFgHACK = { fg = palette.error, bold = true },
    TodoSignHACK = { fg = palette.error, bg = palette.bg },
    
    -- WARN comments
    TodoBgWARN = { fg = palette.bg, bg = palette.warning, bold = true },
    TodoFgWARN = { fg = palette.warning, bold = true },
    TodoSignWARN = { fg = palette.warning, bg = palette.bg },
    
    -- PERF comments
    TodoBgPERF = { fg = palette.bg, bg = palette.namespace_name, bold = true },
    TodoFgPERF = { fg = palette.namespace_name, bold = true },
    TodoSignPERF = { fg = palette.namespace_name, bg = palette.bg },
    
    -- NOTE comments
    TodoBgNOTE = { fg = palette.bg, bg = palette.info, bold = true },
    TodoFgNOTE = { fg = palette.info, bold = true },
    TodoSignNOTE = { fg = palette.info, bg = palette.bg },
    
    -- TEST comments
    TodoBgTEST = { fg = palette.bg, bg = palette.function_name, bold = true },
    TodoFgTEST = { fg = palette.function_name, bold = true },
    TodoSignTEST = { fg = palette.function_name, bg = palette.bg },
    
    -- FIX/FIXME comments
    TodoBgFIX = { fg = palette.bg, bg = palette.error, bold = true },
    TodoFgFIX = { fg = palette.error, bold = true },
    TodoSignFIX = { fg = palette.error, bg = palette.bg },
    
    -- BUG comments
    TodoBgBUG = { fg = palette.bg, bg = palette.error, bold = true },
    TodoFgBUG = { fg = palette.error, bold = true },
    TodoSignBUG = { fg = palette.error, bg = palette.bg },
    
    -- INFO comments
    TodoBgINFO = { fg = palette.bg, bg = palette.info, bold = true },
    TodoFgINFO = { fg = palette.info, bold = true },
    TodoSignINFO = { fg = palette.info, bg = palette.bg },
    
    -- Custom C++ specific todo types
    TodoBgOPTIMIZE = { fg = palette.bg, bg = palette.namespace_name, bold = true },
    TodoFgOPTIMIZE = { fg = palette.namespace_name, bold = true },
    TodoSignOPTIMIZE = { fg = palette.namespace_name, bg = palette.bg },
    
    TodoBgREFACTOR = { fg = palette.bg, bg = palette.type, bold = true },
    TodoFgREFACTOR = { fg = palette.type, bold = true },
    TodoSignREFACTOR = { fg = palette.type, bg = palette.bg },
    
    TodoBgDEPRECATED = { fg = palette.bg, bg = palette.fg_dark, bold = true },
    TodoFgDEPRECATED = { fg = palette.fg_dark, bold = true, strikethrough = true },
    TodoSignDEPRECATED = { fg = palette.fg_dark, bg = palette.bg },
    
    -- Default todo highlighting
    TodoDefault = { fg = palette.warning, bold = true },
  }
  
  -- Apply all highlights
  for group, opts in pairs(highlights) do
    vim.api.nvim_set_hl(0, group, opts)
  end
end

return M