-- cppforge colorscheme entry point
-- Load the colorscheme when called via :colorscheme cppforge

-- Clear any existing colorscheme state
package.loaded['cppforge'] = nil
package.loaded['cppforge.palette'] = nil
package.loaded['cppforge.highlights'] = nil
package.loaded['cppforge.treesitter'] = nil
package.loaded['cppforge.lsp'] = nil

-- Load and apply the colorscheme
require('cppforge').load()