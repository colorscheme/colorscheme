-- CppNight integration for gitsigns.nvim

local M = {}
local palette = require('cppnight.palette').colors

M.setup = function()
  local highlights = {
    -- Git signs in the sign column
    GitSignsAdd = { fg = palette.git_add, bg = palette.bg },
    GitSignsChange = { fg = palette.git_change, bg = palette.bg },
    GitSignsDelete = { fg = palette.git_delete, bg = palette.bg },
    GitSignsChangedelete = { fg = palette.git_change, bg = palette.bg },
    GitSignsTopdelete = { fg = palette.git_delete, bg = palette.bg },
    GitSignsUntracked = { fg = palette.info, bg = palette.bg },
    
    -- Git signs with line highlighting
    GitSignsAddLn = { bg = palette.diff_add },
    GitSignsChangeLn = { bg = palette.diff_change },
    GitSignsDeleteLn = { bg = palette.diff_delete },
    GitSignsChangeDeleteLn = { bg = palette.diff_change },
    GitSignsTopDeleteLn = { bg = palette.diff_delete },
    GitSignsUntrackedLn = { bg = palette.bg_highlight },
    
    -- Git signs with number highlighting
    GitSignsAddNr = { fg = palette.git_add, bg = palette.bg_highlight },
    GitSignsChangeNr = { fg = palette.git_change, bg = palette.bg_highlight },
    GitSignsDeleteNr = { fg = palette.git_delete, bg = palette.bg_highlight },
    GitSignsChangeDeleteNr = { fg = palette.git_change, bg = palette.bg_highlight },
    GitSignsTopDeleteNr = { fg = palette.git_delete, bg = palette.bg_highlight },
    GitSignsUntrackedNr = { fg = palette.info, bg = palette.bg_highlight },
    
    -- Git blame
    GitSignsCurrentLineBlame = { fg = palette.comment, italic = true },
    
    -- Inline git signs
    GitSignsAddInline = { bg = palette.diff_add },
    GitSignsChangeInline = { bg = palette.diff_change },
    GitSignsDeleteInline = { bg = palette.diff_delete },
    
    -- Word diff
    GitSignsAddWord = { bg = palette.git_add, fg = palette.bg },
    GitSignsChangeWord = { bg = palette.git_change, fg = palette.bg },
    GitSignsDeleteWord = { bg = palette.git_delete, fg = palette.bg },
    
    -- Preview window
    GitSignsAddPreview = { fg = palette.git_add },
    GitSignsDeletePreview = { fg = palette.git_delete },
    
    -- Staged signs
    GitSignsStagedAdd = { fg = palette.git_add, bg = palette.bg },
    GitSignsStagedChange = { fg = palette.git_change, bg = palette.bg },
    GitSignsStagedDelete = { fg = palette.git_delete, bg = palette.bg },
    GitSignsStagedChangedelete = { fg = palette.git_change, bg = palette.bg },
    GitSignsStagedTopdelete = { fg = palette.git_delete, bg = palette.bg },
    
    -- Staged line highlighting
    GitSignsStagedAddLn = { bg = palette.diff_add },
    GitSignsStagedChangeLn = { bg = palette.diff_change },
    GitSignsStagedDeleteLn = { bg = palette.diff_delete },
    GitSignsStagedChangeDeleteLn = { bg = palette.diff_change },
    GitSignsStagedTopDeleteLn = { bg = palette.diff_delete },
    
    -- Staged number highlighting  
    GitSignsStagedAddNr = { fg = palette.git_add, bg = palette.bg_highlight },
    GitSignsStagedChangeNr = { fg = palette.git_change, bg = palette.bg_highlight },
    GitSignsStagedDeleteNr = { fg = palette.git_delete, bg = palette.bg_highlight },
    GitSignsStagedChangeDeleteNr = { fg = palette.git_change, bg = palette.bg_highlight },
    GitSignsStagedTopDeleteNr = { fg = palette.git_delete, bg = palette.bg_highlight },
  }
  
  -- Apply all highlights
  for group, opts in pairs(highlights) do
    vim.api.nvim_set_hl(0, group, opts)
  end
end

return M