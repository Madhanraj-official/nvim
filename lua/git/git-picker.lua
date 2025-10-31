-----------------------------------------------------------
-- Telescope Git Pickers
-----------------------------------------------------------
return {
  "nvim-telescope/telescope.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  keys = {
    { "<leader>gs", "<cmd>Telescope git_status<CR>", desc = "Git Status" },
    { "<leader>gc", "<cmd>Telescope git_commits<CR>", desc = "Git Commits" },
    { "<leader>gb", "<cmd>Telescope git_branches<CR>", desc = "Git Branches" },
    { "<leader>gt", "<cmd>Telescope git_stash<CR>", desc = "Git Stash" },
  },
}
