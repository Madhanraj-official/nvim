return {
  -----------------------------------------------------------
  -- 🧭 Buffer + Tab Navigation
  -----------------------------------------------------------
  "akinsho/bufferline.nvim",
  version = "*",
  dependencies = "nvim-tree/nvim-web-devicons",
  event = "VeryLazy",
  config = function()
    require("bufferline").setup({
      options = {
        mode = "buffers",
        separator_style = "slant",
        diagnostics = "nvim_lsp",
        show_buffer_close_icons = false,
        always_show_bufferline = true,
        offsets = {
          { filetype = "NvimTree", text = "📁 File Explorer", padding = 1 },
        },
      },
    })

    -- Keymaps
    vim.keymap.set("n", "<S-l>", ":BufferLineCycleNext<CR>", { desc = "Next Buffer" })
    vim.keymap.set("n", "<S-h>", ":BufferLineCyclePrev<CR>", { desc = "Prev Buffer" })
    vim.keymap.set("n", "<leader>bd", ":bdelete<CR>", { desc = "Close Buffer" })
  end,
}
