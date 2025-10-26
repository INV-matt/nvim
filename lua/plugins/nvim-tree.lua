return {
  "nvim-tree/nvim-tree.lua",
  version = "*",
  lazy = false,
  dependencies = {
    "nvim-tree/nvim-web-devicons",
  },
  config = function()
    require("nvim-tree").setup({
      view = {
--		    float = { enable = true },
        side = "right",
        width = 24,
        signcolumn = "yes"
	    },
      filters = {
        dotfiles = true,
      },
    	hijack_cursor = true,
      sync_root_with_cwd = true,
    })
  end,
}
