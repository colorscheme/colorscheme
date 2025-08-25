-- CppNight integration for mason.nvim

local M = {}
local palette = require('cppnight.palette').colors

M.setup = function()
  local highlights = {
    -- Mason window
    MasonNormal = { fg = palette.fg, bg = palette.bg },
    MasonHeader = { fg = palette.bg, bg = palette.function_name, bold = true },
    MasonHeaderSecondary = { fg = palette.bg, bg = palette.type, bold = true },
    
    -- Package status
    MasonHighlight = { fg = palette.function_name },
    MasonHighlightBlock = { fg = palette.bg, bg = palette.function_name },
    MasonHighlightBlockBold = { fg = palette.bg, bg = palette.function_name, bold = true },
    MasonHighlightSecondary = { fg = palette.type },
    MasonHighlightBlockSecondary = { fg = palette.bg, bg = palette.type },
    MasonHighlightBlockBoldSecondary = { fg = palette.bg, bg = palette.type, bold = true },
    
    -- Links and references
    MasonLink = { fg = palette.namespace_name, underline = true },
    
    -- Muted text
    MasonMuted = { fg = palette.fg_dark },
    MasonMutedBlock = { fg = palette.fg_dark, bg = palette.bg_highlight },
    MasonMutedBlockBold = { fg = palette.fg_dark, bg = palette.bg_highlight, bold = true },
    
    -- Error states
    MasonError = { fg = palette.error },
    
    -- Warning states  
    MasonWarning = { fg = palette.warning },
    
    -- Package names and versions
    MasonPackageName = { fg = palette.fg, bold = true },
    MasonPackageVersion = { fg = palette.number },
    MasonPackageDescription = { fg = palette.fg_alt, italic = true },
    
    -- Installation status
    MasonInstalled = { fg = palette.git_add },
    MasonPending = { fg = palette.warning },
    MasonUninstalled = { fg = palette.fg_dark },
    
    -- Buttons and interactive elements
    MasonButton = { fg = palette.bg, bg = palette.type },
    MasonButtonActive = { fg = palette.bg, bg = palette.function_name, bold = true },
    MasonButtonSecondary = { fg = palette.bg, bg = palette.namespace_name },
    
    -- Progress indicators
    MasonProgressBar = { bg = palette.bg_highlight },
    MasonProgressBarActive = { bg = palette.function_name },
  }
  
  -- Apply all highlights
  for group, opts in pairs(highlights) do
    vim.api.nvim_set_hl(0, group, opts)
  end
end

return M