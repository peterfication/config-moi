local function lnav_term_open()
  local file = vim.api.nvim_buf_get_name(0)
  if file == "" then
    vim.notify("Cannot open unnamed buffer in lnav", vim.log.levels.WARN)
    return
  end

  local lnav_term = require("toggleterm.terminal").Terminal:new({
    display_name = "lnav",
    cmd = "lnav " .. vim.fn.shellescape(file),
    direction = "float",
    close_on_exit = true,
  })
  lnav_term:toggle()
end

return {
  {
    "lnav",
    virtual = true,
    dependencies = { "akinsho/toggleterm.nvim" },
    init = function()
      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("LnavLog", { clear = true }),
        pattern = "bigfile",
        callback = function(event)
          -- Snacks replaces the filetype of large logs with "bigfile".
          if vim.filetype.match({ buf = event.buf }) == "log" then
            vim.keymap.set("n", "<leader>c.", lnav_term_open, {
              buffer = event.buf,
              desc = "Open current file in lnav",
            })
          end
        end,
      })
    end,
    keys = {
      { "<leader>c.", lnav_term_open, ft = "log", desc = "Open current file in lnav" },
    },
  },
}
