local M = {}

---Build the Nox palette according to user preferences
---@return table
function M.build()
  -- Base tones (dark, medium contrast; background not near-black)
  local palette = {
    none = "NONE",

    bg = "#26303c",        -- deep slate
    bg_alt = "#2b3543",
    bg_float = "#2d3747",
    bg_visual = "#34425a",
    cursorline = "#2e3949", -- subtle dim band
    border = "#3a455a",

    fg = "#c9d4e6",
    fg_dim = "#aab4c6",
    fg_muted = "#909bb0",
    comment = "#7d869b",

    -- Softer, distinguishable accents (original palette)
    blue = "#8aa9ff",
    blue_bright = "#a9c0ff",
    teal = "#79c8c0",
    teal_bright = "#8fd7cf",
    purple = "#b7a3ff",
    purple_bright = "#cab9ff",
    green = "#9bd59b",
    green_bright = "#b3e2b0",
    yellow = "#e8d58a",
    yellow_bright = "#efe2a7",
    orange = "#f3b38a",
    orange_bright = "#f6c3a4",
    red = "#e89aa7",
    red_bright = "#f0adba",
    cyan = "#7fc9e6",
    cyan_bright = "#97d7ef",

    -- Semantic shorthands
    info = "#8fb9ff",
    hint = "#79c8c0",
    warn = "#f1c58f",
    error = "#e89aa7",

    -- Git
    git_add = "#85c79f",
    git_change = "#7fb0e0",
    git_delete = "#d98f9c",
  }

  return palette
end

return M

