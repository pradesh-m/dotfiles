-- Leaders must be set before lazy.nvim loads any plugin keymaps.
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.splitbelow = true
vim.opt.splitright = true

vim.opt.wrap = false

vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4

vim.opt.clipboard = "unnamedplus"

vim.opt.scrolloff = 999

vim.opt.virtualedit = "block"

vim.opt.inccommand = "split"

vim.opt.ignorecase = true
-- From friend: a search containing a capital letter becomes case-sensitive.
vim.opt.smartcase = true

vim.opt.termguicolors = true

-- From friend: undo history survives closing the file.
vim.opt.undofile = true
-- From friend: always show the sign column, so text doesn't jump sideways
-- when a diagnostic or git sign appears.
vim.opt.signcolumn = "yes"

vim.diagnostic.config({
    virtual_text = false,
    virtual_lines = true,
})
