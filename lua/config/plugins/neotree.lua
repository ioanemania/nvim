return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "nvim-tree/nvim-web-devicons", -- optional, but recommended
    },
    lazy = false,                    -- neo-tree will lazily load itself

    config = function()
      require("neo-tree").setup({
        buffers = {
          follow_current_file = {
            enabled = true,        -- Focuses the active buffer when the tree opens
          },
          group_empty_dirs = true, -- Simplifies empty directory hierarchies
          show_unloaded = true,    -- Ensures all buffers (even hidden/unloaded) show up

          -- Crucial configurations to prevent CWD questions and show all buffers:
          bind_to_cwd = false,    -- Tells neo-tree not to care about your project root changes
          leave_dirs_open = true, -- Stops asking to collapse/expand based on directory context
        },
        event_handlers = {
          {
            event = "neo_tree_buffer_enter",
            handler = function(arg)
              vim.cmd([[setlocal number]])
              vim.cmd([[setlocal relativenumber]])
            end,
          },
        },
      })
      vim.keymap.set("n", "<leader>n", ":Neotree action=show position=left toggle<CR>")
      vim.keymap.set("n", "<leader>gs", ":Neotree source=git_status position=float toggle<CR>")
      vim.keymap.set("n", "<leader>bb", ":Neotree source=buffers position=float toggle<CR>")
    end,
  },
}
