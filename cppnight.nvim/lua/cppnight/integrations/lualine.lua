-- lua/cppnight/integrations/lualine.lua
-- Integration with lualine.nvim

local M = {}
local palette = require('cppnight.palette').colors

-- Apply highlight group with optional styles
local function hl(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

M.setup = function()
  -- Normal mode
  hl("lualine_a_normal", { fg = palette.bg, bg = palette.cursor, bold = true })
  hl("lualine_b_normal", { fg = palette.fg, bg = palette.bg_highlight })
  hl("lualine_c_normal", { fg = palette.fg_alt, bg = palette.bg_alt })
  hl("lualine_x_normal", { fg = palette.fg_alt, bg = palette.bg_alt })
  hl("lualine_y_normal", { fg = palette.fg, bg = palette.bg_highlight })
  hl("lualine_z_normal", { fg = palette.bg, bg = palette.cursor, bold = true })
  
  -- Insert mode
  hl("lualine_a_insert", { fg = palette.bg, bg = palette.namespace, bold = true })
  hl("lualine_b_insert", { fg = palette.fg, bg = palette.bg_highlight })
  hl("lualine_c_insert", { fg = palette.fg_alt, bg = palette.bg_alt })
  hl("lualine_x_insert", { fg = palette.fg_alt, bg = palette.bg_alt })
  hl("lualine_y_insert", { fg = palette.fg, bg = palette.bg_highlight })
  hl("lualine_z_insert", { fg = palette.bg, bg = palette.namespace, bold = true })
  
  -- Visual mode
  hl("lualine_a_visual", { fg = palette.bg, bg = palette.template, bold = true })
  hl("lualine_b_visual", { fg = palette.fg, bg = palette.bg_highlight })
  hl("lualine_c_visual", { fg = palette.fg_alt, bg = palette.bg_alt })
  hl("lualine_x_visual", { fg = palette.fg_alt, bg = palette.bg_alt })
  hl("lualine_y_visual", { fg = palette.fg, bg = palette.bg_highlight })
  hl("lualine_z_visual", { fg = palette.bg, bg = palette.template, bold = true })
  
  -- Replace mode
  hl("lualine_a_replace", { fg = palette.bg, bg = palette.error, bold = true })
  hl("lualine_b_replace", { fg = palette.fg, bg = palette.bg_highlight })
  hl("lualine_c_replace", { fg = palette.fg_alt, bg = palette.bg_alt })
  hl("lualine_x_replace", { fg = palette.fg_alt, bg = palette.bg_alt })
  hl("lualine_y_replace", { fg = palette.fg, bg = palette.bg_highlight })
  hl("lualine_z_replace", { fg = palette.bg, bg = palette.error, bold = true })
  
  -- Command mode
  hl("lualine_a_command", { fg = palette.bg, bg = palette.warning, bold = true })
  hl("lualine_b_command", { fg = palette.fg, bg = palette.bg_highlight })
  hl("lualine_c_command", { fg = palette.fg_alt, bg = palette.bg_alt })
  hl("lualine_x_command", { fg = palette.fg_alt, bg = palette.bg_alt })
  hl("lualine_y_command", { fg = palette.fg, bg = palette.bg_highlight })
  hl("lualine_z_command", { fg = palette.bg, bg = palette.warning, bold = true })
  
  -- Terminal mode
  hl("lualine_a_terminal", { fg = palette.bg, bg = palette.func, bold = true })
  hl("lualine_b_terminal", { fg = palette.fg, bg = palette.bg_highlight })
  hl("lualine_c_terminal", { fg = palette.fg_alt, bg = palette.bg_alt })
  hl("lualine_x_terminal", { fg = palette.fg_alt, bg = palette.bg_alt })
  hl("lualine_y_terminal", { fg = palette.fg, bg = palette.bg_highlight })
  hl("lualine_z_terminal", { fg = palette.bg, bg = palette.func, bold = true })
  
  -- Inactive statusline
  hl("lualine_a_inactive", { fg = palette.fg_dark, bg = palette.bg_alt })
  hl("lualine_b_inactive", { fg = palette.fg_dark, bg = palette.bg_alt })
  hl("lualine_c_inactive", { fg = palette.fg_dark, bg = palette.bg_alt })
  hl("lualine_x_inactive", { fg = palette.fg_dark, bg = palette.bg_alt })
  hl("lualine_y_inactive", { fg = palette.fg_dark, bg = palette.bg_alt })
  hl("lualine_z_inactive", { fg = palette.fg_dark, bg = palette.bg_alt })
  
  -- Diagnostics
  hl("lualine_diagnostics_error_normal", { fg = palette.error, bg = palette.bg_alt })
  hl("lualine_diagnostics_warn_normal", { fg = palette.warning, bg = palette.bg_alt })
  hl("lualine_diagnostics_info_normal", { fg = palette.info, bg = palette.bg_alt })
  hl("lualine_diagnostics_hint_normal", { fg = palette.hint, bg = palette.bg_alt })
  
  hl("lualine_diagnostics_error_insert", { fg = palette.error, bg = palette.bg_alt })
  hl("lualine_diagnostics_warn_insert", { fg = palette.warning, bg = palette.bg_alt })
  hl("lualine_diagnostics_info_insert", { fg = palette.info, bg = palette.bg_alt })
  hl("lualine_diagnostics_hint_insert", { fg = palette.hint, bg = palette.bg_alt })
  
  hl("lualine_diagnostics_error_visual", { fg = palette.error, bg = palette.bg_alt })
  hl("lualine_diagnostics_warn_visual", { fg = palette.warning, bg = palette.bg_alt })
  hl("lualine_diagnostics_info_visual", { fg = palette.info, bg = palette.bg_alt })
  hl("lualine_diagnostics_hint_visual", { fg = palette.hint, bg = palette.bg_alt })
  
  hl("lualine_diagnostics_error_replace", { fg = palette.error, bg = palette.bg_alt })
  hl("lualine_diagnostics_warn_replace", { fg = palette.warning, bg = palette.bg_alt })
  hl("lualine_diagnostics_info_replace", { fg = palette.info, bg = palette.bg_alt })
  hl("lualine_diagnostics_hint_replace", { fg = palette.hint, bg = palette.bg_alt })
  
  hl("lualine_diagnostics_error_command", { fg = palette.error, bg = palette.bg_alt })
  hl("lualine_diagnostics_warn_command", { fg = palette.warning, bg = palette.bg_alt })
  hl("lualine_diagnostics_info_command", { fg = palette.info, bg = palette.bg_alt })
  hl("lualine_diagnostics_hint_command", { fg = palette.hint, bg = palette.bg_alt })
  
  hl("lualine_diagnostics_error_terminal", { fg = palette.error, bg = palette.bg_alt })
  hl("lualine_diagnostics_warn_terminal", { fg = palette.warning, bg = palette.bg_alt })
  hl("lualine_diagnostics_info_terminal", { fg = palette.info, bg = palette.bg_alt })
  hl("lualine_diagnostics_hint_terminal", { fg = palette.hint, bg = palette.bg_alt })
  
  hl("lualine_diagnostics_error_inactive", { fg = palette.error, bg = palette.bg_alt })
  hl("lualine_diagnostics_warn_inactive", { fg = palette.warning, bg = palette.bg_alt })
  hl("lualine_diagnostics_info_inactive", { fg = palette.info, bg = palette.bg_alt })
  hl("lualine_diagnostics_hint_inactive", { fg = palette.hint, bg = palette.bg_alt })
  
  -- Git diff colors
  hl("lualine_diff_added_normal", { fg = palette.git_add, bg = palette.bg_alt })
  hl("lualine_diff_modified_normal", { fg = palette.git_change, bg = palette.bg_alt })
  hl("lualine_diff_removed_normal", { fg = palette.git_delete, bg = palette.bg_alt })
  
  hl("lualine_diff_added_insert", { fg = palette.git_add, bg = palette.bg_alt })
  hl("lualine_diff_modified_insert", { fg = palette.git_change, bg = palette.bg_alt })
  hl("lualine_diff_removed_insert", { fg = palette.git_delete, bg = palette.bg_alt })
  
  hl("lualine_diff_added_visual", { fg = palette.git_add, bg = palette.bg_alt })
  hl("lualine_diff_modified_visual", { fg = palette.git_change, bg = palette.bg_alt })
  hl("lualine_diff_removed_visual", { fg = palette.git_delete, bg = palette.bg_alt })
  
  hl("lualine_diff_added_replace", { fg = palette.git_add, bg = palette.bg_alt })
  hl("lualine_diff_modified_replace", { fg = palette.git_change, bg = palette.bg_alt })
  hl("lualine_diff_removed_replace", { fg = palette.git_delete, bg = palette.bg_alt })
  
  hl("lualine_diff_added_command", { fg = palette.git_add, bg = palette.bg_alt })
  hl("lualine_diff_modified_command", { fg = palette.git_change, bg = palette.bg_alt })
  hl("lualine_diff_removed_command", { fg = palette.git_delete, bg = palette.bg_alt })
  
  hl("lualine_diff_added_terminal", { fg = palette.git_add, bg = palette.bg_alt })
  hl("lualine_diff_modified_terminal", { fg = palette.git_change, bg = palette.bg_alt })
  hl("lualine_diff_removed_terminal", { fg = palette.git_delete, bg = palette.bg_alt })
  
  hl("lualine_diff_added_inactive", { fg = palette.git_add, bg = palette.bg_alt })
  hl("lualine_diff_modified_inactive", { fg = palette.git_change, bg = palette.bg_alt })
  hl("lualine_diff_removed_inactive", { fg = palette.git_delete, bg = palette.bg_alt })
  
  -- Progress indicators
  hl("lualine_progress_normal", { fg = palette.fg_alt, bg = palette.bg_alt })
  hl("lualine_progress_insert", { fg = palette.fg_alt, bg = palette.bg_alt })
  hl("lualine_progress_visual", { fg = palette.fg_alt, bg = palette.bg_alt })
  hl("lualine_progress_replace", { fg = palette.fg_alt, bg = palette.bg_alt })
  hl("lualine_progress_command", { fg = palette.fg_alt, bg = palette.bg_alt })
  hl("lualine_progress_terminal", { fg = palette.fg_alt, bg = palette.bg_alt })
  hl("lualine_progress_inactive", { fg = palette.fg_dark, bg = palette.bg_alt })
  
  -- Location (line/column)
  hl("lualine_location_normal", { fg = palette.fg, bg = palette.bg_highlight })
  hl("lualine_location_insert", { fg = palette.fg, bg = palette.bg_highlight })
  hl("lualine_location_visual", { fg = palette.fg, bg = palette.bg_highlight })
  hl("lualine_location_replace", { fg = palette.fg, bg = palette.bg_highlight })
  hl("lualine_location_command", { fg = palette.fg, bg = palette.bg_highlight })
  hl("lualine_location_terminal", { fg = palette.fg, bg = palette.bg_highlight })
  hl("lualine_location_inactive", { fg = palette.fg_dark, bg = palette.bg_alt })
  
  -- Filename
  hl("lualine_filename_normal", { fg = palette.fg_alt, bg = palette.bg_alt })
  hl("lualine_filename_insert", { fg = palette.fg_alt, bg = palette.bg_alt })
  hl("lualine_filename_visual", { fg = palette.fg_alt, bg = palette.bg_alt })
  hl("lualine_filename_replace", { fg = palette.fg_alt, bg = palette.bg_alt })
  hl("lualine_filename_command", { fg = palette.fg_alt, bg = palette.bg_alt })
  hl("lualine_filename_terminal", { fg = palette.fg_alt, bg = palette.bg_alt })
  hl("lualine_filename_inactive", { fg = palette.fg_dark, bg = palette.bg_alt })
  
  -- Transitional highlights (for smooth gradients between sections)
  hl("lualine_transitional_lualine_a_normal_to_lualine_b_normal", { fg = palette.cursor, bg = palette.bg_highlight })
  hl("lualine_transitional_lualine_b_normal_to_lualine_c_normal", { fg = palette.bg_highlight, bg = palette.bg_alt })
  hl("lualine_transitional_lualine_a_insert_to_lualine_b_insert", { fg = palette.namespace, bg = palette.bg_highlight })
  hl("lualine_transitional_lualine_b_insert_to_lualine_c_insert", { fg = palette.bg_highlight, bg = palette.bg_alt })
  hl("lualine_transitional_lualine_a_visual_to_lualine_b_visual", { fg = palette.template, bg = palette.bg_highlight })
  hl("lualine_transitional_lualine_b_visual_to_lualine_c_visual", { fg = palette.bg_highlight, bg = palette.bg_alt })
  hl("lualine_transitional_lualine_a_replace_to_lualine_b_replace", { fg = palette.error, bg = palette.bg_highlight })
  hl("lualine_transitional_lualine_b_replace_to_lualine_c_replace", { fg = palette.bg_highlight, bg = palette.bg_alt })
  hl("lualine_transitional_lualine_a_command_to_lualine_b_command", { fg = palette.warning, bg = palette.bg_highlight })
  hl("lualine_transitional_lualine_b_command_to_lualine_c_command", { fg = palette.bg_highlight, bg = palette.bg_alt })
  hl("lualine_transitional_lualine_a_terminal_to_lualine_b_terminal", { fg = palette.func, bg = palette.bg_highlight })
  hl("lualine_transitional_lualine_b_terminal_to_lualine_c_terminal", { fg = palette.bg_highlight, bg = palette.bg_alt })
end

return M