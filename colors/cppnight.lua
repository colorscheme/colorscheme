-- CppNight colorscheme entry point
-- This file is loaded when vim.cmd("colorscheme cppnight") is executed

-- Clear any existing colorscheme
vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") then
  vim.cmd("syntax reset")
end

-- Set colorscheme name
vim.g.colors_name = "cppnight"

-- Load the colorscheme
require('cppnight').load()