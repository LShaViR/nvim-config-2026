
return {
  -- Prisma syntax + filetype
  {
    "prisma/vim-prisma",
    ft = "prisma",
  },

  -- Treesitter grammar for Prisma
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      local parser_config = require("nvim-treesitter.parsers").get_parser_configs()
      parser_config.prisma = {
        install_info = {
          url = "https://github.com/victorhqc/tree-sitter-prisma",
          files = { "src/parser.c" },
          branch = "main",
        },
      }

      opts.ensure_installed = opts.ensure_installed or {}
      if not vim.tbl_contains(opts.ensure_installed, "prisma") then
        table.insert(opts.ensure_installed, "prisma")
      end
    end,
  },

  -- Install Prisma LSP through Mason, not npm
  {
    "williamboman/mason-lspconfig.nvim",
    opts = {
      ensure_installed = { "prisma_ls" },
    },
  },

  -- Register Prisma LSP in lspconfig (Astro automatically wires capabilities)
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        prisma_ls = {},
      },
    },
  },
}
