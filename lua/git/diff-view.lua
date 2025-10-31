-----------------------------------------------------------
-- DiffView for comparing branches/commits
-----------------------------------------------------------
return {
  "sindrets/diffview.nvim",
  cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewToggleFiles" },
  keys = {
    { "<leader>do", "<cmd>DiffviewOpen<CR>", desc = "Open DiffView" },
    { "<leader>dc", "<cmd>DiffviewClose<CR>", desc = "Close DiffView" },
  },
  config = function()
    require("diffview").setup({
      use_icons = true,
      view = { merge_tool = { layout = "diff3_mixed" } },
    })
  end,
}
