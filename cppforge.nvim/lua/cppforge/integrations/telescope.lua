-- Telescope.nvim integration for cppforge colorscheme

local M = {}

function M.setup()
  local c = require("cppforge.palette").colors
  
  -- Helper function to set highlight groups
  local function hl(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end
  
  -- Main telescope highlights
  hl("TelescopeNormal", { fg = c.fg, bg = c.bg_alt })
  hl("TelescopeBorder", { fg = c.border, bg = c.bg_alt })
  hl("TelescopeTitle", { fg = c.function_name, bg = c.bg_alt, bold = true })
  
  -- Prompt
  hl("TelescopePromptNormal", { fg = c.fg, bg = c.bg_highlight })
  hl("TelescopePromptBorder", { fg = c.border, bg = c.bg_highlight })
  hl("TelescopePromptTitle", { fg = c.mode_insert, bg = c.bg_highlight, bold = true })
  hl("TelescopePromptPrefix", { fg = c.mode_insert, bg = c.bg_highlight })
  hl("TelescopePromptCounter", { fg = c.fg_dim, bg = c.bg_highlight })
  
  -- Results
  hl("TelescopeResultsNormal", { fg = c.fg, bg = c.bg_alt })
  hl("TelescopeResultsBorder", { fg = c.border, bg = c.bg_alt })
  hl("TelescopeResultsTitle", { fg = c.fg, bg = c.bg_alt, bold = true })
  
  -- Preview
  hl("TelescopePreviewNormal", { fg = c.fg, bg = c.bg })
  hl("TelescopePreviewBorder", { fg = c.border, bg = c.bg })
  hl("TelescopePreviewTitle", { fg = c.info, bg = c.bg, bold = true })
  hl("TelescopePreviewLine", { bg = c.cursor_line })
  hl("TelescopePreviewMatch", { fg = c.match, bold = true })
  
  -- Selection
  hl("TelescopeSelection", { fg = c.fg, bg = c.bg_visual, bold = true })
  hl("TelescopeSelectionCaret", { fg = c.mode_visual, bg = c.bg_visual, bold = true })
  hl("TelescopeMultiSelection", { fg = c.function_name, bg = c.bg_highlight })
  hl("TelescopeMultiIcon", { fg = c.function_name })
  
  -- Matching
  hl("TelescopeMatching", { fg = c.match, bold = true })
  
  -- File type and path highlights
  hl("TelescopeResultsClass", { fg = c.type })
  hl("TelescopeResultsConstant", { fg = c.constant })
  hl("TelescopeResultsField", { fg = c.identifier })
  hl("TelescopeResultsFunction", { fg = c.function_name })
  hl("TelescopeResultsMethod", { fg = c.function_name })
  hl("TelescopeResultsOperator", { fg = c.operator })
  hl("TelescopeResultsStruct", { fg = c.type })
  hl("TelescopeResultsVariable", { fg = c.identifier })
  hl("TelescopeResultsLineNr", { fg = c.line_number })
  hl("TelescopeResultsIdentifier", { fg = c.namespace_scope })
  hl("TelescopeResultsNumber", { fg = c.number })
  hl("TelescopeResultsComment", { fg = c.comment })
  hl("TelescopeResultsSpecialComment", { fg = c.comment, bold = true })
  
  -- File browser specific
  hl("TelescopeResultsDiffAdd", { fg = c.git_add })
  hl("TelescopeResultsDiffChange", { fg = c.git_change })
  hl("TelescopeResultsDiffDelete", { fg = c.git_delete })
  hl("TelescopeResultsDiffUntracked", { fg = c.hint })
end

return M