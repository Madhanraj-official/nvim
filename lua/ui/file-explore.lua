return {
  "nvim-tree/nvim-tree.lua",
  version = "*",
  lazy = false,
  dependencies = {
    "DaikyXendo/nvim-material-icon", -- material icons
    "nvim-tree/nvim-web-devicons",
  },

  config = function()
    -----------------------------------------------------------
    -- 🌈 Load Material Icons
    -----------------------------------------------------------
    local devicons_ok, devicons = pcall(require, "nvim-web-devicons")
    if not devicons_ok then
      vim.notify("nvim-web-devicons not found!", vim.log.levels.ERROR)
      return
    end

    -- Folder color map (by name)
    local folder_color_map = {
      src = "#7aa2f7",
      config = "#e0af68",
      test = "#9ece6a",
      assets = "#bb9af7",
      docs = "#7dcfff",
      build = "#f7768e",
      public = "#ff9e64",
      node_modules = "#565f89",
      lib = "#73daca",
      dist = "#f7768e",
    }

    local folder_icon_map = {
      src = "",
      config = "",
      test = "",
      assets = "",
      docs = "",
      build = "",
      public = "",
      node_modules = "",
      lib = "",
      dist = "",
    }

    devicons.setup({
      color_icons = true,
      default = true,
    })

    local highlight_prefix = "DevIconFolder"
    for name, color in pairs(folder_color_map) do
      local icon = folder_icon_map[name] or ""
      devicons.set_icon({
        [name] = {
          icon = icon,
          color = color,
          cterm_color = "White",
          name = highlight_prefix .. name,
        },
      })
    end

    -----------------------------------------------------------
    -- ⚙️ Nvim-tree Setup
    -----------------------------------------------------------
    vim.g.loaded_netrw = 1
    vim.g.loaded_netrwPlugin = 1
    vim.opt.termguicolors = true

    local function get_project_name()
      return vim.fn.fnamemodify(vim.fn.getcwd(), ":t")
    end

    require("nvim-tree").setup({
      sort = { sorter = "case_sensitive" },
      sync_root_with_cwd = true,
      respect_buf_cwd = true,
      reload_on_bufenter = true,

      view = {
        width = 36,
        side = "left",
        signcolumn = "yes",
        preserve_window_proportions = true,
      },

      renderer = {
        root_folder_label = function()
          return "📁 " .. get_project_name()
        end,
        highlight_git = true,
        highlight_opened_files = "name",
        indent_markers = { enable = true },
        indent_width = 2,

        icons = {
          show = {
            file = true,
            folder = true,
            folder_arrow = true,
            git = true,
          },
          glyphs = {
            default = "󰈚",
            symlink = "",
            folder = {
              arrow_closed = "",
              arrow_open = "",
              default = "",
              open = "",
              empty = "",
              empty_open = "",
            },
            git = {
              unstaged = "✗",
              staged = "✓",
              unmerged = "",
              renamed = "➜",
              untracked = "★",
              deleted = "",
              ignored = "◌",
            },
          },
        },
      },

      diagnostics = {
        enable = true,
        show_on_dirs = true,
        icons = {
          hint = "󰌵",
          info = "",
          warning = "",
          error = "",
        },
      },

      git = {
        enable = true,
        ignore = false,
        timeout = 500,
      },

      filters = {
        dotfiles = false,
        git_ignored = false,
        custom = { ".DS_Store", "node_modules" },
      },

      actions = {
        open_file = {
          resize_window = true,
          quit_on_open = true,
        },
      },

      update_focused_file = {
        enable = true,
        update_cwd = true,
      },
    })

    -----------------------------------------------------------
    -- 🔁 Reapply icons when colorscheme changes
    -----------------------------------------------------------
    vim.api.nvim_create_autocmd("ColorScheme", {
      callback = function()
        for name, color in pairs(folder_color_map) do
          local icon = folder_icon_map[name] or ""
          devicons.set_icon({
            [name] = {
              icon = icon,
              color = color,
              name = highlight_prefix .. name,
            },
          })
        end
      end,
    })

    -----------------------------------------------------------
    -- 🔑 Keymaps
    -----------------------------------------------------------
    vim.keymap.set("n", "<leader>e", "<cmd>NvimTreeToggle<CR>", { desc = "📂 Toggle File Explorer" })
    vim.keymap.set("n", "<leader>f", "<cmd>NvimTreeFindFile<CR>", { desc = "🔍 Find Current File in Tree" })
    vim.keymap.set("n", "<leader>r", "<cmd>NvimTreeRefresh<CR>", { desc = "🔄 Refresh Tree" })
  end,
}
