-- lua/cppnight/integrations/which_key.lua
-- Integration with which-key.nvim

local M = {}
local palette = require('cppnight.palette').colors

-- Apply highlight group with optional styles
local function hl(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

M.setup = function()
  -- Which-key popup window
  hl("WhichKey", { fg = palette.func, bold = true })
  hl("WhichKeyGroup", { fg = palette.namespace })
  hl("WhichKeyDesc", { fg = palette.fg_alt })
  hl("WhichKeySeperator", { fg = palette.border })
  hl("WhichKeySeparator", { fg = palette.border })
  hl("WhichKeyFloat", { bg = palette.menu_bg })
  hl("WhichKeyValue", { fg = palette.string })
  hl("WhichKeyIcon", { fg = palette.cursor })
  hl("WhichKeyIconAzure", { fg = palette.info })
  hl("WhichKeyIconBlue", { fg = palette.type })
  hl("WhichKeyIconCyan", { fg = palette.namespace })
  hl("WhichKeyIconGreen", { fg = palette.git_add })
  hl("WhichKeyIconGrey", { fg = palette.fg_dark })
  hl("WhichKeyIconOrange", { fg = palette.preproc })
  hl("WhichKeyIconPurple", { fg = palette.template })
  hl("WhichKeyIconRed", { fg = palette.error })
  hl("WhichKeyIconYellow", { fg = palette.warning })
  hl("WhichKeyBorder", { fg = palette.border, bg = palette.menu_bg })
  hl("WhichKeyTitle", { fg = palette.cursor, bold = true })
end

return M