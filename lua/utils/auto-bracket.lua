-- 🌸 Auto pairs for brackets, quotes, etc.
return {
  "windwp/nvim-autopairs",
  event = "VeryLazy",
  config = function()
    require("nvim-autopairs").setup({
      check_ts = true, -- use treesitter for better context
      fast_wrap = {},
    })
  end,
}
