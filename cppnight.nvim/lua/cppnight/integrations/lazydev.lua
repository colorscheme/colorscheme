-- lua/cppnight/integrations/lazydev.lua
-- Integration with lazydev

local M = {}
local palette = require('cppnight.palette').colors

-- Apply highlight group with optional styles
local function hl(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

M.setup = function()
  -- Basic integration highlights for lazydev
  -- Add specific highlights as needed
end

return M
