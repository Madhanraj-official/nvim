-----------------------------------------------------------
-- 🌳 Treesitter: Syntax Highlighting
-----------------------------------------------------------
return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  event = { "BufReadPost", "BufNewFile" },
  config = function()
    require("nvim-treesitter.configs").setup({
      ensure_installed = require("config.lang").treesitter,
      highlight = { enable = true },
      indent = { enable = true },
    })
  end,
}
