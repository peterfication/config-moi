-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua

vim.g.lazyvim_picker = "telescope"
vim.g.lazyvim_python_lsp = "ty"

-- Prefer a root explicitly selected in Neo-tree for the current tab.
vim.g.root_spec = {
  function()
    return vim.t.project_root
  end,
  "lsp",
  { ".git", "lua" },
  "cwd",
}

-- LazyVim overrides Neovim's native <C-l> (:h CTRL-L-default) with window navigation.
-- Save the native mapping here (before LazyVim's keymaps load) so keymaps.lua can restore it.
vim.g.native_ctrl_l_mapping = vim.fn.maparg("<C-L>", "n", false, true)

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
