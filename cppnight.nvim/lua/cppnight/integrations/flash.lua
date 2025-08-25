-- lua/cppnight/integrations/flash.lua
-- Integration with flash.nvim

local M = {}
local palette = require('cppnight.palette').colors

-- Apply highlight group with optional styles
local function hl(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

M.setup = function()
  -- Flash search highlights
  hl("FlashBackdrop", { fg = palette.fg_dark })
  hl("FlashMatch", { fg = palette.bg, bg = palette.search, bold = true })
  hl("FlashCurrent", { fg = palette.bg, bg = palette.inc_search, bold = true })
  hl("FlashLabel", { fg = palette.bg, bg = palette.cursor, bold = true })
  hl("FlashPrompt", { fg = palette.fg, bg = palette.menu_bg })
  hl("FlashPromptIcon", { fg = palette.cursor })
  hl("FlashCursor", { reverse = true })
end

return M