return {
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        prisma = { "prisma_fmt" },
      },

      -- enable autosave format for prisma files
      format_on_save = function(bufnr)
        local ft = vim.bo[bufnr].filetype
        if ft == "prisma" then
          return { timeout_ms = 2000, lsp_format = "fallback" }
        end
      end,
    },
  },
}
