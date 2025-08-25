-- colors/cppnight.lua
-- Entry point for cppnight colorscheme

-- Clear any existing package cache for cppnight modules
for module_name, _ in pairs(package.loaded) do
  if module_name:match("^cppnight") then
    package.loaded[module_name] = nil
  end
end

-- Load the colorscheme
require('cppnight').load()