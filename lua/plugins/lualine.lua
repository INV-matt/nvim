return {
    'nvim-lualine/lualine.nvim',
    dependencies = { 'nvim-tree/nvim-web-devicons' },

    config = function()
      local lline = require("lualine")
      local status = require("lazy.status")

      local tokyodark = require("lualine.themes.tokyonight")
      tokyodark.normal.c.bg = "#141415"

      lline.setup({
        options = {
          section_separators = { right = "" , left = "" },
          theme = tokyodark,
          globalstatus = true,
        },
        sections = {
          lualine_x = {
            {
              status.updates,
              cond = status.has_updates,
              color = { fg = "#e0af68" }
            },
            { "encoding" },
            { "filetype" },
          }
        }
      })
    end
}
