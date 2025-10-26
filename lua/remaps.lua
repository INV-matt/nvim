vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

local map = vim.keymap.set
local opts = { silent = true }



map("n", "<leader>w", ":write<CR>", opts)
map("n", "<leader>o", ":update<CR>:source<CR>", opts)
map("n", "<leader>q", ":quit<CR>", opts)
map("n", "<leader>y", "+y<CR>", opts)
map("n", "<leader>d", '"_d<CR>', opts)

map("t", "<Esc>", "<C-\\><C-n>", opts)

map("v", "J", ":m '>+1<CR>gv=gv", opts)
map("v", "K", ":m '<-2<CR>gv=gv", opts)

map("n", "<leader>=", vim.lsp.buf.format, opts)

map("n", "]b", ":bnext<CR>", opts)
map("n", "[b", ":bprev<CR>", opts)

map("n", "<leader>ff", ":Telescope find_files<CR>", opts)
map("n", "<leader>fg", ":Telescope live_grep<CR>", opts)
map("n", "<leader>h", ":Telescope help_tags<CR>", opts)
map("n", "<leader><space>", ":Telescope buffers<CR>", opts)
map("n", "<leader>?", ":Telescope oldfiles<CR>", opts)

map("n", "<leader>gd", vim.lsp.buf.definition, opts)
map("n", "<leader>gr", vim.lsp.buf.references, opts)

map("n", "<leader>e", ":NvimTreeToggle<CR>", opts)

