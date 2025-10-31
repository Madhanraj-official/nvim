return {
  -- Main dashboard
  "nvimdev/dashboard-nvim",
  event = "VimEnter",
  dependencies = {
    "nvim-tree/nvim-web-devicons",
    "nvim-telescope/telescope.nvim",
    "ahmedkhalf/project.nvim", -- project manager
    "mikavilpas/yazi.nvim", -- TUI file explorer
    "nvim-lua/plenary.nvim",
  },
  config = function()
    ------------------------------------------------------------
    -- 🧭 Project management setup
    ------------------------------------------------------------
    require("project_nvim").setup({
      detection_methods = { "pattern" },
      patterns = { ".git", "package.json", "Makefile", "CMakeLists.txt" },
      silent_chdir = true,
    })
    require("telescope").load_extension("projects")

    ------------------------------------------------------------
    -- 🗂️ Yazi setup
    ------------------------------------------------------------
    require("yazi").setup({
      open_for_directories = true,
      float = true,
    })

    ------------------------------------------------------------
    -- ⚡ Dashboard setup
    ------------------------------------------------------------
    local db = require("dashboard")

    -- Custom functions
    local function open_yazi()
      vim.cmd("Yazi")
    end

    local function open_projects()
      vim.cmd("Telescope projects")
    end

    local function clone_project()
      vim.ui.input({ prompt = "🔗 Enter Git Clone URL: " }, function(url)
        if not url or url == "" then
          vim.notify("No URL provided", vim.log.levels.WARN)
          return
        end

        local name = url:match("([^/]+)%.git$") or "new-project"
        local path = vim.fn.expand("~/Projects/" .. name)
        vim.fn.mkdir(vim.fn.expand("~/Projects"), "p")

        local cmd = string.format("git clone %s %s", url, path)
        vim.notify("Cloning " .. url .. " ...", vim.log.levels.INFO)
        vim.fn.jobstart(cmd, {
          on_exit = function(_, code)
            if code == 0 then
              vim.notify("✅ Cloned to " .. path, vim.log.levels.INFO)
              vim.cmd("cd " .. path)
              vim.cmd("Yazi " .. path)
            else
              vim.notify("❌ Failed to clone repository", vim.log.levels.ERROR)
            end
          end,
        })
      end)
    end

    -- Dashboard UI
    db.setup({
      theme = "doom",
      config = {
        header = {
          "",
          "███╗   ███╗ █████╗ ██████╗ ██╗  ██╗ █████╗ ███╗   ██╗██████╗  █████╗      ██╗",
          "████╗ ████║██╔══██╗██╔══██╗██║  ██║██╔══██╗████╗  ██║██╔══██╗██╔══██╗     ██║",
          "██╔████╔██║███████║██║  ██║███████║███████║██╔██╗ ██║██████╔╝███████║     ██║",
          "██║╚██╔╝██║██╔══██║██║  ██║██╔══██║██╔══██║██║╚██╗██║██╔══██╗██╔══██║██   ██║",
          "██║ ╚═╝ ██║██║  ██║██████╔╝██║  ██║██║  ██║██║ ╚████║██║  ██║██║  ██║╚█████╔╝",
          "╚═╝     ╚═╝╚═╝  ╚═╝╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═╝╚═╝  ╚═══╝╚═╝  ╚═╝╚═╝  ╚═╝ ╚════╝ ",

          "I Love Neovim",
          "",
        },

        center = {
          {
            icon = "📁 ",
            desc = "Open File Explorer (Yazi)",
            key = "e",
            action = open_yazi,
          },
          {
            icon = "🧠 ",
            desc = "Find File (Telescope)",
            key = "f",
            action = "Telescope find_files",
          },
          {
            icon = "📂 ",
            desc = "Open Projects (Telescope)",
            key = "p",
            action = open_projects,
          },
          {
            icon = "🔗 ",
            desc = "Clone from Git",
            key = "g",
            action = clone_project,
          },
          {
            icon = "🕑 ",
            desc = "Recent Files",
            key = "r",
            action = "Telescope oldfiles",
          },
          {
            icon = "⚙️ ",
            desc = "Update Plugins",
            key = "u",
            action = "Lazy sync",
          },
          {
            icon = "🚪 ",
            desc = "Quit Neovim",
            key = "q",
            action = "qa",
          },
        },

        footer = function()
          local stats = require("lazy").stats()
          local ms = (math.floor(stats.startuptime * 100 + 0.5) / 100)
          return {
            "",
            "⚡ Loaded " .. stats.loaded .. "/" .. stats.count .. " plugins in " .. ms .. "ms",
            "📂 Projects • 🧭 Yazi • 🔗 Git Ready",
          }
        end,
      },
    })
  end,
}
