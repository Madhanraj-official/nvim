-- 📜 Right pane: Symbols (like VSCode Outline)

return {
  "hedyhli/outline.nvim",
  event = "VeryLazy",
  config = function()
    require("outline").setup({
      outline_window = {
        position = "right",
        width = 30,
      },
      -- 👇 This ensures all symbols are expanded by default
      outline_items = {
        show_symbol_details = true,
        auto_close = false,
        auto_preview = false,
        auto_fold_depth = 0, -- 0 = fully expanded
      },
      keymaps = {
        close = { "q" },
        goto_location = { "<CR>" },
      },
    })
    vim.keymap.set("n", "<leader>o", "<cmd>Outline<CR>", { desc = "Toggle Outline" })
  end,
}
