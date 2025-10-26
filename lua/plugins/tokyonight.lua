return {
	"folke/tokyonight.nvim",
  lazy = false,
  priority = 1000,

  config = function()
    
    require("tokyonight").setup({
      style = "night",
      on_colors = function(colors)
        colors.bg = "#141415"
        colors.bg_dark = "#0e0e0f"
        colors.bg_sidebar = "#0e0e0f"
      end,
    })
    vim.cmd("colorscheme tokyonight")
  end
}
