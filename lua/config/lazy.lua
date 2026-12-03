-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out,                            "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

-- Make sure to setup `mapleader` and `maplocalleader` before
-- loading lazy.nvim so that mappings are correct.
-- This is also a good place to setup other settings (vim.opt)
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Setup lazy.nvim
require("lazy").setup({
  spec = {
    { import = "config.plugins" },

    { "bluz71/vim-moonfly-colors", name = "moonfly", lazy = false, priority = 1000 },

    -- {
    --   "rebelot/kanagawa.nvim",
    --   name = "kanagawa",
    --   priority = 1000,
    --   config = function()
    --     require("kanagawa").setup({
    --       terminalColors = true,
    --       transparent = false,
    --       overrides = function(colors)
    --         local theme = colors.theme
    --         return {
    --           -- NormalFloat = { bg = "none" },
    --           -- FloatBorder = { bg = "none" },
    --           -- FloatTitle = { bg = "none" },
    --
    --           -- Save an hlgroup with dark background and dimmed foreground
    --           -- so that you can use it where your still want darker windows.
    --           -- E.g.: autocmd TermOpen * setlocal winhighlight=Normal:NormalDark
    --           NormalDark = { fg = theme.ui.fg_dim, bg = theme.ui.bg_m3 },
    --
    --           -- Popular plugins that open floats will link to NormalFloat by default;
    --           -- set their background accordingly if you wish to keep them dark and borderless
    --           LazyNormal = { bg = theme.ui.bg_m3, fg = theme.ui.fg_dim },
    --           MasonNormal = { bg = theme.ui.bg_m3, fg = theme.ui.fg_dim },
    --         }
    --       end,
    --       colors = {
    --         theme = {
    --           all = {
    --             ui = {
    --               bg_gutter = "none"
    --             }
    --           }
    --         }
    --       }
    --     })
    --   end
    --
    -- },

    -- Lua
    {
      "f-person/auto-dark-mode.nvim",
      opts = {
        set_dark_mode = function()
          vim.cmd("colorscheme moonfly")
        end,
        set_light_mode = function()
          vim.cmd("colorscheme moonfly")
        end,
        update_interval = 3000,
        fallback = "dark",
      },
    },

    { "rebelot/kanagawa.nvim" },

    {
      "EdenEast/nightfox.nvim",
      opts = {
        options = {
          transparent = false,
        },
      },
    },
  },
  -- Configure any other settings here. See the documentation for more details.
  -- colorscheme that will be used when installing plugins.
  install = { colorscheme = { "habamax" } },
  -- automatically check for plugin updates
  checker = { enabled = true },
})
