return {
  -----------------------------------------------------------
  -- Modern Popup UI (Commands, Notifications, Messages)
  -----------------------------------------------------------
  {
    "folke/noice.nvim",
    event = "VeryLazy",
    dependencies = {
      "MunifTanjim/nui.nvim",
      "rcarriga/nvim-notify",
    },
    config = function()
      require("noice").setup({
        cmdline = {
          view = "cmdline_popup",
          format = {
            cmdline = { pattern = "^:", icon = "", lang = "vim" },
            search_down = { kind = "search", pattern = "^/", icon = " ", lang = "regex" },
            search_up = { kind = "search", pattern = "^%?", icon = " ", lang = "regex" },
          },
        },
        messages = {
          view = "mini",
          view_error = "notify",
          view_warn = "notify",
        },
        popupmenu = {
          enabled = true,
          backend = "nui",
        },
        lsp = {
          progress = { enabled = false },
          hover = { enabled = true, view = "popup" },
          signature = { enabled = true, view = "popup" },
        },
        presets = {
          bottom_search = false,
          command_palette = true,
          long_message_to_split = true,
          inc_rename = true,
          lsp_doc_border = true,
        },
      })

      -----------------------------------------------------------
      -- 🔑 Keymaps for Noice and Notify
      -----------------------------------------------------------
      local keymap = vim.keymap.set
      local opts = { silent = true, noremap = true }

      keymap("n", "<leader>nn", function()
        require("noice").cmd("history")
      end, vim.tbl_extend("force", opts, { desc = "🕘 Noice Message History" }))

      keymap("n", "<leader>nl", function()
        require("noice").cmd("last")
      end, vim.tbl_extend("force", opts, { desc = "💬 Last Noice Message" }))

      keymap("n", "<leader>nd", function()
        require("noice").cmd("dismiss")
      end, vim.tbl_extend("force", opts, { desc = "❌ Dismiss All Notifications" }))

      keymap(
        "n",
        "<leader>nc",
        "<cmd>Noice clean<CR>",
        vim.tbl_extend("force", opts, { desc = "🧹 Clear Noice Data" })
      )
    end,
  },

  -----------------------------------------------------------
  -- LSP Progress Spinner (Fidget)
  -----------------------------------------------------------
  {
    "j-hui/fidget.nvim",
    event = "LspAttach",
    config = function()
      require("fidget").setup({
        progress = {
          suppress_on_insert = true,
          display = {
            done_icon = "✔",
          },
        },
        notification = {
          window = {
            border = "rounded",
            winblend = 10,
          },
        },
      })
    end,
  },
}
