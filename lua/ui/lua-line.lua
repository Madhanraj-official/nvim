return {
  "nvim-lualine/lualine.nvim",
  event = "VeryLazy",
  dependencies = {
    "nvim-tree/nvim-web-devicons",
    "folke/noice.nvim",
    "j-hui/fidget.nvim",
  },

  config = function()
    local ok, lualine = pcall(require, "lualine")
    if not ok then
      return
    end

    -- 🌀 Setup Fidget (LSP progress)
    pcall(function()
      require("fidget").setup({})
    end)

    -- 💡 Mode icons
    local mode_icons = {
      n = "󰀘", -- Normal
      i = "", -- Insert
      v = "󰈈", -- Visual
      V = "󰈈", -- Visual Line
      ["␖"] = "󰈈", -- Visual Block
      c = "", -- Command
      R = "󰑍", -- Replace
      s = "󰆟", -- Select
    }

    -- ⚠️ Diagnostic icons
    local diagnostics_symbols = {
      error = " ",
      warn = " ",
      info = " ",
      hint = "󰌵 ",
    }

    -- 🌈 Rounded separators
    local separators = { left = " ", right = " " }

    -- ✅ Fixed: new API (no deprecation)
    local function lsp_clients()
      local clients = vim.lsp.get_clients({ bufnr = 0 })
      if not clients or #clients == 0 then
        return "󰒡 No LSP"
      end
      local names = {}
      for _, c in ipairs(clients) do
        table.insert(names, c.name)
      end
      return " " .. table.concat(names, ", ")
    end

    -- 🧠 Noice command integration
    local function noice_cmd()
      if package.loaded["noice"] and require("noice").api.status.command.has() then
        return require("noice").api.status.command.get()
      end
      return ""
    end

    lualine.setup({
      options = {
        theme = "auto",
        globalstatus = true,
        icons_enabled = true,
        section_separators = separators,
        component_separators = { left = "", right = "" },
        disabled_filetypes = { "dashboard", "alpha", "NvimTree" },
      },

      sections = {
        -- 🅰 Mode
        lualine_a = {
          {
            "mode",
            fmt = function(s)
              local icon = mode_icons[vim.fn.mode()] or ""
              return icon .. " " .. s
            end,
            padding = { left = 1, right = 1 },
          },
        },

        -- 🅱 Git + Diagnostics
        lualine_b = {
          { "branch", icon = "" },
          { "diff", symbols = { added = " ", modified = " ", removed = " " } },
          { "diagnostics", symbols = diagnostics_symbols },
        },

        -- 🅲 Filename
        lualine_c = {
          { "filename", path = 1, symbols = { modified = " ", readonly = "" } },
        },

        -- 🆇 LSP, Noice, Encoding, Filetype
        lualine_x = {
          {
            noice_cmd,
            color = { fg = "#ff9e64" },
            cond = function()
              return noice_cmd() ~= ""
            end,
          },
          { lsp_clients },
          { "encoding" },
          { "filetype" },
        },

        -- 🆈 Progress
        lualine_y = { "progress" },

        -- 🆉 Location
        lualine_z = { "location" },
      },

      inactive_sections = {
        lualine_a = {},
        lualine_b = {},
        lualine_c = { { "filename", path = 1 } },
        lualine_x = { "location" },
        lualine_y = {},
        lualine_z = {},
      },

      extensions = { "nvim-tree", "quickfix", "man", "fugitive" },
    })
  end,
}
