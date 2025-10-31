-- Luacheck configuration for Neovim Lua files

-- Globals provided by Neovim
globals = {
  "vim",
}

-- Ignore some warnings you usually don't care about
ignore = {
  "631", -- line is too long
  "212", -- unused argument
  "211", -- unused variable
}

-- Allow read/write access to globals in config files
read_globals = {
  "use", -- for packer or lazy.nvim setup
  "require",
}

-- Include your config’s Lua runtime files
stds = {
  "lua51", -- Lua 5.1 (used by Neovim)
}

-- Files or folders to include/exclude
files = {
  "lua/**/*.lua",
}

exclude_files = {
  "plugin/packer_compiled.lua", -- or "lazy-lock.json" equivalent
}
