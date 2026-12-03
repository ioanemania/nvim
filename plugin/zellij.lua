vim.keymap.set(
  "n",
  "<leader>jj",
  function()
    vim.system({
      "zellij", "run", "-c", "-f",
      "--width", "70%",
      "--height", "80%",
      "--",
      "jjui"
    })
  end
)
