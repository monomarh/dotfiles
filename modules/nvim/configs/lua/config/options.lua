local opt = vim.opt

-- Leader: Space
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- UI
opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.signcolumn = "yes"
opt.termguicolors = true

-- Indentation
opt.expandtab = true
opt.shiftwidth = 2
opt.tabstop = 2
opt.softtabstop = 2
opt.smartindent = true

-- Search
opt.ignorecase = true
opt.smartcase = true
opt.incsearch = true
opt.hlsearch = false

-- Splits
opt.splitbelow = true
opt.splitright = true

-- Scrolling
opt.scrolloff = 8
opt.sidescrolloff = 8

-- Editing
opt.mouse = "a"
opt.clipboard = "unnamedplus"
opt.virtualedit = "block"

-- Files
opt.undofile = true
opt.swapfile = false
opt.backup = false
opt.writebackup = false

-- Performance
opt.updatetime = 250
opt.timeoutlen = 800

-- Completion / command line
opt.completeopt = { "menu", "menuone", "noselect" }
opt.wildmenu = true

-- Display
opt.wrap = false
opt.list = true
opt.listchars = {
  tab = "→ ",
  trail = "·",
  nbsp = "␣",
}

-- Keep current line/column visible
opt.virtualedit = "block"

-- Better window separators
opt.fillchars = {
  eob = " ",
}

-- Don't show mode twice (statusline already does)
opt.showmode = false

-- Faster redraw
opt.lazyredraw = false
