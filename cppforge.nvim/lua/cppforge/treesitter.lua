-- Treesitter highlight groups for cppforge colorscheme
-- Optimized for C++ syntax with modern language features

local M = {}

function M.setup()
  local c = require("cppforge.palette").colors
  
  -- Helper function to set highlight groups
  local function hl(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end
  
  -- Comments
  hl("@comment", { fg = c.comment, italic = true })
  hl("@comment.documentation", { fg = c.comment, italic = true, bold = true })
  hl("@comment.todo", { fg = c.bg, bg = c.warning, bold = true })
  hl("@comment.note", { fg = c.bg, bg = c.info, bold = true })
  hl("@comment.warning", { fg = c.bg, bg = c.warning, bold = true })
  hl("@comment.error", { fg = c.bg, bg = c.error, bold = true })
  
  -- Constants
  hl("@constant", { fg = c.constant })
  hl("@constant.builtin", { fg = c.constant, bold = true })
  hl("@constant.macro", { fg = c.macro })
  hl("@string", { fg = c.string })
  hl("@string.escape", { fg = c.constant, bold = true })
  hl("@string.special", { fg = c.constant })
  hl("@character", { fg = c.string })
  hl("@character.special", { fg = c.constant })
  hl("@number", { fg = c.number })
  hl("@number.float", { fg = c.number })
  hl("@boolean", { fg = c.constant, bold = true })
  
  -- Functions
  hl("@function", { fg = c.function_name })
  hl("@function.builtin", { fg = c.function_name, bold = true })
  hl("@function.call", { fg = c.function_name })
  hl("@function.macro", { fg = c.macro })
  hl("@function.method", { fg = c.function_name })
  hl("@function.method.call", { fg = c.function_name })
  hl("@constructor", { fg = c.function_name, bold = true })
  hl("@operator", { fg = c.operator })
  
  -- Keywords
  hl("@keyword", { fg = c.keyword, bold = true })
  hl("@keyword.function", { fg = c.keyword, bold = true })
  hl("@keyword.operator", { fg = c.operator, bold = true })
  hl("@keyword.return", { fg = c.keyword, bold = true })
  hl("@keyword.conditional", { fg = c.keyword, bold = true })
  hl("@keyword.repeat", { fg = c.keyword, bold = true })
  hl("@keyword.exception", { fg = c.keyword, bold = true })
  hl("@keyword.import", { fg = c.preproc, bold = true })
  hl("@keyword.storage", { fg = c.keyword, bold = true })
  hl("@keyword.modifier", { fg = c.keyword })
  
  -- C++ specific keywords
  hl("@keyword.coroutine", { fg = c.coroutine, bold = true })
  hl("@keyword.directive", { fg = c.preproc })
  hl("@keyword.directive.define", { fg = c.macro })
  
  -- Conditional compilation
  hl("@preproc", { fg = c.preproc })
  hl("@include", { fg = c.preproc })
  hl("@define", { fg = c.macro })
  
  -- Types
  hl("@type", { fg = c.type })
  hl("@type.builtin", { fg = c.type, bold = true })
  hl("@type.definition", { fg = c.type, bold = true })
  hl("@type.qualifier", { fg = c.keyword })
  hl("@storageclass", { fg = c.keyword })
  hl("@attribute", { fg = c.attribute })
  hl("@field", { fg = c.identifier })
  hl("@property", { fg = c.identifier })
  
  -- Variables
  hl("@variable", { fg = c.identifier })
  hl("@variable.builtin", { fg = c.constant, bold = true })
  hl("@variable.parameter", { fg = c.identifier, italic = true })
  hl("@variable.member", { fg = c.identifier })
  
  -- Namespaces and modules
  hl("@namespace", { fg = c.namespace_scope })
  hl("@module", { fg = c.namespace_scope })
  hl("@scope", { fg = c.namespace_scope })
  
  -- Punctuation
  hl("@punctuation.delimiter", { fg = c.punctuation })
  hl("@punctuation.bracket", { fg = c.punctuation })
  hl("@punctuation.special", { fg = c.operator })
  
  -- Tags (for documentation)
  hl("@tag", { fg = c.type })
  hl("@tag.attribute", { fg = c.attribute })
  hl("@tag.delimiter", { fg = c.punctuation })
  
  -- C++ specific Treesitter groups
  hl("@type.class.cpp", { fg = c.type, bold = true })
  hl("@type.struct.cpp", { fg = c.type, bold = true })
  hl("@type.enum.cpp", { fg = c.type, bold = true })
  hl("@type.union.cpp", { fg = c.type, bold = true })
  hl("@type.template.cpp", { fg = c.template, bold = true })
  
  hl("@namespace.cpp", { fg = c.namespace_scope })
  hl("@namespace.std.cpp", { fg = c.namespace_scope, italic = true })
  
  hl("@function.method.cpp", { fg = c.function_name })
  hl("@function.method.call.cpp", { fg = c.function_name })
  hl("@constructor.cpp", { fg = c.function_name, bold = true })
  hl("@destructor.cpp", { fg = c.function_name, bold = true })
  
  hl("@operator.cpp", { fg = c.operator })
  hl("@operator.new.cpp", { fg = c.keyword, bold = true })
  hl("@operator.delete.cpp", { fg = c.keyword, bold = true })
  hl("@operator.sizeof.cpp", { fg = c.keyword, bold = true })
  hl("@operator.alignof.cpp", { fg = c.keyword, bold = true })
  hl("@operator.typeid.cpp", { fg = c.keyword, bold = true })
  
  hl("@keyword.virtual.cpp", { fg = c.keyword, bold = true })
  hl("@keyword.override.cpp", { fg = c.keyword, bold = true })
  hl("@keyword.final.cpp", { fg = c.keyword, bold = true })
  hl("@keyword.explicit.cpp", { fg = c.keyword, bold = true })
  hl("@keyword.inline.cpp", { fg = c.keyword })
  hl("@keyword.static.cpp", { fg = c.keyword })
  hl("@keyword.extern.cpp", { fg = c.keyword })
  hl("@keyword.constexpr.cpp", { fg = c.keyword, bold = true })
  hl("@keyword.consteval.cpp", { fg = c.keyword, bold = true })
  hl("@keyword.constinit.cpp", { fg = c.keyword, bold = true })
  hl("@keyword.mutable.cpp", { fg = c.keyword })
  hl("@keyword.volatile.cpp", { fg = c.keyword })
  hl("@keyword.const.cpp", { fg = c.keyword })
  hl("@keyword.noexcept.cpp", { fg = c.keyword })
  hl("@keyword.decltype.cpp", { fg = c.keyword, bold = true })
  hl("@keyword.auto.cpp", { fg = c.keyword, bold = true })
  
  -- Modern C++ features (C++11 and later)
  hl("@keyword.nullptr.cpp", { fg = c.constant, bold = true })
  hl("@keyword.thread_local.cpp", { fg = c.keyword })
  hl("@keyword.alignas.cpp", { fg = c.keyword })
  
  -- C++17 features
  hl("@keyword.if.cpp", { fg = c.keyword, bold = true }) -- if constexpr
  
  -- C++20 features
  hl("@keyword.concept.cpp", { fg = c.concept, bold = true })
  hl("@keyword.requires.cpp", { fg = c.concept, bold = true })
  hl("@keyword.co_await.cpp", { fg = c.coroutine, bold = true })
  hl("@keyword.co_yield.cpp", { fg = c.coroutine, bold = true })
  hl("@keyword.co_return.cpp", { fg = c.coroutine, bold = true })
  
  -- Template syntax
  hl("@keyword.template.cpp", { fg = c.template, bold = true })
  hl("@keyword.typename.cpp", { fg = c.template, bold = true })
  hl("@type.template_parameter.cpp", { fg = c.template, italic = true })
  hl("@constant.template.cpp", { fg = c.template })
  
  -- Lambda expressions
  hl("@function.lambda.cpp", { fg = c.lambda, bold = true })
  hl("@punctuation.lambda.cpp", { fg = c.lambda })
  
  -- Attributes (C++11 style [[attr]])
  hl("@attribute.cpp", { fg = c.attribute })
  hl("@attribute.deprecated.cpp", { fg = c.warning, bold = true })
  hl("@attribute.nodiscard.cpp", { fg = c.warning, bold = true })
  hl("@attribute.maybe_unused.cpp", { fg = c.attribute })
  hl("@attribute.fallthrough.cpp", { fg = c.attribute })
  hl("@attribute.likely.cpp", { fg = c.attribute })
  hl("@attribute.unlikely.cpp", { fg = c.attribute })
  
  -- Access specifiers
  hl("@keyword.access.cpp", { fg = c.keyword, bold = true }) -- public, private, protected
  
  -- C++ STL highlighting
  hl("@namespace.std.cpp", { fg = c.namespace_scope, italic = true })
  hl("@type.std.cpp", { fg = c.type })
  hl("@function.std.cpp", { fg = c.function_name })
  
  -- Smart pointers and containers
  hl("@type.unique_ptr.cpp", { fg = c.type, bold = true })
  hl("@type.shared_ptr.cpp", { fg = c.type, bold = true })
  hl("@type.weak_ptr.cpp", { fg = c.type, bold = true })
  hl("@type.vector.cpp", { fg = c.type, bold = true })
  hl("@type.string.cpp", { fg = c.type, bold = true })
  
  -- Documentation comments (Doxygen style)
  hl("@comment.doxygen.cpp", { fg = c.comment, italic = true, bold = true })
  hl("@keyword.doxygen.cpp", { fg = c.info, bold = true })
  
  -- Misc
  hl("@text", { fg = c.fg })
  hl("@text.strong", { fg = c.fg, bold = true })
  hl("@text.emphasis", { fg = c.fg, italic = true })
  hl("@text.underline", { fg = c.fg, underline = true })
  hl("@text.strike", { fg = c.fg, strikethrough = true })
  hl("@text.title", { fg = c.function_name, bold = true })
  hl("@text.literal", { fg = c.string })
  hl("@text.uri", { fg = c.info, underline = true })
  hl("@text.reference", { fg = c.constant })
  
  -- Spell
  hl("@spell", { fg = c.fg })
  hl("@nospell", { fg = c.fg })
end

return M