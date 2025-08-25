-- Flash.nvim integration for cppforge colorscheme

local M = {}

function M.setup()
  local c = require("cppforge.palette").colors
  
  -- Helper function to set highlight groups
  local function hl(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end
  
  -- Flash search highlights
  hl("FlashBackdrop", { fg = c.fg_dim })
  hl("FlashMatch", { fg = c.bg, bg = c.match, bold = true })
  hl("FlashCurrent", { fg = c.bg, bg = c.mode_visual, bold = true })
  hl("FlashLabel", { fg = c.bg, bg = c.error, bold = true })
  hl("FlashPrompt", { fg = c.fg, bg = c.bg_alt })
  hl("FlashPromptIcon", { fg = c.info, bg = c.bg_alt })
  hl("FlashCursor", { fg = c.bg, bg = c.cursor })
  
  -- Flash treesitter highlights
  hl("FlashTreesitter", { fg = c.bg, bg = c.function_name, bold = true })
  hl("FlashTreesitterMatch", { fg = c.bg, bg = c.git_add, bold = true })
end

return M