-- lua/cppnight/integrations/gitsigns.lua
-- Integration with gitsigns.nvim

local M = {}
local palette = require('cppnight.palette').colors

-- Apply highlight group with optional styles
local function hl(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

M.setup = function()
  -- Git signs in the sign column
  hl("GitSignsAdd", { fg = palette.git_add })
  hl("GitSignsChange", { fg = palette.git_change })
  hl("GitSignsDelete", { fg = palette.git_delete })
  hl("GitSignsChangedelete", { fg = palette.git_change })
  hl("GitSignsTopdelete", { fg = palette.git_delete })
  hl("GitSignsUntracked", { fg = palette.info })
  
  -- Git signs for number column
  hl("GitSignsAddNr", { fg = palette.git_add })
  hl("GitSignsChangeNr", { fg = palette.git_change })
  hl("GitSignsDeleteNr", { fg = palette.git_delete })
  hl("GitSignsChangedeleteNr", { fg = palette.git_change })
  hl("GitSignsTopdeleteNr", { fg = palette.git_delete })
  hl("GitSignsUntrackedNr", { fg = palette.info })
  
  -- Git signs for current line number
  hl("GitSignsAddLn", { bg = palette.git_add, fg = palette.bg })
  hl("GitSignsChangeLn", { bg = palette.git_change, fg = palette.bg })
  hl("GitSignsDeleteLn", { bg = palette.git_delete, fg = palette.bg })
  hl("GitSignsChangedeleteLn", { bg = palette.git_change, fg = palette.bg })
  hl("GitSignsTopdeleteLn", { bg = palette.git_delete, fg = palette.bg })
  hl("GitSignsUntrackedLn", { bg = palette.info, fg = palette.bg })
  
  -- Inline git blame
  hl("GitSignsCurrentLineBlame", { fg = palette.fg_dark, italic = true })
  
  -- Preview window highlights
  hl("GitSignsAddPreview", { fg = palette.git_add, bg = palette.bg_alt })
  hl("GitSignsDeletePreview", { fg = palette.git_delete, bg = palette.bg_alt })
  
  -- Word-level diff highlights (for hunk previews)
  hl("GitSignsAddInline", { bg = palette.git_add, fg = palette.bg })
  hl("GitSignsDeleteInline", { bg = palette.git_delete, fg = palette.bg })
  hl("GitSignsChangeInline", { bg = palette.git_change, fg = palette.bg })
  
  -- Virtual text for deleted lines
  hl("GitSignsDeleteVirtLn", { fg = palette.git_delete, italic = true })
  hl("GitSignsDeleteVirtLnInLine", { fg = palette.git_delete, italic = true })
  
  -- Staged changes highlights (if using staged hunks feature)
  hl("GitSignsAddStaged", { fg = palette.git_add, bold = true })
  hl("GitSignsChangeStaged", { fg = palette.git_change, bold = true })
  hl("GitSignsDeleteStaged", { fg = palette.git_delete, bold = true })
  hl("GitSignsChangedeleteStaged", { fg = palette.git_change, bold = true })
  hl("GitSignsTopdeleteStaged", { fg = palette.git_delete, bold = true })
  hl("GitSignsUntrackedStaged", { fg = palette.info, bold = true })
end

return M