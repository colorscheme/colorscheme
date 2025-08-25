-- lua/cppnight/integrations/mason_lspconfig.lua
-- Integration with mason.lspconfig

local M = {}
local palette = require('cppnight.palette').colors

-- Apply highlight group with optional styles
local function hl(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

M.setup = function()
  -- Basic integration highlights for mason.lspconfig
  -- Add specific highlights as needed
end

return M
