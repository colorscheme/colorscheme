local M = {}

-- Color manipulation utilities
local function hex_to_rgb(hex)
  hex = hex:gsub("#", "")
  return tonumber("0x" .. hex:sub(1, 2)), tonumber("0x" .. hex:sub(3, 4)), tonumber("0x" .. hex:sub(5, 6))
end

local function rgb_to_hex(r, g, b)
  return string.format("#%02x%02x%02x", r, g, b)
end

-- Blend two colors with a given ratio
function M.blend(color1, color2, ratio)
  local r1, g1, b1 = hex_to_rgb(color1)
  local r2, g2, b2 = hex_to_rgb(color2)
  
  local r = math.floor(r1 * (1 - ratio) + r2 * ratio)
  local g = math.floor(g1 * (1 - ratio) + g2 * ratio)
  local b = math.floor(b1 * (1 - ratio) + b2 * ratio)
  
  return rgb_to_hex(r, g, b)
end

-- Darken a color by a given percentage
function M.darken(color, percentage)
  local r, g, b = hex_to_rgb(color)
  r = math.floor(r * (1 - percentage))
  g = math.floor(g * (1 - percentage))
  b = math.floor(b * (1 - percentage))
  return rgb_to_hex(r, g, b)
end

-- Lighten a color by a given percentage
function M.lighten(color, percentage)
  local r, g, b = hex_to_rgb(color)
  r = math.floor(r + (255 - r) * percentage)
  g = math.floor(g + (255 - g) * percentage)
  b = math.floor(b + (255 - b) * percentage)
  return rgb_to_hex(r, g, b)
end

-- Create highlight group with proper Neovim 0.11.3 API
function M.highlight(group, opts)
  local bg = opts.bg or "NONE"
  local fg = opts.fg or "NONE"
  local sp = opts.sp or "NONE"
  
  local style = {}
  if opts.bold then table.insert(style, "bold") end
  if opts.italic then table.insert(style, "italic") end
  if opts.underline then table.insert(style, "underline") end
  if opts.undercurl then table.insert(style, "undercurl") end
  if opts.strikethrough then table.insert(style, "strikethrough") end
  if opts.reverse then table.insert(style, "reverse") end
  if opts.standout then table.insert(style, "standout") end
  if opts.nocombine then table.insert(style, "nocombine") end
  
  local style_str = table.concat(style, ",")
  if style_str == "" then style_str = "NONE" end
  
  vim.api.nvim_set_hl(0, group, {
    fg = fg,
    bg = bg,
    sp = sp,
    style = style_str,
  })
end

-- Link highlight groups
function M.link(from, to)
  vim.api.nvim_set_hl(0, from, { link = to })
end

-- Set terminal colors
function M.set_terminal_colors(palette)
  vim.g.terminal_color_0 = palette.term_black
  vim.g.terminal_color_1 = palette.term_red
  vim.g.terminal_color_2 = palette.term_green
  vim.g.terminal_color_3 = palette.term_yellow
  vim.g.terminal_color_4 = palette.term_blue
  vim.g.terminal_color_5 = palette.term_magenta
  vim.g.terminal_color_6 = palette.term_cyan
  vim.g.terminal_color_7 = palette.term_white
  vim.g.terminal_color_8 = palette.term_bright_black
  vim.g.terminal_color_9 = palette.term_bright_red
  vim.g.terminal_color_10 = palette.term_bright_green
  vim.g.terminal_color_11 = palette.term_bright_yellow
  vim.g.terminal_color_12 = palette.term_bright_blue
  vim.g.terminal_color_13 = palette.term_bright_magenta
  vim.g.terminal_color_14 = palette.term_bright_cyan
  vim.g.terminal_color_15 = palette.term_bright_white
  vim.g.terminal_color_background = palette.bg
  vim.g.terminal_color_foreground = palette.fg
end

-- Apply styles to a color based on configuration
function M.apply_style(color, style_name, config)
  local style = config.styles[style_name] or {}
  local result = { fg = color }
  
  if style.bold then result.bold = true end
  if style.italic then result.italic = true end
  if style.underline then result.underline = true end
  if style.undercurl then result.undercurl = true end
  if style.strikethrough then result.strikethrough = true end
  if style.reverse then result.reverse = true end
  if style.standout then result.standout = true end
  if style.nocombine then result.nocombine = true end
  
  return result
end

return M