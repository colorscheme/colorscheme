local M = {}

function M.get(p, opts)
  return {
    -- bufferline.nvim
    BufferLineFill = { bg = p.bg_alt },
    BufferLineBackground = { fg = p.fg_muted, bg = p.bg_alt },
    BufferLineBufferSelected = { fg = p.fg, bg = p.bg, bold = true },
    BufferLineSeparator = { fg = p.border, bg = p.bg_alt },
    BufferLineIndicatorSelected = { fg = p.blue, bg = p.bg },

    -- lualine.nvim (inherits StatusLine); add accents
    LualineModeNormal = { fg = p.bg, bg = p.blue, bold = true },
    LualineModeInsert = { fg = p.bg, bg = p.green, bold = true },
    LualineModeVisual = { fg = p.bg, bg = p.purple, bold = true },
    LualineModeReplace = { fg = p.bg, bg = p.red, bold = true },
    LualineModeCommand = { fg = p.bg, bg = p.yellow, bold = true },

    -- noice.nvim
    NoiceCmdlinePopup = { fg = p.fg, bg = p.bg_float },
    NoiceCmdlinePopupBorder = { fg = p.border, bg = p.bg_float },
    NoiceCmdlineIcon = { fg = p.blue },
    NoiceLspProgressTitle = { fg = p.teal, bold = true },

    -- trouble.nvim
    TroubleNormal = { fg = p.fg, bg = p.bg_float },
    TroubleText = { fg = p.fg },
    TroubleCount = { fg = p.blue, bold = true },
    TroubleFoldIcon = { fg = p.fg_muted },

    -- nui.nvim uses base Float groups

    -- snacks.nvim (pickers)
    SnacksPicker = { fg = p.fg, bg = p.bg_float },
    SnacksPickerBorder = { fg = p.border, bg = p.bg_float },
    SnacksPickerMatch = { fg = p.orange, bold = true },

    -- flash.nvim
    FlashBackdrop = { fg = p.fg_muted },
    FlashLabel = { fg = p.bg, bg = p.orange, bold = true },
    FlashMatch = { fg = p.bg, bg = p.blue, bold = true },

    -- mini.nvim
    MiniIndentscopeSymbol = { fg = p.purple },
    MiniIndentscopePrefix = { nocombine = true },
    MiniJump = { fg = p.bg, bg = p.yellow, bold = true },
    MiniStarterCurrent = { fg = p.blue },

    -- ts-comments.nvim (ensure comment link)
    TSComment = { link = "Comment" },

    -- which-key.nvim
    WhichKey = { fg = p.blue, bold = true },
    WhichKeyGroup = { fg = p.purple },
    WhichKeyDesc = { fg = p.fg },
    WhichKeySeparator = { fg = p.fg_muted },
    WhichKeyFloat = { bg = p.bg_float },

    -- Treesitter core is defined elsewhere

    -- LSP/mason
    MasonNormal = { fg = p.fg, bg = p.bg_float },
    MasonMuted = { fg = p.fg_muted, bg = p.bg_float },
    MasonHeader = { fg = p.bg, bg = p.blue, bold = true },
    MasonHeaderSecondary = { fg = p.bg, bg = p.purple, bold = true },

    -- Completion (blink.cmp)
    BlinkCmpMenu = { fg = p.fg, bg = p.bg_float },
    BlinkCmpMenuBorder = { fg = p.border, bg = p.bg_float },
    BlinkCmpMenuSelection = { fg = p.fg, bg = p.bg_visual },
    BlinkCmpKind = { fg = p.teal },
    BlinkCmpLabelDeprecated = { fg = p.fg_muted, strikethrough = true },

    -- Snippets (friendly-snippets: no special groups)

    -- Formatting/Linting
    NvimLintVirtualTextError = { fg = p.error },
    NvimLintVirtualTextWarning = { fg = p.warn },

    -- gitsigns.nvim
    GitSignsAdd = { fg = p.git_add },
    GitSignsChange = { fg = p.git_change },
    GitSignsDelete = { fg = p.git_delete },

    -- persistence.nvim (mostly UI defaults)

    -- utils
    GrugFarTitle = { fg = p.blue, bold = true },
    GrugFarInput = { fg = p.fg, bg = p.bg_float },
    GrugFarBorder = { fg = p.border, bg = p.bg_float },

    -- devicons typically set by plugin; keep subtle defaults
    DevIconDefault = { fg = p.fg_muted },

    -- lazydev.nvim
    LazyDevDoc = { fg = p.fg, bg = p.bg_float },

    -- nvim-ts-autotag
    TSTag = { link = "Tag" },
    TSTagDelimiter = { link = "Delimiter" },

    -- todo-comments.nvim
    TodoBgFIX = { fg = p.bg, bg = p.red, bold = true },
    TodoBgTODO = { fg = p.bg, bg = p.blue, bold = true },
    TodoBgHACK = { fg = p.bg, bg = p.orange, bold = true },
    TodoBgWARN = { fg = p.bg, bg = p.warn, bold = true },
    TodoBgNOTE = { fg = p.bg, bg = p.teal, bold = true },
    TodoSignFIX = { fg = p.red },
    TodoSignTODO = { fg = p.blue },
    TodoSignHACK = { fg = p.orange },
    TodoSignWARN = { fg = p.warn },
    TodoSignNOTE = { fg = p.teal },
  }
end

return M

