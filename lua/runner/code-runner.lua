return {
  -----------------------------------------------------------
  -- Universal Runner (VSCode, JetBrains, Custom)
  -----------------------------------------------------------
  {
    "nvim-telescope/telescope.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    cmd = "RunProject",
    config = function()
      local telescope = require("telescope")
      local pickers = require("telescope.pickers")
      local finders = require("telescope.finders")
      local conf = require("telescope.config").values
      local Path = require("plenary.path")

      local function parse_vscode_launch()
        local launch_path = Path:new(".vscode/launch.json")
        if not launch_path:exists() then
          return {}
        end
        local ok, data = pcall(vim.fn.json_decode, launch_path:read())
        if not ok or not data.configurations then
          return {}
        end
        local results = {}
        for _, cfg in ipairs(data.configurations) do
          table.insert(results, {
            name = "[VSCode] " .. cfg.name,
            command = cfg.program or cfg.command or cfg.args and table.concat(cfg.args, " "),
          })
        end
        return results
      end

      local function parse_idea()
        local dir = ".idea/runConfigurations"
        if vim.fn.isdirectory(dir) == 0 then
          return {}
        end
        local results = {}
        for _, file in ipairs(vim.fn.globpath(dir, "*.xml", false, true)) do
          local name = file:match("([^/]+)%.xml$")
          table.insert(results, {
            name = "[IDEA] " .. name,
            command = "idea-run " .. name, -- You can implement your own script
          })
        end
        return results
      end

      local function parse_custom_runner()
        local json_path = Path:new(".runner.json")
        local lua_path = Path:new(".runner.lua")
        if json_path:exists() then
          local ok, data = pcall(vim.fn.json_decode, json_path:read())
          if ok and data then
            return data
          end
        elseif lua_path:exists() then
          local ok, data = pcall(dofile, ".runner.lua")
          if ok and data then
            return data
          end
        end
        return {}
      end

      local function get_all_runners()
        local all = {}
        for _, entry in ipairs(parse_vscode_launch()) do
          table.insert(all, entry)
        end
        for _, entry in ipairs(parse_idea()) do
          table.insert(all, entry)
        end
        for _, entry in ipairs(parse_custom_runner()) do
          table.insert(all, entry)
        end
        return all
      end

      local function run_command(cmd)
        require("toggleterm.terminal").Terminal
          :new({
            cmd = cmd,
            direction = "float",
            close_on_exit = false,
          })
          :toggle()
      end

      vim.api.nvim_create_user_command("RunProject", function()
        local runners = get_all_runners()
        if #runners == 0 then
          vim.notify("No runner found (.vscode / .idea / .runner.json)", vim.log.levels.WARN)
          return
        end
        pickers
          .new({}, {
            prompt_title = "Project Runners",
            finder = finders.new_table({
              results = runners,
              entry_maker = function(item)
                return {
                  value = item.command,
                  display = item.name,
                  ordinal = item.name,
                }
              end,
            }),
            sorter = conf.generic_sorter({}),
            attach_mappings = function(prompt_bufnr, map)
              local actions = require("telescope.actions")
              local state = require("telescope.actions.state")
              actions.select_default:replace(function()
                actions.close(prompt_bufnr)
                local selection = state.get_selected_entry()
                run_command(selection.value)
              end)
              return true
            end,
          })
          :find()
      end, { desc = "Open Universal Runner" })

      -- Keymap
      vim.keymap.set("n", "<leader>rp", "<cmd>RunProject<CR>", { desc = "Run Project" })
    end,
  },
}
