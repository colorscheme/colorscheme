local util = require("nox.util")

local M = {}

---Apply a list of highlight definitions
---@param defs table<string, table>
---@param opts table
local function apply(defs, opts)
  for group, spec in pairs(defs) do
    if type(spec) == "table" then
      if spec._link then
        util.link(group, spec._link)
      else
        util.set_hl(group, util.maybe_transparent(spec, opts.transparent))
      end
    end
  end
end

---Load all highlight namespaces and apply them
---@param palette table
---@param opts table
function M.load(palette, opts)
  local editor = require("nox.highlights.editor").get(palette, opts)
  local syntax = require("nox.highlights.syntax").get(palette, opts)
  local treesitter = require("nox.highlights.treesitter").get(palette, opts)
  local lsp = require("nox.highlights.lsp").get(palette, opts)
  local integrations = require("nox.integrations").get(palette, opts)

  apply(editor, opts)
  apply(syntax, opts)
  apply(treesitter, opts)
  apply(lsp, opts)
  apply(integrations, opts)
end

return M

