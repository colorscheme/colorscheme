-- CppNight integration for noice.nvim

local M = {}
local palette = require('cppnight.palette').colors

M.setup = function()
  local highlights = {
    -- Noice command line
    NoiceCmdline = { fg = palette.fg, bg = palette.bg_alt },
    NoiceCmdlineIcon = { fg = palette.function_name },
    NoiceCmdlineIconCalculator = { fg = palette.number },
    NoiceCmdlineIconCmdline = { fg = palette.function_name },
    NoiceCmdlineIconFilter = { fg = palette.type },
    NoiceCmdlineIconHelp = { fg = palette.info },
    NoiceCmdlineIconIncRename = { fg = palette.warning },
    NoiceCmdlineIconInput = { fg = palette.fg },
    NoiceCmdlineIconLua = { fg = palette.type },
    NoiceCmdlineIconSearch = { fg = palette.search },
    NoiceCmdlinePopup = { fg = palette.fg, bg = palette.bg_alt },
    NoiceCmdlinePopupBorder = { fg = palette.fg_dark, bg = palette.bg_alt },
    NoiceCmdlinePopupBorderCalculator = { fg = palette.number, bg = palette.bg_alt },
    NoiceCmdlinePopupBorderCmdline = { fg = palette.function_name, bg = palette.bg_alt },
    NoiceCmdlinePopupBorderFilter = { fg = palette.type, bg = palette.bg_alt },
    NoiceCmdlinePopupBorderHelp = { fg = palette.info, bg = palette.bg_alt },
    NoiceCmdlinePopupBorderIncRename = { fg = palette.warning, bg = palette.bg_alt },
    NoiceCmdlinePopupBorderInput = { fg = palette.fg, bg = palette.bg_alt },
    NoiceCmdlinePopupBorderLua = { fg = palette.type, bg = palette.bg_alt },
    NoiceCmdlinePopupBorderSearch = { fg = palette.search, bg = palette.bg_alt },
    NoiceCmdlinePopupTitle = { fg = palette.function_name, bg = palette.bg_alt, bold = true },
    
    -- Completion menu
    NoiceCompletionItemKindDefault = { fg = palette.fg },
    NoiceCompletionItemKindKeyword = { fg = palette.keyword },
    NoiceCompletionItemKindVariable = { fg = palette.identifier },
    NoiceCompletionItemKindConstant = { fg = palette.constant },
    NoiceCompletionItemKindReference = { fg = palette.namespace_name },
    NoiceCompletionItemKindValue = { fg = palette.constant },
    NoiceCompletionItemKindFunction = { fg = palette.function_name },
    NoiceCompletionItemKindMethod = { fg = palette.semantic_method },
    NoiceCompletionItemKindConstructor = { fg = palette.type },
    NoiceCompletionItemKindClass = { fg = palette.semantic_class },
    NoiceCompletionItemKindInterface = { fg = palette.semantic_interface },
    NoiceCompletionItemKindStruct = { fg = palette.semantic_struct },
    NoiceCompletionItemKindEvent = { fg = palette.warning },
    NoiceCompletionItemKindEnum = { fg = palette.semantic_enum },
    NoiceCompletionItemKindUnit = { fg = palette.number },
    NoiceCompletionItemKindModule = { fg = palette.namespace_name },
    NoiceCompletionItemKindProperty = { fg = palette.semantic_property },
    NoiceCompletionItemKindField = { fg = palette.semantic_property },
    NoiceCompletionItemKindTypeParameter = { fg = palette.template },
    NoiceCompletionItemKindEnumMember = { fg = palette.semantic_enum_member },
    NoiceCompletionItemKindOperator = { fg = palette.operator },
    NoiceCompletionItemKindSnippet = { fg = palette.string },
    
    -- Confirm dialog
    NoiceConfirm = { fg = palette.fg, bg = palette.bg_alt },
    NoiceConfirmBorder = { fg = palette.fg_dark, bg = palette.bg_alt },
    
    -- Format messages
    NoiceFormatConfirm = { fg = palette.function_name },
    NoiceFormatConfirmDefault = { fg = palette.fg },
    NoiceFormatDate = { fg = palette.number },
    NoiceFormatEvent = { fg = palette.warning },
    NoiceFormatKind = { fg = palette.type },
    NoiceFormatLevelDebug = { fg = palette.comment },
    NoiceFormatLevelError = { fg = palette.error },
    NoiceFormatLevelInfo = { fg = palette.info },
    NoiceFormatLevelOff = { fg = palette.fg_dark },
    NoiceFormatLevelTrace = { fg = palette.comment },
    NoiceFormatLevelWarn = { fg = palette.warning },
    NoiceFormatProgressDone = { fg = palette.git_add, bg = palette.bg_highlight },
    NoiceFormatProgressTodo = { fg = palette.fg_dark, bg = palette.bg_highlight },
    NoiceFormatTitle = { fg = palette.function_name, bold = true },
    
    -- LSP progress
    NoiceLspProgressClient = { fg = palette.type },
    NoiceLspProgressSpinner = { fg = palette.function_name },
    NoiceLspProgressTitle = { fg = palette.fg },
    
    -- Mini view
    NoiceMini = { fg = palette.fg, bg = palette.bg_alt },
    
    -- Popups
    NoicePopup = { fg = palette.fg, bg = palette.bg_alt },
    NoicePopupBorder = { fg = palette.fg_dark, bg = palette.bg_alt },
    
    -- Popupmenu
    NoicePopupmenu = { fg = palette.fg, bg = palette.bg_alt },
    NoicePopupmenuBorder = { fg = palette.fg_dark, bg = palette.bg_alt },
    NoicePopupmenuMatch = { fg = palette.function_name, bold = true },
    NoicePopupmenuSelected = { fg = palette.bg, bg = palette.function_name },
    
    -- Scrollbar
    NoiceScrollbar = { bg = palette.bg_highlight },
    NoiceScrollbarThumb = { bg = palette.fg_dark },
    
    -- Split view
    NoiceSplit = { fg = palette.fg, bg = palette.bg },
    NoiceSplitBorder = { fg = palette.fg_dark, bg = palette.bg },
    
    -- Virtual text
    NoiceVirtualText = { fg = palette.comment, italic = true },
  }
  
  -- Apply all highlights
  for group, opts in pairs(highlights) do
    vim.api.nvim_set_hl(0, group, opts)
  end
end

return M