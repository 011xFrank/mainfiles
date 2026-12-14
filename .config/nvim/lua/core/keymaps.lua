vim.g.mapleader = " "

local set = vim.keymap.set
local opts = { noremap = true, silent = true }

set("c", "<C-Space>", "<CR>")
set("c", "<C-@>", "<CR>")
set("n", "<leader>/", "gcc", { remap = true, desc = "Toggle comment line" })
set("x", "<leader>/", "gc", { remap = true, desc = "Toggle comment selection" })
set("i", "jk", "<ESC>")
-------------------------------------------------------------------------
set("n", "<leader>wk", "<C-w>k", opts)
set("n", "<leader>wj", "<C-w>j", opts)
set("n", "<leader>wl", "<C-w>l", opts)
set("n", "<leader>wh", "<C-w>h", opts)
-------------------------------------------------------------------------
set("n", "<leader>w-", "<cmd> split <CR>", opts)
set("n", "<leader>w=", "<cmd> vsplit <CR>", opts)
-------------------------------------------------------------------------
set("n", "V", "0v$", opts)
set("n", "Y", "v$", opts)
-------------------------------------------------------------------------
set("v", "J", ":m '>+1<CR>gv=gv", opts)
set("v", "K", ":m '<-2<CR>gv=gv", opts)
-------------------------------------------------------------------------
set("n", "<Leader>w", "<cmd> w!<CR>", opts)
set("n", "<Leader>q", "<cmd> q!<CR>", opts)
set("n", "<leader>x", "<cmd> bd <CR>", opts)
-------------------------------------------------------------------------
set("n", "<leader>a", "ggVG", opts)
-------------------------------------------------------------------------
set("n", "<ESC>", "<cmd> nohlsearch <CR>", opts)
set("n", "rr", "<cmd> rest <CR>", opts)
-------------------------------------------------------------------------
set("n", "n", "nzzzv")
set("n", "N", "Nzzzv")
-------------------------------------------------------------------------
set("n", "k", "gk", { silent = true })
set("n", "j", "gj", { silent = true })
-------------------------------------------------------------------------
set("v", ">", ">gv", opts)
set("v", "<", "<gv", opts)
-------------------------------------------------------------------------
set("v", "<leader>p", [["_d"+P]])
