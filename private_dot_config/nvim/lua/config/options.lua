-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua

vim.g.lazyvim_picker = "telescope"
vim.g.lazyvim_python_lsp = "ty"

vim.filetype.add({
  extension = { log = "log" },
  pattern = {
    [".*%.log%.%d+"] = "log",
    [".*/delta/config"] = "gitconfig",
    [".*/private_dot_config/git/config"] = "gitconfig",
    [".*/git/config%.private.*"] = "gitconfig",
  },
})

vim.g.maplocalleader = "  "

vim.opt.listchars = {
  trail = "¤",
  nbsp = "·",
  extends = ">",
  precedes = "<",
  space = "·",
  eol = "↵",
  tab = "│─",
}

vim.opt.relativenumber = false

-- LazyVim auto format
vim.g.autoformat = false

vim.opt.spelllang = { "en", "de" }
vim.opt.spell = false

vim.opt.colorcolumn = "100,120"
