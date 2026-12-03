vim.pack.add({ 'https://github.com/nvim-mini/mini.files' })

local mini_files = require("mini.files")

mini_files.setup({
  windows = {
    preview = true,
    -- width_focus = 30,
    -- width_nofocus = 20,
    width_preview = 80,
  },
})

vim.keymap.set("n", "-", function() mini_files.open(vim.api.nvim_buf_get_name(0), true) end)

vim.api.nvim_create_autocmd('User', {
  pattern = 'MiniFilesBufferCreate',
  callback = function()
    vim.wo.statusline = ' '
  end,
})
