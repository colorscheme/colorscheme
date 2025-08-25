local M = {}

-- Default configuration
M.defaults = {
  transparent_background = false,
  dim_inactive = false,
  term_colors = true,
  styles = {
    comments = { italic = true },
    keywords = { bold = true },
    functions = {},
    variables = {},
    strings = {},
    numbers = {},
    types = { bold = true },
    operators = {},
    constants = {},
    preproc = { italic = true },
    macros = { italic = true },
    namespaces = { bold = true },
    templates = { italic = true },
  },
  integrations = {
    -- UI Plugins
    bufferline = true,
    lualine = true,
    noice = true,
    trouble = true,
    nui = true,
    snacks = true,
    
    -- Editing / Motions
    flash = true,
    mini = true,
    ts_comments = true,
    which_key = true,
    
    -- Treesitter + LSP
    treesitter = true,
    treesitter_textobjects = true,
    lspconfig = true,
    mason = true,
    
    -- Completion + Snippets
    blink_cmp = true,
    friendly_snippets = true,
    
    -- Formatting + Linting
    conform = true,
    nvim_lint = true,
    
    -- Git
    gitsigns = true,
    
    -- Sessions
    persistence = true,
    
    -- Utils
    plenary = true,
    grug_far = true,
    ini_icons = true,
    lazydev = true,
    nvim_ts_autotag = true,
    todo_comments = true,
  },
}

-- Current configuration
M.options = {}

-- Extend configuration with user options
function M.extend(opts)
  opts = opts or {}
  M.options = vim.tbl_deep_extend("force", vim.deepcopy(M.defaults), opts)
  return M.options
end

-- Get current configuration
function M.get()
  return M.options
end

-- Setup function
function M.setup(opts)
  M.extend(opts)
end

return M