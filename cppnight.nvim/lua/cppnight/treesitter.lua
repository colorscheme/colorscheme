-- lua/cppnight/treesitter.lua
-- Treesitter highlight groups optimized for C++ development

local M = {}
local palette = require('cppnight.palette').colors

-- Apply highlight group with optional styles
local function hl(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

M.setup = function()
  -- General language constructs
  hl("@comment", { fg = palette.comment, italic = true })
  hl("@comment.documentation", { fg = palette.comment, italic = true, bold = true })
  hl("@comment.error", { fg = palette.error, italic = true })
  hl("@comment.warning", { fg = palette.warning, italic = true })
  hl("@comment.todo", { fg = palette.warning, italic = true, bold = true })
  hl("@comment.note", { fg = palette.info, italic = true })
  
  -- Constants
  hl("@constant", { fg = palette.constant })
  hl("@constant.builtin", { fg = palette.constant, bold = true })
  hl("@constant.macro", { fg = palette.macro })
  
  -- Strings and characters
  hl("@string", { fg = palette.string })
  hl("@string.documentation", { fg = palette.string, italic = true })
  hl("@string.regexp", { fg = palette.regex })
  hl("@string.escape", { fg = palette.escape })
  hl("@string.special", { fg = palette.escape })
  hl("@string.special.symbol", { fg = palette.constant })
  hl("@string.special.url", { fg = palette.url, underline = true })
  hl("@character", { fg = palette.string })
  hl("@character.special", { fg = palette.escape })
  
  -- Numbers
  hl("@number", { fg = palette.number })
  hl("@number.float", { fg = palette.number })
  
  -- Booleans
  hl("@boolean", { fg = palette.constant })
  
  -- Functions
  hl("@function", { fg = palette.func })
  hl("@function.builtin", { fg = palette.func, bold = true })
  hl("@function.call", { fg = palette.func })
  hl("@function.macro", { fg = palette.macro })
  hl("@function.method", { fg = palette.func })
  hl("@function.method.call", { fg = palette.func })
  hl("@constructor", { fg = palette.func, bold = true })
  hl("@operator", { fg = palette.operator })
  
  -- Keywords
  hl("@keyword", { fg = palette.keyword })
  hl("@keyword.conditional", { fg = palette.keyword })
  hl("@keyword.repeat", { fg = palette.keyword })
  hl("@keyword.debug", { fg = palette.keyword })
  hl("@keyword.exception", { fg = palette.keyword })
  hl("@keyword.import", { fg = palette.preproc })
  hl("@keyword.export", { fg = palette.preproc })
  hl("@keyword.modifier", { fg = palette.keyword })
  hl("@keyword.operator", { fg = palette.operator })
  hl("@keyword.return", { fg = palette.keyword })
  hl("@keyword.function", { fg = palette.keyword })
  hl("@keyword.storage", { fg = palette.keyword })
  
  -- Types
  hl("@type", { fg = palette.type })
  hl("@type.builtin", { fg = palette.type, bold = true })
  hl("@type.definition", { fg = palette.type })
  hl("@type.qualifier", { fg = palette.keyword })
  
  -- Variables and identifiers
  hl("@variable", { fg = palette.identifier })
  hl("@variable.builtin", { fg = palette.constant })
  hl("@variable.parameter", { fg = palette.identifier, italic = true })
  hl("@variable.member", { fg = palette.identifier })
  
  -- Properties and fields
  hl("@property", { fg = palette.identifier })
  hl("@field", { fg = palette.identifier })
  
  -- Punctuation and delimiters
  hl("@punctuation.delimiter", { fg = palette.delimiter })
  hl("@punctuation.bracket", { fg = palette.delimiter })
  hl("@punctuation.special", { fg = palette.operator })
  
  -- Preprocessor
  hl("@preproc", { fg = palette.preproc })
  hl("@include", { fg = palette.preproc })
  hl("@define", { fg = palette.macro })
  
  -- Namespaces and modules
  hl("@namespace", { fg = palette.namespace })
  hl("@module", { fg = palette.namespace })
  
  -- Labels
  hl("@label", { fg = palette.keyword })
  
  -- Tags (for markup languages, but can be useful)
  hl("@tag", { fg = palette.func })
  hl("@tag.attribute", { fg = palette.identifier })
  hl("@tag.delimiter", { fg = palette.delimiter })
  
  -- C++ specific treesitter highlights
  hl("@type.cpp", { fg = palette.type })
  hl("@keyword.cpp", { fg = palette.keyword })
  hl("@function.cpp", { fg = palette.func })
  hl("@operator.cpp", { fg = palette.operator })
  hl("@namespace.cpp", { fg = palette.namespace })
  
  -- C++ specific constructs
  hl("@storageclass.cpp", { fg = palette.keyword })
  hl("@constant.cpp", { fg = palette.constant })
  hl("@preproc.cpp", { fg = palette.preproc })
  hl("@include.cpp", { fg = palette.preproc })
  hl("@define.cpp", { fg = palette.macro })
  
  -- Template-related highlights
  hl("@type.qualifier.cpp", { fg = palette.keyword })
  hl("@keyword.modifier.cpp", { fg = palette.keyword })
  
  -- Modern C++ features (C++11 and later)
  -- Auto keyword
  hl("@keyword.storage.type.auto.cpp", { fg = palette.auto_keyword })
  
  -- Lambda expressions
  hl("@punctuation.special.lambda.cpp", { fg = palette.lambda })
  
  -- Concepts (C++20)
  hl("@keyword.concept.cpp", { fg = palette.concept })
  hl("@type.concept.cpp", { fg = palette.concept })
  
  -- Coroutines (C++20)
  hl("@keyword.coroutine.cpp", { fg = palette.coroutine })
  
  -- Modules (C++20)
  hl("@keyword.module.cpp", { fg = palette.preproc })
  hl("@keyword.import.cpp", { fg = palette.preproc })
  hl("@keyword.export.cpp", { fg = palette.preproc })
  
  -- Attributes (C++11)
  hl("@attribute.cpp", { fg = palette.macro })
  hl("@punctuation.bracket.attribute.cpp", { fg = palette.delimiter })
  
  -- Structured bindings (C++17)
  hl("@variable.structured_binding.cpp", { fg = palette.identifier, italic = true })
  
  -- Range-based for loop
  hl("@keyword.repeat.ranged.cpp", { fg = palette.keyword })
  
  -- Smart pointers and RAII
  hl("@type.smart_pointer.cpp", { fg = palette.type, bold = true })
  
  -- STL-specific highlights
  hl("@namespace.std.cpp", { fg = palette.namespace, bold = true })
  hl("@type.container.cpp", { fg = palette.type })
  hl("@function.algorithm.cpp", { fg = palette.func })
  hl("@type.iterator.cpp", { fg = palette.type })
  
  -- Exception handling
  hl("@keyword.exception.cpp", { fg = palette.keyword })
  hl("@type.exception.cpp", { fg = palette.type })
  
  -- Memory management
  hl("@keyword.operator.new.cpp", { fg = palette.operator })
  hl("@keyword.operator.delete.cpp", { fg = palette.operator })
  
  -- Cast operators
  hl("@function.cast.cpp", { fg = palette.operator, bold = true })
  
  -- Special member functions
  hl("@function.constructor.cpp", { fg = palette.func, bold = true })
  hl("@function.destructor.cpp", { fg = palette.func, bold = true })
  hl("@function.operator.cpp", { fg = palette.operator })
  
  -- Access specifiers
  hl("@keyword.access.cpp", { fg = palette.keyword, bold = true })
  
  -- Virtual and override
  hl("@keyword.virtual.cpp", { fg = palette.keyword })
  hl("@keyword.override.cpp", { fg = palette.keyword })
  hl("@keyword.final.cpp", { fg = palette.keyword })
  
  -- Const and mutable
  hl("@keyword.qualifier.const.cpp", { fg = palette.keyword })
  hl("@keyword.qualifier.mutable.cpp", { fg = palette.keyword })
  hl("@keyword.qualifier.volatile.cpp", { fg = palette.keyword })
  
  -- Static and extern
  hl("@keyword.storage.static.cpp", { fg = palette.keyword })
  hl("@keyword.storage.extern.cpp", { fg = palette.keyword })
  hl("@keyword.storage.thread_local.cpp", { fg = palette.keyword })
  
  -- Inline and constexpr
  hl("@keyword.inline.cpp", { fg = palette.keyword })
  hl("@keyword.constexpr.cpp", { fg = palette.keyword })
  hl("@keyword.consteval.cpp", { fg = palette.keyword })
  hl("@keyword.constinit.cpp", { fg = palette.keyword })
  
  -- Friend
  hl("@keyword.friend.cpp", { fg = palette.keyword })
  
  -- Using and typedef
  hl("@keyword.using.cpp", { fg = palette.keyword })
  hl("@keyword.typedef.cpp", { fg = palette.keyword })
  
  -- Template keywords
  hl("@keyword.template.cpp", { fg = palette.template })
  hl("@keyword.typename.cpp", { fg = palette.template })
  hl("@type.template_parameter.cpp", { fg = palette.template })
  
  -- Generic programming
  hl("@type.parameter.pack.cpp", { fg = palette.template, italic = true })
  hl("@punctuation.variadic.cpp", { fg = palette.operator })
  
  -- Error highlighting for common mistakes
  hl("@error", { fg = palette.error, undercurl = true })
  hl("@none", {})
  
  -- Spell checking in comments and strings
  hl("@spell", { sp = palette.warning, undercurl = true })
  hl("@nospell", {})
end

return M