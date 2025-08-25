-- Lualine.nvim integration for cppforge colorscheme

local M = {}

function M.setup()
  local c = require("cppforge.palette").colors
  
  -- Helper function to set highlight groups
  local function hl(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end
  
  -- Mode highlights
  hl("lualine_a_normal", { fg = c.bg, bg = c.mode_normal, bold = true })
  hl("lualine_a_insert", { fg = c.bg, bg = c.mode_insert, bold = true })
  hl("lualine_a_visual", { fg = c.bg, bg = c.mode_visual, bold = true })
  hl("lualine_a_replace", { fg = c.bg, bg = c.mode_replace, bold = true })
  hl("lualine_a_command", { fg = c.bg, bg = c.mode_command, bold = true })
  hl("lualine_a_terminal", { fg = c.bg, bg = c.function_name, bold = true })
  hl("lualine_a_inactive", { fg = c.fg_dim, bg = c.bg_alt })
  
  -- Branch and diff
  hl("lualine_b_normal", { fg = c.fg, bg = c.bg_highlight })
  hl("lualine_b_insert", { fg = c.fg, bg = c.bg_highlight })
  hl("lualine_b_visual", { fg = c.fg, bg = c.bg_highlight })
  hl("lualine_b_replace", { fg = c.fg, bg = c.bg_highlight })
  hl("lualine_b_command", { fg = c.fg, bg = c.bg_highlight })
  hl("lualine_b_terminal", { fg = c.fg, bg = c.bg_highlight })
  hl("lualine_b_inactive", { fg = c.fg_dim, bg = c.bg_alt })
  
  -- Filename and diagnostics
  hl("lualine_c_normal", { fg = c.fg, bg = c.bg })
  hl("lualine_c_insert", { fg = c.fg, bg = c.bg })
  hl("lualine_c_visual", { fg = c.fg, bg = c.bg })
  hl("lualine_c_replace", { fg = c.fg, bg = c.bg })
  hl("lualine_c_command", { fg = c.fg, bg = c.bg })
  hl("lualine_c_terminal", { fg = c.fg, bg = c.bg })
  hl("lualine_c_inactive", { fg = c.fg_dim, bg = c.bg })
  
  -- Right sections
  hl("lualine_x_normal", { fg = c.fg, bg = c.bg })
  hl("lualine_x_insert", { fg = c.fg, bg = c.bg })
  hl("lualine_x_visual", { fg = c.fg, bg = c.bg })
  hl("lualine_x_replace", { fg = c.fg, bg = c.bg })
  hl("lualine_x_command", { fg = c.fg, bg = c.bg })
  hl("lualine_x_terminal", { fg = c.fg, bg = c.bg })
  hl("lualine_x_inactive", { fg = c.fg_dim, bg = c.bg })
  
  -- File type and encoding
  hl("lualine_y_normal", { fg = c.fg, bg = c.bg_highlight })
  hl("lualine_y_insert", { fg = c.fg, bg = c.bg_highlight })
  hl("lualine_y_visual", { fg = c.fg, bg = c.bg_highlight })
  hl("lualine_y_replace", { fg = c.fg, bg = c.bg_highlight })
  hl("lualine_y_command", { fg = c.fg, bg = c.bg_highlight })
  hl("lualine_y_terminal", { fg = c.fg, bg = c.bg_highlight })
  hl("lualine_y_inactive", { fg = c.fg_dim, bg = c.bg_alt })
  
  -- Progress and location
  hl("lualine_z_normal", { fg = c.bg, bg = c.mode_normal, bold = true })
  hl("lualine_z_insert", { fg = c.bg, bg = c.mode_insert, bold = true })
  hl("lualine_z_visual", { fg = c.bg, bg = c.mode_visual, bold = true })
  hl("lualine_z_replace", { fg = c.bg, bg = c.mode_replace, bold = true })
  hl("lualine_z_command", { fg = c.bg, bg = c.mode_command, bold = true })
  hl("lualine_z_terminal", { fg = c.bg, bg = c.function_name, bold = true })
  hl("lualine_z_inactive", { fg = c.fg_dim, bg = c.bg_alt })
  
  -- Transitional highlights
  hl("lualine_transitional_lualine_a_normal_to_lualine_b_normal", { fg = c.mode_normal, bg = c.bg_highlight })
  hl("lualine_transitional_lualine_a_insert_to_lualine_b_insert", { fg = c.mode_insert, bg = c.bg_highlight })
  hl("lualine_transitional_lualine_a_visual_to_lualine_b_visual", { fg = c.mode_visual, bg = c.bg_highlight })
  hl("lualine_transitional_lualine_a_replace_to_lualine_b_replace", { fg = c.mode_replace, bg = c.bg_highlight })
  hl("lualine_transitional_lualine_a_command_to_lualine_b_command", { fg = c.mode_command, bg = c.bg_highlight })
  hl("lualine_transitional_lualine_a_terminal_to_lualine_b_terminal", { fg = c.function_name, bg = c.bg_highlight })
  
  hl("lualine_transitional_lualine_b_normal_to_lualine_c_normal", { fg = c.bg_highlight, bg = c.bg })
  hl("lualine_transitional_lualine_b_insert_to_lualine_c_insert", { fg = c.bg_highlight, bg = c.bg })
  hl("lualine_transitional_lualine_b_visual_to_lualine_c_visual", { fg = c.bg_highlight, bg = c.bg })
  hl("lualine_transitional_lualine_b_replace_to_lualine_c_replace", { fg = c.bg_highlight, bg = c.bg })
  hl("lualine_transitional_lualine_b_command_to_lualine_c_command", { fg = c.bg_highlight, bg = c.bg })
  hl("lualine_transitional_lualine_b_terminal_to_lualine_c_terminal", { fg = c.bg_highlight, bg = c.bg })
  
  hl("lualine_transitional_lualine_c_normal_to_lualine_x_normal", { fg = c.bg, bg = c.bg })
  hl("lualine_transitional_lualine_c_insert_to_lualine_x_insert", { fg = c.bg, bg = c.bg })
  hl("lualine_transitional_lualine_c_visual_to_lualine_x_visual", { fg = c.bg, bg = c.bg })
  hl("lualine_transitional_lualine_c_replace_to_lualine_x_replace", { fg = c.bg, bg = c.bg })
  hl("lualine_transitional_lualine_c_command_to_lualine_x_command", { fg = c.bg, bg = c.bg })
  hl("lualine_transitional_lualine_c_terminal_to_lualine_x_terminal", { fg = c.bg, bg = c.bg })
  
  hl("lualine_transitional_lualine_x_normal_to_lualine_y_normal", { fg = c.bg, bg = c.bg_highlight })
  hl("lualine_transitional_lualine_x_insert_to_lualine_y_insert", { fg = c.bg, bg = c.bg_highlight })
  hl("lualine_transitional_lualine_x_visual_to_lualine_y_visual", { fg = c.bg, bg = c.bg_highlight })
  hl("lualine_transitional_lualine_x_replace_to_lualine_y_replace", { fg = c.bg, bg = c.bg_highlight })
  hl("lualine_transitional_lualine_x_command_to_lualine_y_command", { fg = c.bg, bg = c.bg_highlight })
  hl("lualine_transitional_lualine_x_terminal_to_lualine_y_terminal", { fg = c.bg, bg = c.bg_highlight })
  
  hl("lualine_transitional_lualine_y_normal_to_lualine_z_normal", { fg = c.bg_highlight, bg = c.mode_normal })
  hl("lualine_transitional_lualine_y_insert_to_lualine_z_insert", { fg = c.bg_highlight, bg = c.mode_insert })
  hl("lualine_transitional_lualine_y_visual_to_lualine_z_visual", { fg = c.bg_highlight, bg = c.mode_visual })
  hl("lualine_transitional_lualine_y_replace_to_lualine_z_replace", { fg = c.bg_highlight, bg = c.mode_replace })
  hl("lualine_transitional_lualine_y_command_to_lualine_z_command", { fg = c.bg_highlight, bg = c.mode_command })
  hl("lualine_transitional_lualine_y_terminal_to_lualine_z_terminal", { fg = c.bg_highlight, bg = c.function_name })
  
  -- Special components
  hl("lualine_diagnostics_error", { fg = c.error, bg = c.bg })
  hl("lualine_diagnostics_warn", { fg = c.warning, bg = c.bg })
  hl("lualine_diagnostics_info", { fg = c.info, bg = c.bg })
  hl("lualine_diagnostics_hint", { fg = c.hint, bg = c.bg })
  
  hl("lualine_diff_added", { fg = c.git_add, bg = c.bg })
  hl("lualine_diff_modified", { fg = c.git_change, bg = c.bg })
  hl("lualine_diff_removed", { fg = c.git_delete, bg = c.bg })
end

return M