-----------------------------------------------------------
-- Base Terminal & Toggle
-----------------------------------------------------------
return {
  "akinsho/toggleterm.nvim",
  version = "*",
  cmd = { "ToggleTerm", "TermExec" },
  config = function()
    require("toggleterm").setup({
      size = 15,
      direction = "float",
      shade_terminals = true,
      float_opts = { border = "curved" },
    })
    vim.keymap.set("n", "<leader>tt", "<cmd>ToggleTerm<CR>", { desc = "Toggle Terminal" })
  end,
}
