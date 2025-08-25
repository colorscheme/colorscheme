-- Noice.nvim integration for cppforge colorscheme

local M = {}

function M.setup()
  local c = require("cppforge.palette").colors
  
  -- Helper function to set highlight groups
  local function hl(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end
  
  -- Command line highlights
  hl("NoiceCmdline", { fg = c.fg, bg = c.bg_alt })
  hl("NoiceCmdlineIcon", { fg = c.mode_command })
  hl("NoiceCmdlineIconCmdline", { fg = c.mode_command })
  hl("NoiceCmdlineIconFilter", { fg = c.function_name })
  hl("NoiceCmdlineIconHelp", { fg = c.info })
  hl("NoiceCmdlineIconIncRename", { fg = c.warning })
  hl("NoiceCmdlineIconInput", { fg = c.mode_insert })
  hl("NoiceCmdlineIconLua", { fg = c.mode_normal })
  hl("NoiceCmdlineIconSearch", { fg = c.match })
  hl("NoiceCmdlinePopup", { fg = c.fg, bg = c.bg_alt })
  hl("NoiceCmdlinePopupBorder", { fg = c.border, bg = c.bg_alt })
  hl("NoiceCmdlinePopupTitle", { fg = c.function_name, bg = c.bg_alt, bold = true })
  
  -- Completion menu
  hl("NoiceCompletionItemKindDefault", { fg = c.fg })
  hl("NoiceCompletionItemKindKeyword", { fg = c.keyword })
  hl("NoiceCompletionItemKindVariable", { fg = c.identifier })
  hl("NoiceCompletionItemKindConstant", { fg = c.constant })
  hl("NoiceCompletionItemKindReference", { fg = c.type })
  hl("NoiceCompletionItemKindValue", { fg = c.constant })
  hl("NoiceCompletionItemKindFunction", { fg = c.function_name })
  hl("NoiceCompletionItemKindMethod", { fg = c.function_name })
  hl("NoiceCompletionItemKindConstructor", { fg = c.function_name })
  hl("NoiceCompletionItemKindClass", { fg = c.type })
  hl("NoiceCompletionItemKindInterface", { fg = c.type })
  hl("NoiceCompletionItemKindStruct", { fg = c.type })
  hl("NoiceCompletionItemKindEvent", { fg = c.type })
  hl("NoiceCompletionItemKindEnum", { fg = c.type })
  hl("NoiceCompletionItemKindUnit", { fg = c.type })
  hl("NoiceCompletionItemKindModule", { fg = c.namespace_scope })
  
  -- Popup notifications
  hl("NoicePopup", { fg = c.fg, bg = c.bg_alt })
  hl("NoicePopupBorder", { fg = c.border, bg = c.bg_alt })
  
  -- Messages
  hl("NoiceConfirm", { fg = c.fg, bg = c.bg_alt })
  hl("NoiceConfirmBorder", { fg = c.border, bg = c.bg_alt })
  
  -- Progress notifications
  hl("NoiceLspProgressTitle", { fg = c.function_name, bold = true })
  hl("NoiceLspProgressClient", { fg = c.fg_dim })
  hl("NoiceLspProgressSpinner", { fg = c.info })
  
  -- Virtual text
  hl("NoiceVirtualText", { fg = c.fg_dim, italic = true })
  
  -- Mini view
  hl("NoiceMini", { fg = c.fg, bg = c.bg_alt })
  
  -- Split view
  hl("NoiceSplit", { fg = c.fg, bg = c.bg })
  hl("NoiceSplitBorder", { fg = c.border, bg = c.bg })
  
  -- Scrollbar
  hl("NoiceScrollbar", { bg = c.bg_highlight })
  hl("NoiceScrollbarThumb", { bg = c.fg_dim })
  
  -- Format highlights
  hl("NoiceFormatProgressDone", { fg = c.git_add, bg = c.bg_alt, bold = true })
  hl("NoiceFormatProgressTodo", { fg = c.fg_dim, bg = c.bg_alt })
  hl("NoiceFormatTitle", { fg = c.function_name, bold = true })
  hl("NoiceFormatLevel", { fg = c.info })
  hl("NoiceFormatLevelDebug", { fg = c.comment })
  hl("NoiceFormatLevelError", { fg = c.error })
  hl("NoiceFormatLevelInfo", { fg = c.info })
  hl("NoiceFormatLevelOff", { fg = c.fg_dim })
  hl("NoiceFormatLevelTrace", { fg = c.hint })
  hl("NoiceFormatLevelWarn", { fg = c.warning })
  hl("NoiceFormatDate", { fg = c.fg_dim })
  hl("NoiceFormatEvent", { fg = c.namespace_scope })
  hl("NoiceFormatKind", { fg = c.type })
  hl("NoiceFormatConfirm", { fg = c.git_add })
  hl("NoiceFormatConfirmDefault", { fg = c.mode_normal, bold = true })
end

return M