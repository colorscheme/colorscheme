-- CppNight integration for flash.nvim

local M = {}
local palette = require('cppnight.palette').colors

M.setup = function()
  local highlights = {
    -- Flash jump labels
    FlashLabel = { 
      fg = palette.bg, 
      bg = palette.search, 
      bold = true 
    },
    
    -- Flash matches
    FlashMatch = { 
      fg = palette.fg, 
      bg = palette.bg_highlight, 
      underline = true,
      sp = palette.function_name
    },
    
    -- Flash current match
    FlashCurrent = { 
      fg = palette.bg, 
      bg = palette.function_name, 
      bold = true 
    },
    
    -- Flash backdrop (dimmed text)
    FlashBackdrop = { fg = palette.fg_dark },
    
    -- Flash cursor
    FlashCursor = { 
      fg = palette.bg, 
      bg = palette.cursor,
      bold = true
    },
    
    -- Flash prompt
    FlashPrompt = { 
      fg = palette.fg, 
      bg = palette.bg_alt,
      bold = true
    },
    
    -- Flash prompt icon
    FlashPromptIcon = { 
      fg = palette.function_name, 
      bg = palette.bg_alt 
    },
    
    -- Flash treesitter matches
    FlashTreesitter = { 
      fg = palette.bg, 
      bg = palette.type,
      bold = true
    },
    
    -- Flash treesitter label
    FlashTreesitterLabel = { 
      fg = palette.bg, 
      bg = palette.keyword,
      bold = true
    },
  }
  
  -- Apply all highlights
  for group, opts in pairs(highlights) do
    vim.api.nvim_set_hl(0, group, opts)
  end
end

return M