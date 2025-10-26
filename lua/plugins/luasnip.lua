return {
	"L3MON4D3/LuaSnip",
	-- follow latest release.
	version = "v2.*", -- Replace <CurrentMajor> by the latest released major (first number of latest release)
	-- install jsregexp (optional!).
	build = "make install_jsregexp",

  config = function()
    local ls = require("luasnip")
    ls.setup({
      enable_autosnippets = true
    })

    require("luasnip.loaders.from_vscode").load({
      paths = "~/snippets/"
    })

    vim.keymap.set("i", "<C-e>", ls.expand,  { silent = true })
    vim.keymap.set("i", "<C-j>", function() ls.jump(1) end,  { silent = true })
    vim.keymap.set("i", "<C-k>", function() ls.jump(-1) end,  { silent = true })

  end
}
