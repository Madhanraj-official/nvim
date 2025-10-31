-----------------------------------------------------------
-- Notification Popup System
-----------------------------------------------------------
return {
  "rcarriga/nvim-notify",
  event = "VeryLazy",
  config = function()
    local notify = require("notify")
    notify.setup({
      stages = "slide",
      timeout = 3000,
      render = "compact",
      background_colour = "#1e1e2e",
      minimum_width = 30,
      icons = {
        ERROR = "",
        WARN = "",
        INFO = "",
        DEBUG = "",
        TRACE = "✎",
      },
    })
    vim.notify = notify
  end,
}
