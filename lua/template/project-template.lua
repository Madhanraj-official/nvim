-----------------------------------------------------------
-- 🗂 Project Template Generator (like JetBrains “New Project”)
-----------------------------------------------------------
return {
  "pianocomposer321/project-templates.nvim",
  cmd = { "LoadTemplate", "SaveAsTemplate" },
  dependencies = { "nvim-lua/plenary.nvim", "nvim-telescope/telescope.nvim" },
  config = function()
    require("project_templates").setup({
      templates_dir = vim.fn.stdpath("config") .. "/templates/projects",
      placeholders = {
        NAME = true,
        AUTHOR = os.getenv("USER"),
        DATE = os.date("%Y-%m-%d"),
      },
    })

    vim.keymap.set("n", "<leader>np", ":LoadTemplate<CR>", { desc = "🪄 New Project from Template" })
    vim.keymap.set("n", "<leader>sp", ":SaveAsTemplate<CR>", { desc = "💾 Save Project as Template" })
  end,
}
