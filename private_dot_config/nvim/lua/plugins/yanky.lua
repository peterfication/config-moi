-- Yanky's put ignores the cursor-local registers of native multicursor (v0.13+): with "yw" + "p"
-- every cursor would paste the primary cursor's yank instead of its own. So while multicursors
-- exist, y/p/P fall back to the native commands; otherwise yanky's are used (incl. ]y/[y cycling).
local mc_ns = vim.api.nvim_create_namespace("nvim.multicursor")

local function native_in_multicursor(native, yanky)
  return function()
    local has_cursors = #vim.api.nvim_buf_get_extmarks(0, mc_ns, 0, -1, { limit = 1 }) > 0
    return has_cursors and native or yanky
  end
end

return {
  {
    "gbprod/yanky.nvim",
    -- remap = true so the <Plug> mappings resolve; a returned "y"/"p"/"P" is not remapped again
    -- because the rhs starts with the lhs (:h recursive_mapping).
    keys = {
      {
        "y",
        native_in_multicursor("y", "<Plug>(YankyYank)"),
        mode = { "n", "x" },
        expr = true,
        remap = true,
        desc = "Yank Text",
      },
      {
        "p",
        native_in_multicursor("p", "<Plug>(YankyPutAfter)"),
        mode = { "n", "x" },
        expr = true,
        remap = true,
        desc = "Put Text After Cursor",
      },
      {
        "P",
        native_in_multicursor("P", "<Plug>(YankyPutBefore)"),
        mode = { "n", "x" },
        expr = true,
        remap = true,
        desc = "Put Text Before Cursor",
      },
    },
  },
}
