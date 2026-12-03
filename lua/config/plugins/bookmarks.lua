return {
  {
    -- with lazy.nvim
    "LintaoAmons/bookmarks.nvim",
    -- pin the plugin at specific version for stability
    -- backup your bookmark sqlite db when there are breaking changes (major version change)
    tag = "v4.0.0",
    dependencies = {
      { "kkharji/sqlite.lua" },
      -- picker backend (choose one):
      -- { "folke/snacks.nvim" }, -- default picker backend
      {"nvim-telescope/telescope.nvim"}, -- set picker.picker_backend = "telescope" to use
    },
    config = function()
      local opts = {
        picker = {
          picker_backend = "telescope"
        }
      }                  -- check the "./lua/bookmarks/default-config.lua" file for all the options

      require("bookmarks").setup(opts) -- you must call setup to init sqlite db

      vim.keymap.set({ "n", "v" }, "<leader>mm", "<cmd>BookmarksMark<cr>", { desc = "Mark current line into active BookmarkList." })
      vim.keymap.set({ "n", "v" }, "<leader>mo", "<cmd>BookmarksGoto<cr>", { desc = "Go to bookmark at current active BookmarkList" })
      vim.keymap.set({ "n", "v" }, "<leader>ma", "<cmd>BookmarksCommands<cr>", { desc = "Find and trigger a bookmark command." })
      vim.keymap.set({ "n", "v" }, "<leader>md", "<cmd>BookmarksDesc<cr>", { desc = "Add description to bookmark under cursor." })
    end,
  },

  -- run :BookmarksInfo to see the running status of the plugin
}
