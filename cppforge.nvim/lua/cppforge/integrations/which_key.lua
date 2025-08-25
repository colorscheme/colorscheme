-- Which-key.nvim integration for cppforge colorscheme

local M = {}

function M.setup()
  local c = require("cppforge.palette").colors
  
  -- Helper function to set highlight groups
  local function hl(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end
  
  -- Main which-key window
  hl("WhichKey", { fg = c.function_name, bold = true })
  hl("WhichKeyGroup", { fg = c.namespace_scope, bold = true })
  hl("WhichKeyDesc", { fg = c.fg })
  hl("WhichKeySeperator", { fg = c.comment })
  hl("WhichKeySeparator", { fg = c.comment }) -- Alternative spelling
  hl("WhichKeyFloat", { bg = c.bg_alt })
  hl("WhichKeyBorder", { fg = c.border, bg = c.bg_alt })
  hl("WhichKeyValue", { fg = c.constant })
  
  -- Icons and symbols
  hl("WhichKeyIcon", { fg = c.mode_normal })
  hl("WhichKeyIconAzure", { fg = c.info })
  hl("WhichKeyIconBlue", { fg = c.mode_normal })
  hl("WhichKeyIconCyan", { fg = c.constant })
  hl("WhichKeyIconGreen", { fg = c.git_add })
  hl("WhichKeyIconGrey", { fg = c.fg_dim })
  hl("WhichKeyIconOrange", { fg = c.preproc })
  hl("WhichKeyIconPurple", { fg = c.function_name })
  hl("WhichKeyIconRed", { fg = c.error })
  hl("WhichKeyIconYellow", { fg = c.warning })
end

return M