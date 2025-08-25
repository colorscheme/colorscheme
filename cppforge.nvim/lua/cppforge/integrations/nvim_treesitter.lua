-- nvim-treesitter integration for cppforge colorscheme

local M = {}

function M.setup()
  local c = require("cppforge.palette").colors
  
  -- Helper function to set highlight groups
  local function hl(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end
  
  -- Tree-sitter context (nvim-treesitter-context)
  hl("TreesitterContext", { fg = c.fg, bg = c.bg_highlight })
  hl("TreesitterContextLineNumber", { fg = c.line_number_current, bg = c.bg_highlight })
  hl("TreesitterContextBottom", { underline = true, sp = c.border })
  hl("TreesitterContextSeparator", { fg = c.border })
  
  -- Tree-sitter playground
  hl("TSPlaygroundFocus", { bg = c.bg_visual })
  
  -- Ensure Tree-sitter is properly integrated
  if vim.fn.exists(":TSEnable") then
    -- Tree-sitter specific highlight adjustments can go here
    -- Most highlighting is handled in treesitter.lua
  end
end

return M