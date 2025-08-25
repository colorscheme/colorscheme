local M = {}

-- Runtime options with sensible defaults
M.options = {
  italic_comments = true,
  bold_names = true,
  transparent = false,
  terminal_colors = true,
}

---Merge user options
---@param opts table|nil
function M.apply_options(opts)
  if not opts then
    return M.options
  end
  for k, v in pairs(opts) do
    M.options[k] = v
  end
  return M.options
end

---Set a highlight group
---@param group string
---@param spec table
function M.set_hl(group, spec)
  vim.api.nvim_set_hl(0, group, spec)
end

---Link a highlight group to another
---@param from string
---@param to string
function M.link(from, to)
  vim.api.nvim_set_hl(0, from, { link = to, default = false })
end

---Optionally apply transparency to background
---@param spec table
---@param transparent boolean
---@return table
function M.maybe_transparent(spec, transparent)
  if transparent and spec then
    local copy = {}
    for k, v in pairs(spec) do
      copy[k] = v
    end
    copy.bg = "NONE"
    return copy
  end
  return spec
end

---Set terminal ANSI colors when requested
---@param palette table
---@param enable boolean
function M.set_terminal_colors(palette, enable)
  if not enable then
    return
  end
  vim.g.terminal_color_0 = palette.bg
  vim.g.terminal_color_8 = palette.fg_dim

  vim.g.terminal_color_1 = palette.red
  vim.g.terminal_color_9 = palette.red_bright

  vim.g.terminal_color_2 = palette.green
  vim.g.terminal_color_10 = palette.green_bright

  vim.g.terminal_color_3 = palette.yellow
  vim.g.terminal_color_11 = palette.yellow_bright

  vim.g.terminal_color_4 = palette.blue
  vim.g.terminal_color_12 = palette.blue_bright

  vim.g.terminal_color_5 = palette.purple
  vim.g.terminal_color_13 = palette.purple_bright

  vim.g.terminal_color_6 = palette.cyan
  vim.g.terminal_color_14 = palette.cyan_bright

  vim.g.terminal_color_7 = palette.fg
  vim.g.terminal_color_15 = palette.fg
end

return M

