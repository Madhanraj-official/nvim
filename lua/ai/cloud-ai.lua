-------------------------------------------------------------------------
-- 🌐 Cloud AI Completion (Codeium – Inline like VS Code)
-------------------------------------------------------------------------
return {
  "Exafunction/codeium.vim",
  event = "InsertEnter",
  config = function()
    -- Disable default keymaps
    vim.g.codeium_disable_bindings = 1

    -- VS Code–style keymaps
    vim.keymap.set("i", "<C-g>", function()
      return vim.fn["codeium#Accept"]()
    end, { expr = true, silent = true, desc = "AI: Accept completion" })

    vim.keymap.set("i", "<C-;>", function()
      return vim.fn
    end, { expr = true, silent = true, desc = "AI: Next suggestion" })

    vim.keymap.set("i", "<C-,>", function()
      return vim.fn["codeium#CycleCompletions"](-1)
    end, { expr = true, silent = true, desc = "AI: Previous suggestion" })

    vim.keymap.set("i", "<C-x>", function()
      return vim.fn["codeium#Clear"]()
    end, { expr = true, silent = true, desc = "AI: Clear suggestion" })

    -- Ghost text (faint inline)
    vim.api.nvim_set_hl(0, "CodeiumVirtualText", { fg = "#555555", italic = true })
  end,
}
