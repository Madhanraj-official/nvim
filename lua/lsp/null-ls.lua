-----------------------------------------------------------
-- 🧾 none-ls: Lint + Format fallback
-----------------------------------------------------------
return {
  "nvimtools/none-ls.nvim",
  event = "VeryLazy",
  dependencies = { "nvim-lua/plenary.nvim" },
  config = function()
    local null_ls = require("null-ls")
    null_ls.setup({
      sources = {
        null_ls.builtins.formatting.stylua,
        null_ls.builtins.formatting.prettier,
        null_ls.builtins.formatting.black,
      },
    })
  end,
}
