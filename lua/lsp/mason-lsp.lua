return {

  -----------------------------------------------------------
  -- 🧩 Mason: LSP/DAP/Linter/Formatter Installer
  -----------------------------------------------------------
  {
    "williamboman/mason.nvim",
    build = ":MasonUpdate",
    event = "VeryLazy",
    config = function()
      require("mason").setup({
        ui = {
          border = "rounded",
          icons = {
            package_installed = "✓",
            package_pending = "➜",
            package_uninstalled = "✗",
          },
        },
      })
    end,
  },
}
