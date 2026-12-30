local opt = vim.opt
 
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

opt.number = true
opt.relativenumber = true
opt.mouse = 'a'
opt.undofile = true
opt.smartcase = true
opt.cursorline = false

opt.tabstop = 2
opt.shiftwidth = 2
opt.softtabstop = 2
opt.expandtab = true
vim.opt.guicursor = ""

opt.wrap = true
opt.linebreak = true
opt.breakindent = true
opt.showbreak = '↳'
-- opt.winborder = "solid"

opt.clipboard = 'unnamedplus'
opt.scrolloff = 8
opt.termguicolors = true
opt.showtabline = 2
opt.timeoutlen = 400
