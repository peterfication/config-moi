-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua

local map = vim.keymap.set

-- Undo LazyVim's <C-h>/<C-l> window navigation and restore Neovim's native <C-l>
-- (saved in options.lua), which also clears native multicursors since v0.13.
vim.keymap.del("n", "<C-h>")
vim.keymap.del("n", "<C-l>")
if not vim.tbl_isempty(vim.g.native_ctrl_l_mapping) then
  vim.fn.mapset(vim.g.native_ctrl_l_mapping)
end

-- Native multicursor (v0.13+)
local mc_ns = vim.api.nvim_create_namespace("nvim.multicursor")

local function has_cursors()
  return #vim.api.nvim_buf_get_extmarks(0, mc_ns, 0, -1, { limit = 1 }) > 0
end

-- Replacement for multicursor.nvim's keymap layer: only acts while cursors exist.
local function mc_map(lhs, rhs, fallback, desc)
  map("n", lhs, function()
    return has_cursors() and rhs or fallback
  end, { expr = true, desc = desc })
end

-- Plain ]C/[C drop the current position; leave a cursor behind to rotate instead.
local function multicursor_rotate(dir)
  return function()
    local row, col = vim.pos.cursor(0):to_extmark()
    vim.api.nvim_buf_set_extmark(0, mc_ns, row, col, {})
    vim.cmd("normal! " .. dir)
  end
end

-- Add a cursor at the start of the word under the cursor, then search the word ("*" or "#").
-- Not "b": on a word's first character it jumps to the previous word. "1Q" always adds, while
-- "Q" would toggle off an existing cursor once the search wraps around.
local function multicursor_add_and_search(search)
  return function()
    local row = vim.api.nvim_win_get_cursor(0)[1]
    local word_start = vim.fn.searchpos([[\<]], "bcn", row)
    if word_start[1] ~= 0 then
      vim.api.nvim_win_set_cursor(0, { word_start[1], word_start[2] - 1 })
    end
    vim.cmd("normal! 1Q" .. search)
  end
end

map("n", "<Leader>ka", "Q", { desc = "Add cursor" })
map("x", "<Leader>ka", "Q", { desc = "Add cursor on each selected line" })
map("n", "<Leader>kn", multicursor_add_and_search("*"), { desc = "Add cursor, go to next match" })
map("n", "<Leader>kp", multicursor_add_and_search("#"), { desc = "Add cursor, go to previous match" })
map("n", "<Leader>k*", "zq*", { desc = "Add cursor at every match of the word" })
map("n", "<Leader>kj", "1Qj", { desc = "Add cursor, go down" })
map("n", "<Leader>kk", "1Qk", { desc = "Add cursor, go up" })
map("n", "<Leader>kf", "q=", { desc = "Toggle multicursor follow mode" })
map("n", "<Leader>kD", "<C-l>", { desc = "Quit multicursor", remap = true })
map("n", "<Leader>kd", "2Q", { desc = "Delete cursor under the cursor" })

map("n", "]<c-k>", multicursor_rotate("]C"), { desc = "Next cursor" })
map("n", "[<c-k>", multicursor_rotate("[C"), { desc = "Previous cursor" })

mc_map("<C-n>", "1Q*", "<C-n>", "Add cursor, go to next match")
mc_map("<C-p>", "1Q#", "<C-p>", "Add cursor, go to previous match")
mc_map("<C-j>", "1Qj", "<C-w>j", "Add cursor, go down")
mc_map("<C-k>", "1Qk", "<C-w>k", "Add cursor, go up")

map("n", "<Leader><ESC>", ":nohlsearch<CR>", { silent = true, desc = "Clear search highlight" })

map("n", "<Leader>!", ":tabclose<CR>", { desc = "Close current tab" })
map("n", "<Leader>1", "1gt", { desc = "Go to tab 1" })
map("n", "<Leader>2", "2gt", { desc = "Go to tab 2" })
map("n", "<Leader>3", "3gt", { desc = "Go to tab 3" })
map("n", "<Leader>4", "4gt", { desc = "Go to tab 4" })
map("n", "<Leader>5", "5gt", { desc = "Go to tab 5" })
map("n", "<Leader>6", "6gt", { desc = "Go to tab 6" })
map("n", "<Leader>7", "7gt", { desc = "Go to tab 7" })
map("n", "<Leader>8", "8gt", { desc = "Go to tab 8" })
map("n", "<Leader>9", "9gt", { desc = "Go to tab 9" })

map("n", "<Leader>bw", ":w<CR>", { silent = true, desc = "Safe/write current buffer" })
map("n", "<Leader>baw", ":noautocmd w<CR>", { silent = true, desc = "Write current buffer without autocmds" })
map("n", "<Leader>bW", ":wa<CR>", { silent = true, desc = "Safe/write all buffers" })
map("n", "<Leader>br", ":e<CR>", { silent = true, desc = "Refresh current buffer" })
map("n", "<Leader>bc", function()
  require("neo-tree.command").execute({ action = "close" })
  vim.cmd("bufdo bd")
end, { silent = true, desc = "Delete/clear all buffers" })

-- File copying keymaps

-- File name of the current buffer
local function current_file_name()
  return vim.api.nvim_buf_get_name(0)
end

local function git_relative_path()
  local file = current_file_name()
  local root = LazyVim.root.git()
  return vim.fs.relpath(root, file) or file
end

local function copy(value, label)
  vim.fn.setreg("+", value)
  vim.notify("Copied " .. label)
end

map("n", "<Leader>fyy", function()
  local path = git_relative_path()
  copy(path, "Git-relative file path: " .. path)
end, { desc = "Yank Git-relative file path" })

map("n", "<Leader>fyY", function()
  local path = current_file_name()
  copy(path, "Absolute file path: " .. path)
end, { desc = "Yank absoulte file path" })

map("n", "<Leader>fyn", function()
  local file_name = vim.fs.basename(current_file_name())
  copy(file_name, "file name: " .. file_name)
end, { desc = "Yank file name" })

map("n", "<Leader>fyaa", function()
  local agent_file_path = "@" .. git_relative_path()
  copy(agent_file_path, "agent file reference: " .. agent_file_path)
end, { desc = "Yank agent file reference" })

map("n", "<Leader>fyal", function()
  local current_buffer_line = vim.api.nvim_win_get_cursor(0)[1]
  local agent_file_path_with_line = "@" .. git_relative_path() .. "#L" .. current_buffer_line
  copy(agent_file_path_with_line, "agent file line reference: " .. agent_file_path_with_line)
end, { desc = "Yank agent file line reference" })

map("n", "<Leader>fyc", function()
  local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
  local file_path = git_relative_path()
  copy(table.concat(lines, "\n"), "file contents of " .. file_path)
end, { desc = "Yank file contents" })
