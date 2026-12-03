vim.pack.add({ 'https://github.com/folke/snacks.nvim' })

local snacks = require("snacks")

snacks.setup({
  dashboard = {
    enabled = true,
    preset = {
      keys = {
        { icon = " ", key = "f", desc = "Find File", action = ":lua Snacks.dashboard.pick('files')" },
        { icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
        { icon = " ", key = "g", desc = "Find Text", action = ":lua Snacks.dashboard.pick('live_grep')" },
        { icon = " ", key = "r", desc = "Recent Files", action = ":lua Snacks.dashboard.pick('oldfiles')" },
        { icon = " ", key = "c", desc = "Config", action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})" },
        { icon = " ", key = "q", desc = "Quit", action = ":qa" },
      },
    },
    sections = {
      { section = "header" },
      { section = "keys", gap = 1, padding = 1 },
    },
  },
})

vim.keymap.set('n', '<leader>ff', function() snacks.picker.smart() end)
vim.keymap.set('n', '<leader>fb', function() snacks.picker.buffers() end)
vim.keymap.set('n', '<leader>fg', function() snacks.picker.grep() end)
vim.keymap.set('n', '<leader>e', function() snacks.picker.explorer() end)

vim.keymap.set("n", "gd", function() snacks.picker.lsp_definitions() end)
vim.keymap.set("n", "gD", function() snacks.picker.lsp_declarations() end)
vim.keymap.set("n", "grr", function() snacks.picker.lsp_references() end)
vim.keymap.set("n", "gI", function() snacks.picker.lsp_implementations() end)
vim.keymap.set("n", "gy", function() snacks.picker.lsp_type_definitions() end)
vim.keymap.set("n", "gai", function() snacks.picker.lsp_incoming_calls() end)
vim.keymap.set("n", "gao", function() snacks.picker.lsp_outgoing_calls() end)
vim.keymap.set("n", "<leader>ss", function() snacks.picker.lsp_symbols() end)
vim.keymap.set("n", "<leader>sS", function() snacks.picker.lsp_workspace_symbols() end)
