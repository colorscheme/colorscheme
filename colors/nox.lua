-- Nox colorscheme entrypoint
-- Loaded by :colorscheme nox

local ok, nox = pcall(require, "nox")
if not ok then
  vim.notify("nox: failed to load core module", vim.log.levels.ERROR)
  return
end

nox.load()

