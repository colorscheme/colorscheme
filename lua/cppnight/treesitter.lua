-- CppNight Treesitter Highlights
-- Treesitter-specific highlight groups optimized for C++ syntax

local M = {}
local palette = require('cppnight.palette').colors

M.setup = function()
  local highlights = {
    -- Literals
    ["@string"] = { fg = palette.string },
    ["@string.documentation"] = { fg = palette.comment_doc, italic = true },
    ["@string.regexp"] = { fg = palette.string },
    ["@string.escape"] = { fg = palette.char },
    ["@string.special"] = { fg = palette.char },
    ["@string.special.symbol"] = { fg = palette.char },
    ["@string.special.url"] = { fg = palette.string, underline = true },
    ["@character"] = { fg = palette.char },
    ["@character.special"] = { fg = palette.char },
    ["@number"] = { fg = palette.number },
    ["@number.float"] = { fg = palette.number },
    ["@boolean"] = { fg = palette.boolean },
    
    -- Comments
    ["@comment"] = { fg = palette.comment, italic = true },
    ["@comment.documentation"] = { fg = palette.comment_doc, italic = true },
    ["@comment.error"] = { fg = palette.error, italic = true },
    ["@comment.warning"] = { fg = palette.warning, italic = true },
    ["@comment.todo"] = { fg = palette.warning, bg = palette.bg_highlight, bold = true },
    ["@comment.note"] = { fg = palette.info, italic = true },
    
    -- Variables and identifiers
    ["@variable"] = { fg = palette.identifier },
    ["@variable.builtin"] = { fg = palette.constant },
    ["@variable.parameter"] = { fg = palette.semantic_parameter },
    ["@variable.parameter.builtin"] = { fg = palette.semantic_parameter },
    ["@variable.member"] = { fg = palette.semantic_property },
    
    -- Constants
    ["@constant"] = { fg = palette.constant },
    ["@constant.builtin"] = { fg = palette.constant },
    ["@constant.macro"] = { fg = palette.macro },
    
    -- Modules and namespaces
    ["@module"] = { fg = palette.namespace_name },
    ["@module.builtin"] = { fg = palette.namespace_name },
    ["@namespace"] = { fg = palette.namespace_name },
    
    -- Keywords
    ["@keyword"] = { fg = palette.keyword },
    ["@keyword.coroutine"] = { fg = palette.coroutine },
    ["@keyword.function"] = { fg = palette.keyword },
    ["@keyword.operator"] = { fg = palette.operator },
    ["@keyword.import"] = { fg = palette.preproc },
    ["@keyword.type"] = { fg = palette.type },
    ["@keyword.modifier"] = { fg = palette.keyword },
    ["@keyword.repeat"] = { fg = palette.keyword },
    ["@keyword.return"] = { fg = palette.keyword },
    ["@keyword.debug"] = { fg = palette.warning },
    ["@keyword.exception"] = { fg = palette.keyword },
    ["@keyword.conditional"] = { fg = palette.keyword },
    ["@keyword.conditional.ternary"] = { fg = palette.operator },
    ["@keyword.directive"] = { fg = palette.preproc },
    ["@keyword.directive.define"] = { fg = palette.macro },
    
    -- Functions
    ["@function"] = { fg = palette.function_name },
    ["@function.builtin"] = { fg = palette.function_name },
    ["@function.call"] = { fg = palette.function_name },
    ["@function.macro"] = { fg = palette.macro },
    ["@function.method"] = { fg = palette.semantic_method },
    ["@function.method.call"] = { fg = palette.semantic_method },
    ["@constructor"] = { fg = palette.type },
    ["@operator"] = { fg = palette.operator },
    
    -- Types
    ["@type"] = { fg = palette.type },
    ["@type.builtin"] = { fg = palette.type },
    ["@type.definition"] = { fg = palette.type },
    ["@type.qualifier"] = { fg = palette.keyword },
    
    -- Attributes and annotations
    ["@attribute"] = { fg = palette.attribute },
    ["@attribute.builtin"] = { fg = palette.attribute },
    
    -- Properties and fields
    ["@property"] = { fg = palette.semantic_property },
    ["@field"] = { fg = palette.semantic_property },
    
    -- Punctuation and delimiters
    ["@punctuation.delimiter"] = { fg = palette.delimiter },
    ["@punctuation.bracket"] = { fg = palette.delimiter },
    ["@punctuation.special"] = { fg = palette.delimiter },
    
    -- Tags (for markup languages, but we'll define them)
    ["@tag"] = { fg = palette.type },
    ["@tag.builtin"] = { fg = palette.type },
    ["@tag.attribute"] = { fg = palette.attribute },
    ["@tag.delimiter"] = { fg = palette.delimiter },
    
    -- C++ specific treesitter groups
    ["@type.class.cpp"] = { fg = palette.semantic_class },
    ["@type.struct.cpp"] = { fg = palette.semantic_struct },
    ["@type.enum.cpp"] = { fg = palette.semantic_enum },
    ["@constant.enum.cpp"] = { fg = palette.semantic_enum_member },
    ["@namespace.cpp"] = { fg = palette.namespace_name },
    ["@function.method.cpp"] = { fg = palette.semantic_method },
    ["@variable.member.cpp"] = { fg = palette.semantic_property },
    ["@keyword.operator.cpp"] = { fg = palette.operator },
    ["@keyword.storage.cpp"] = { fg = palette.keyword },
    ["@keyword.modifier.cpp"] = { fg = palette.keyword },
    ["@preproc.cpp"] = { fg = palette.preproc },
    ["@preproc.include.cpp"] = { fg = palette.preproc },
    ["@preproc.define.cpp"] = { fg = palette.macro },
    ["@template.cpp"] = { fg = palette.template },
    ["@concept.cpp"] = { fg = palette.concept },
    
    -- Modern C++ features
    ["@keyword.concept.cpp"] = { fg = palette.concept },
    ["@keyword.requires.cpp"] = { fg = palette.concept },
    ["@keyword.co_await.cpp"] = { fg = palette.coroutine },
    ["@keyword.co_yield.cpp"] = { fg = palette.coroutine },
    ["@keyword.co_return.cpp"] = { fg = palette.coroutine },
    ["@keyword.constexpr.cpp"] = { fg = palette.keyword },
    ["@keyword.consteval.cpp"] = { fg = palette.keyword },
    ["@keyword.constinit.cpp"] = { fg = palette.keyword },
    ["@keyword.noexcept.cpp"] = { fg = palette.keyword },
    ["@keyword.decltype.cpp"] = { fg = palette.type },
    ["@keyword.auto.cpp"] = { fg = palette.type },
    
    -- Lambda expressions
    ["@punctuation.bracket.lambda.cpp"] = { fg = palette.operator },
    ["@operator.lambda.cpp"] = { fg = palette.operator },
    
    -- Template parameters
    ["@type.template.cpp"] = { fg = palette.template },
    ["@parameter.template.cpp"] = { fg = palette.template },
    
    -- Scope resolution
    ["@operator.scope.cpp"] = { fg = palette.operator },
    ["@punctuation.accessor.cpp"] = { fg = palette.operator },
    
    -- Memory management
    ["@keyword.new.cpp"] = { fg = palette.keyword },
    ["@keyword.delete.cpp"] = { fg = palette.keyword },
    
    -- Cast operators
    ["@function.cast.cpp"] = { fg = palette.type },
    ["@keyword.cast.cpp"] = { fg = palette.type },
    
    -- Error and warning highlights
    ["@error"] = { fg = palette.error },
    ["@warning"] = { fg = palette.warning },
    
    -- Spell checking in comments and strings
    ["@spell"] = { sp = palette.error, undercurl = true },
    ["@nospell"] = {},
    
    -- Markup (for documentation)
    ["@markup.strong"] = { bold = true },
    ["@markup.italic"] = { italic = true },
    ["@markup.strikethrough"] = { strikethrough = true },
    ["@markup.underline"] = { underline = true },
    ["@markup.heading"] = { fg = palette.function_name, bold = true },
    ["@markup.quote"] = { fg = palette.comment, italic = true },
    ["@markup.math"] = { fg = palette.number },
    ["@markup.link"] = { fg = palette.string, underline = true },
    ["@markup.link.label"] = { fg = palette.type },
    ["@markup.link.url"] = { fg = palette.string, underline = true },
    ["@markup.raw"] = { fg = palette.string },
    ["@markup.raw.block"] = { fg = palette.string },
    ["@markup.list"] = { fg = palette.operator },
    ["@markup.list.checked"] = { fg = palette.git_add },
    ["@markup.list.unchecked"] = { fg = palette.fg_dark },
    
    -- Diff highlighting
    ["@diff.plus"] = { fg = palette.git_add },
    ["@diff.minus"] = { fg = palette.git_delete },
    ["@diff.delta"] = { fg = palette.git_change },
  }
  
  -- Apply all treesitter highlights
  for group, opts in pairs(highlights) do
    vim.api.nvim_set_hl(0, group, opts)
  end
end

return M