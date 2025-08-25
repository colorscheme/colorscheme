-- CppNight integration for lualine.nvim

local M = {}
local palette = require('cppnight.palette').colors

M.theme = {
  normal = {
    a = { fg = palette.bg, bg = palette.function_name, gui = 'bold' },
    b = { fg = palette.fg, bg = palette.bg_highlight },
    c = { fg = palette.fg_alt, bg = palette.bg_alt },
  },
  insert = {
    a = { fg = palette.bg, bg = palette.type, gui = 'bold' },
    b = { fg = palette.fg, bg = palette.bg_highlight },
    c = { fg = palette.fg_alt, bg = palette.bg_alt },
  },
  visual = {
    a = { fg = palette.bg, bg = palette.keyword, gui = 'bold' },
    b = { fg = palette.fg, bg = palette.bg_highlight },
    c = { fg = palette.fg_alt, bg = palette.bg_alt },
  },
  replace = {
    a = { fg = palette.bg, bg = palette.error, gui = 'bold' },
    b = { fg = palette.fg, bg = palette.bg_highlight },
    c = { fg = palette.fg_alt, bg = palette.bg_alt },
  },
  command = {
    a = { fg = palette.bg, bg = palette.warning, gui = 'bold' },
    b = { fg = palette.fg, bg = palette.bg_highlight },
    c = { fg = palette.fg_alt, bg = palette.bg_alt },
  },
  inactive = {
    a = { fg = palette.fg_dark, bg = palette.bg_alt },
    b = { fg = palette.fg_dark, bg = palette.bg_alt },
    c = { fg = palette.fg_dark, bg = palette.bg_alt },
  },
}

M.setup = function()
  local highlights = {
    -- Mode highlights
    lualine_a_normal = { fg = palette.bg, bg = palette.function_name, bold = true },
    lualine_a_insert = { fg = palette.bg, bg = palette.type, bold = true },
    lualine_a_visual = { fg = palette.bg, bg = palette.keyword, bold = true },
    lualine_a_replace = { fg = palette.bg, bg = palette.error, bold = true },
    lualine_a_command = { fg = palette.bg, bg = palette.warning, bold = true },
    lualine_a_inactive = { fg = palette.fg_dark, bg = palette.bg_alt },
    
    -- Section b
    lualine_b_normal = { fg = palette.fg, bg = palette.bg_highlight },
    lualine_b_insert = { fg = palette.fg, bg = palette.bg_highlight },
    lualine_b_visual = { fg = palette.fg, bg = palette.bg_highlight },
    lualine_b_replace = { fg = palette.fg, bg = palette.bg_highlight },
    lualine_b_command = { fg = palette.fg, bg = palette.bg_highlight },
    lualine_b_inactive = { fg = palette.fg_dark, bg = palette.bg_alt },
    
    -- Section c
    lualine_c_normal = { fg = palette.fg_alt, bg = palette.bg_alt },
    lualine_c_insert = { fg = palette.fg_alt, bg = palette.bg_alt },
    lualine_c_visual = { fg = palette.fg_alt, bg = palette.bg_alt },
    lualine_c_replace = { fg = palette.fg_alt, bg = palette.bg_alt },
    lualine_c_command = { fg = palette.fg_alt, bg = palette.bg_alt },
    lualine_c_inactive = { fg = palette.fg_dark, bg = palette.bg_alt },
    
    -- Git diff highlights
    lualine_diff_added = { fg = palette.git_add },
    lualine_diff_modified = { fg = palette.git_change },
    lualine_diff_removed = { fg = palette.git_delete },
    
    -- Diagnostics highlights
    lualine_diagnostics_error = { fg = palette.error },
    lualine_diagnostics_warn = { fg = palette.warning },
    lualine_diagnostics_info = { fg = palette.info },
    lualine_diagnostics_hint = { fg = palette.hint },
    
    -- File type highlights
    lualine_filetype_cpp = { fg = palette.semantic_class },
    lualine_filetype_c = { fg = palette.semantic_class },
    lualine_filetype_h = { fg = palette.type },
    lualine_filetype_hpp = { fg = palette.type },
    lualine_filetype_lua = { fg = palette.type },
    
    -- Progress highlights
    lualine_progress = { fg = palette.fg_alt },
    lualine_location = { fg = palette.fg_alt },
    
    -- Branch highlights
    lualine_branch = { fg = palette.namespace_name },
    
    -- Filename highlights
    lualine_filename = { fg = palette.fg },
    lualine_filename_modified = { fg = palette.warning },
    lualine_filename_readonly = { fg = palette.error },
  }
  
  -- Apply all highlights
  for group, opts in pairs(highlights) do
    vim.api.nvim_set_hl(0, group, opts)
  end
end

return M