-----------------------------------------------------------
-- 💾 Autosave on focus loss / buffer switch
-----------------------------------------------------------
return {
  "pocco81/auto-save.nvim",
  event = { "InsertLeave", "TextChanged" },
  config = function()
    require("auto-save").setup({
      enabled = true,
      execution_message = {
        message = function()
          return "💾 Auto-saved at " .. vim.fn.strftime("%H:%M:%S")
        end,
        dim = 0.18,
      },
      trigger_events = { "BufLeave", "FocusLost", "InsertLeave", "TextChanged" },
      condition = function(buf)
        local fn = vim.fn
        local utils = require("auto-save.utils.data")
        if fn.getbufvar(buf, "&modifiable") == 1 and utils.not_in(fn.expand("%:t"), { "COMMIT_EDITMSG" }) then
          return true
        end
        return false
      end,
      debounce_delay = 135,
    })
  end,
}
