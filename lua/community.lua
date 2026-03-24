if true then return {} end -- WARN: REMOVE THIS LINE TO ACTIVATE THIS FILE

-- AstroCommunity: import any community modules here
-- We import this file in `lazy_setup.lua` before the `plugins/` folder.
-- This guarantees that the specs are processed before any user plugins.

---@type LazySpec
return {
  "AstroNvim/astrocommunity",
  { import = "astrocommunity.pack.lua" },
  { import = "astrocommunity.pack.python" },
  -- 2. Advanced Type Checking (Better for FastAPI/Pydantic)
  { import = "astrocommunity.lsp.basedpyright" }, 
  -- 3. Formatting and Linting via Ruff
  { import = "astrocommunity.linting.ruff" },
  { import = "astrocommunity.formatting.ruff" },
  -- 4. Debugging (DAP)
  { import = "astrocommunity.debug.nvim-dap-python" },
  -- import/override with your plugins folder
}
