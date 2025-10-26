return {
	"nvim-treesitter/nvim-treesitter",
--	branch = 'main',
	lazy = false,
	build = ":TSUpdate",

  config = function()
    require"nvim-treesitter.configs".setup({
	    ensure_installed = { "c", "javascript", "lua", "python"},	
	    auto_install = true,

	    highlight = {
	 	      enable = true,
		      additional_vim_regex_highlighting = false,
	    }
    })
    require("nvim-treesitter").setup()

  end
}


