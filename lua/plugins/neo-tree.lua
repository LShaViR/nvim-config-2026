return {
  "nvim-neo-tree/neo-tree.nvim",
  opts = {
    filesystem = {
      filtered_items = {
        hide_dotfiles = false,  -- Show dotfiles (hidden files)
        hide_gitignored = false, -- Show gitignored files if needed
      },
    },
  },
}
