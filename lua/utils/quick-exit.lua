-----------------------------------------------------------
-- 🚪 Quick Exit / Save / Close Shortcuts (Which-Key)
-----------------------------------------------------------
return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  config = function()
    local wk = require("which-key")
    wk.setup({
      win = { border = "rounded" },
      layout = { align = "center" },
    })

    wk.register({
      ["<leader>w"] = { ":w<CR>", "💾 Save File" },
      ["<leader>q"] = { ":q<CR>", "🚪 Quit Window" },
      ["<leader>Q"] = { ":qa!<CR>", "❌ Quit All" },
      ["<leader>c"] = { ":bd<CR>", "🗑 Close Buffer" },
      ["<leader>x"] = { ":wq<CR>", "✅ Save & Quit" },
      ["<leader>r"] = { ":e!<CR>", "🔁 Reload File" },
      ["<leader>s"] = { ":wa<CR>", "📂 Save All" },
    })
  end,
}
