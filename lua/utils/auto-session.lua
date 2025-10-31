-----------------------------------------------------------
-- 💼 AutoSession: Restore last workspace/project
-----------------------------------------------------------
return {
  "rmagatti/auto-session",
  lazy = true,
  config = function()
    require("auto-session").setup({
      auto_restore_enabled = true,
      auto_save_enabled = true,
      auto_session_suppress_dirs = { "~/", "/" },
      log_level = "error",
      auto_session_enable_last_session = true,
    })
  end,
}
