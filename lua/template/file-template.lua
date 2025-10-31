-----------------------------------------------------------
-- 🧩 File Templates (class, interface, React component, etc.)
-----------------------------------------------------------
return {
  "cvigilv/esqueleto.nvim",
  event = "BufNewFile",
  config = function()
    require("esqueleto").setup({
      templates_path = vim.fn.stdpath("config") .. "/templates/files",
      enable_placeholders = true,
      placeholders = {
        AUTHOR = os.getenv("USER"),
        DATE = os.date("%Y-%m-%d"),
      },
    })

    vim.keymap.set("n", "<leader>nf", ":Esqueleto<CR>", { desc = "📄 New File from Template" })
  end,
}
