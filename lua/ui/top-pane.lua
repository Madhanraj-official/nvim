-- 🧭 Top pane: Lualine (status bar)
return {
  "akinsho/bufferline.nvim",
  event = "VeryLazy",
  dependencies = "nvim-tree/nvim-web-devicons",

  config = function()
    require("bufferline").setup({
      options = {
        show_buffer_close_icons = false,
        show_close_icon = false,
        separator_style = "slant",
        always_show_bufferline = true,
        diagnostics = "nvim_lsp",

        offsets = {
          {
            filetype = "NvimTree",
            text = function()
              local project = vim.fn.fnamemodify(vim.fn.getcwd(), ":t")
              return "📁 " .. project
            end,
            highlight = "Directory",
            separator = true,
          },
        },
      },
    })

    vim.opt.termguicolors = true
    vim.opt.showtabline = 2
  end,
}
