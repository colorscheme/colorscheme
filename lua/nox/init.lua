local util = require("nox.util")
local palette_builder = require("nox.palette")
local highlights = require("nox.highlights")

local M = {}

M._opts = {}

---Setup user options
---@param opts table|nil
function M.setup(opts)
  M._opts = util.apply_options(opts)
end

---Load the colorscheme
function M.load()
  if not next(M._opts) then
    M.setup({})
  end

  local p = palette_builder.build()

  if M._opts.terminal_colors then
    util.set_terminal_colors(p, true)
  end

  -- Apply all highlight groups
  highlights.load(p, M._opts)

  vim.g.colors_name = "nox"
end

return M

