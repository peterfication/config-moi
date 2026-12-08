return {
  {
    "resterm",
    virtual = true,
    dependencies = { "akinsho/toggleterm.nvim" },
    keys = function()
      local resterm_term_open = function()
        local file = vim.api.nvim_buf_get_name(0)
        if file == "" then
          vim.notify("Cannot open unnamed buffer in resterm", vim.log.levels.WARN)
          return
        end

        local resterm_term = require("toggleterm.terminal").Terminal:new({
          display_name = "resterm",
          cmd = "resterm " .. vim.fn.shellescape(file),
          direction = "float",
          close_on_exit = true,
        })
        resterm_term:toggle()
      end

      return {
        { "<leader>c.", resterm_term_open, ft = "http", desc = "Open current file in resterm" },
      }
    end,
  },
  -- {
  --   -- kulala needs a license token now
  --   "dont-be-evil-company/kulala.nvim",
  -- },
}
