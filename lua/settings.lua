local o = vim.opt

o.number = true
o.relativenumber = true

o.tabstop = 2
o.shiftwidth = 2
o.expandtab = true
o.autoindent = true
o.termguicolors = true
o.signcolumn = "yes"
o.backspace = "indent,eol,start"

o.swapfile = false
o.backup = false
o.undofile = true
o.undodir = os.getenv("HOME") .. "/.vim/undodir"

o.hlsearch = false
o.incsearch = true
o.smartcase = true
o.ignorecase = true

o.scrolloff = 16
o.winborder = "rounded"
o.clipboard:append("unnamedplus")

