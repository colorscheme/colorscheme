-- CppNight integration for which-key.nvim

local M = {}
local palette = require('cppnight.palette').colors

M.setup = function()
  local highlights = {
    -- Main window
    WhichKey = { fg = palette.function_name, bold = true },
    WhichKeyNormal = { fg = palette.fg, bg = palette.bg_alt },
    WhichKeyBorder = { fg = palette.fg_dark, bg = palette.bg_alt },
    
    -- Key groups and descriptions
    WhichKeyGroup = { fg = palette.type, bold = true },
    WhichKeyDesc = { fg = palette.fg },
    WhichKeySeperator = { fg = palette.fg_dark },
    WhichKeySeparator = { fg = palette.fg_dark },
    
    -- Key highlighting
    WhichKeyFloat = { bg = palette.bg_alt },
    WhichKeyValue = { fg = palette.string },
    
    -- Icons
    WhichKeyIcon = { fg = palette.constant },
    WhichKeyIconAzure = { fg = palette.type },
    WhichKeyIconBlue = { fg = palette.type },
    WhichKeyIconCyan = { fg = palette.namespace_name },
    WhichKeyIconGreen = { fg = palette.function_name },
    WhichKeyIconGrey = { fg = palette.fg_dark },
    WhichKeyIconOrange = { fg = palette.constant },
    WhichKeyIconPurple = { fg = palette.keyword },
    WhichKeyIconRed = { fg = palette.error },
    WhichKeyIconYellow = { fg = palette.warning },
  }
  
  -- Apply all highlights
  for group, opts in pairs(highlights) do
    vim.api.nvim_set_hl(0, group, opts)
  end
end

return M