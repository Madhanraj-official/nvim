-----------------------------------------------------------
-- ⚡ Blink: Completion Engine
-----------------------------------------------------------
return {
  "saghen/blink.cmp",
  dependencies = {
    "L3MON4D3/LuaSnip",
    "rafamadriz/friendly-snippets",
    "onsails/lspkind.nvim",
  },
  build = "cargo build --release",
  event = "InsertEnter",
  config = function()
    local lspkind = require("lspkind")
    require("blink.cmp").setup({
      keymap = {
        preset = "default",
        ["<CR>"] = { "accept", "fallback" },
      },
      appearance = {
        use_nvim_cmp_as_default = true,
        kind_icons = lspkind.presets.default,
      },
      sources = {
        default = { "lsp", "path", "snippets", "buffer" },
      },
      completion = {
        documentation = { auto_show = true, auto_show_delay_ms = 200 },
        menu = { border = "rounded" },
      },
      snippets = { preset = "luasnip" },
    })
    require("luasnip.loaders.from_vscode").lazy_load()
  end,
}
