-- ==============================================================
-- 🌐 Ultimate LSP + Formatter + CMP Configuration
-- Supports full stack: JS/TS, Java, Kotlin, Rust, Go, C/C++, Swift,
-- Python, PHP, Ruby, Scala, Elixir, C#, Dart/Flutter, Lua, Nix,
-- Terraform, SQL, Docker, K8s, etc.
-- ==============================================================
local M = {}

-- Mason auto-install servers
M.language_server = {
  -- === Web / JS / TS / Frontend ===
  "ts_ls",
  "denols",
  "eslint",
  "html",
  "cssls",
  "jsonls",
  "tailwindcss",
  "emmet_ls",
  "volar", -- Vue
  "svelte",
  "angularls",
  "astro",
  "graphql",
  "unocss",
  "remark_ls",
  "marksman",

  -- === Backend / API ===
  "pyright",
  "ruff",
  "rust_analyzer",
  "gopls",
  "clangd",
  "cmake",
  "bashls",
  "yamlfix",
  "yamlls",
  "dockerls",
  "docker_compose_language_service",
  "terraformls",
  "tflint",
  "helm_ls",
  "ansiblels",
  "taplo",
  -- "spectral",
  "buf_ls",
  "protolint",
  "opencl_ls",

  -- === Java / JVM ===
  "jdtls",
  "kotlin_language_server",
  "metals", -- Scala
  "groovyls",

  -- === Mobile / Cross-Platform ===
  "dartls", -- Flutter
  "omnisharp", -- C# / .NET / WPF
  "swift_mesonls", -- Swift
  "vala_ls", -- Vala
  "qml_lsp", -- QML
  "sourcekit", -- Swift alt

  -- === Web frameworks ===
  "prismals", -- Prisma ORM
  "intelephense", -- PHP / Laravel
  "phpactor",
  "twiggy_language_server", -- Twig templates
  "blade_formatter",

  -- === Functional ===
  "elixirls", -- Elixir / Phoenix
  "erlanglangls",
  "erl_language_server",
  -- "hls", -- Haskell
  "ocamllsp",
  "fsharp_language_server",
  "reason_ls",

  -- === Ruby ===
  "ruby_lsp",
  "solargraph",
  "sorbet",

  -- === Data / DB ===
  "sqlls",
  "sqls",
  "postgres_lsp",
  -- "r_language_server",

  -- === Infra / DevOps ===
  "nil_ls", -- Nix
  "jsonls",
  "yamlfix",
  "terraformls",
  "dockerls",
  "helm_ls",
  "kubernetes_ls",
  "ansiblels",
  "tflint",
  "snyk_ls",

  -- === Markup / Docs ===
  "lemminx", -- XML
  "texlab", -- LaTeX
  "markdown_oxide",
  "marksman",
  "prosemd_lsp",
  "vale_ls",

  -- === Blockchain / Smart Contracts ===
  -- "solidity_ls",
  -- "solc",
  -- "solang",
  --
  -- === Misc Languages ===
  "lua_ls",
  "luau_lsp",
  -- "nimls",
  "julials",
  "racket_langserver",
  "zls",
  "typst_lsp",
  "gdscript",
  "v_analyzer", -- V language
  "hyprls", -- Hyprlang
}

-- ==============================================================
-- 🎨 Formatters per language (used by conform.nvim / null-ls)
-- ==============================================================
M.formatter = {
  lua = { "stylua" },
  python = { "black", "isort", "ruff" },
  rust = { "rustfmt" },
  go = { "gofumpt", "goimports", "gofmt" },
  javascript = { "prettier" },
  typescript = { "prettier" },
  html = { "prettier" },
  css = { "prettier" },
  json = { "prettier" },
  yaml = { "prettier", "yamlfmt" },
  markdown = { "prettier", "markdownlint" },
  bash = { "shfmt" },
  sh = { "beautysh", "shfmt" },
  php = { "pint", "php-cs-fixer" },
  java = { "google-java-format" },
  kotlin = { "ktlint" },
  scala = { "scalafmt" },
  c = { "clang-format" },
  cpp = { "clang-format" },
  nix = { "nixfmt", "nixpkgs-fmt" },
  terraform = { "terraform_fmt" },
  sql = { "sqlfmt", "pg_format" },
  dart = { "dart_format" },
  swift = { "swiftformat" },
  ruby = { "rubocop", "standardrb" },
  elixir = { "mix" },
  haskell = { "ormolu", "fourmolu" },
  -- r = { "styler" },
  jsonc = { "prettier" },
  toml = { "taplo" },
  xml = { "xmllint" },
  dockerfile = { "hadolint" },
  typst = { "typstfmt" },
}

M.syntax = {
  -- === Web / JS / TS / Frontend ===
  "html",
  "css",
  "scss",
  "javascript",
  "typescript",
  "tsx",
  "vue",
  "svelte",
  "astro",
  "angular",
  "graphql",
  "json",
  "json5",
  "yaml",
  "markdown",
  "markdown_inline",
  "toml",
  "prisma",
  "regex",

  -- === Backend / API ===
  "python",
  "rust",
  "go",
  "c",
  "cpp",
  "cmake",
  "bash",
  "dockerfile",
  "terraform",
  "helm",
  "proto",
  "sql",
  "make",
  "ninja",

  -- === JVM / Java ===
  "java",
  "kotlin",
  "scala",
  "groovy",

  -- === Mobile / Cross-Platform ===
  "dart",
  "swift",
  "qml",
  "vala",
  "c_sharp",

  -- === Web frameworks / Templates ===
  "php",
  "twig",
  "blade",
  "jinja",
  "htmldjango",
  "eex",
  "heex",

  -- === Functional ===
  "elixir",
  "erlang",
  "haskell",
  "ocaml",
  "fsharp",
  "racket",
  "reason",
  "gleam",
  "purescript",

  -- === Ruby ===
  "ruby",

  -- === Data / DB ===
  "r",
  "sql",
  "json",
  "yaml",
  "toml",
  "csv",
  "proto",
  "graphql",

  -- === Infra / DevOps ===
  "nix",
  "dockerfile",
  "terraform",
  "hcl",
  "helm",
  "cue",
  "promql",
  "ini",
  "properties",

  -- === Docs / Markup ===
  "markdown",
  "markdown_inline",
  "latex",
  "rst",
  "vimdoc",

  -- === Blockchain / Smart Contracts ===
  "solidity",

  -- === Misc / System / Config ===
  "lua",
  "luadoc",
  "vim",
  "vimdoc",
  "hyprlang",
  "gitignore",
  "bash",
  "fish",
  "powershell",
  "json",
  "toml",
  "yaml",

  -- === Compiled / Others ===
  "nim",
  "julia",
  "r",
  "zig",
  "v",
  "gdscript",
  "typst",
  "slint",

  -- === Experimental / DSL ===
  "meson",
  "cmake",
  "nginx",
  "norg",
  "robot",
  "dhall",
  "d",
  "vala",
  "ungrammar",
  "templ",
  "puppet",
  "smithy",
  "rego",
}

-- ==============================================================
-- 🧠 Per-server settings (CMP + diagnostics + extras)
-- ==============================================================
M.cmp_settings = {
  lua_ls = {
    settings = {
      Lua = {
        runtime = { version = "LuaJIT" },
        diagnostics = { globals = { "vim" } },
        workspace = { checkThirdParty = false },
        telemetry = { enable = false },
      },
    },
  },

  ts_ls = {
    init_options = {
      hostInfo = "neovim",
    },
    settings = {
      typescript = {
        inlayHints = {
          includeInlayParameterNameHints = "all",
          includeInlayFunctionParameterTypeHints = true,
          includeInlayVariableTypeHints = true,
        },
      },
    },
  },

  html = {
    filetypes = { "html", "twig", "hbs", "blade", "ejs" },
  },

  cssls = {
    settings = {
      css = { validate = true },
      scss = { validate = true },
      less = { validate = true },
    },
  },

  jsonls = {
    settings = {
      json = {
        -- schemas = require("schemastore").json.schemas(),
        validate = { enable = true },
      },
    },
  },

  tailwindcss = {
    settings = {
      tailwindCSS = {
        experimental = {
          classRegex = { "tw`([^`]*)", 'tw="([^"]*)', "tw={([^}]*)" },
        },
      },
    },
  },

  rust_analyzer = {
    settings = {
      ["rust-analyzer"] = {
        cargo = { allFeatures = true },
        checkOnSave = { command = "clippy" },
      },
    },
  },

  gopls = {
    settings = {
      gopls = {
        analyses = { unusedparams = true, shadow = true },
        staticcheck = true,
      },
    },
  },

  jdtls = {
    settings = {
      java = {
        signatureHelp = { enabled = true },
        contentProvider = { preferred = "fernflower" },
      },
    },
  },

  kotlin_language_server = {},
  metals = {},

  pyright = {
    settings = {
      python = {
        analysis = {
          autoSearchPaths = true,
          useLibraryCodeForTypes = true,
          diagnosticMode = "workspace",
        },
      },
    },
  },

  dartls = {
    init_options = { onlyAnalyzeProjectsWithOpenFiles = true },
  },

  intelephense = {
    settings = {
      intelephense = {
        environment = { includePaths = { "vendor" } },
        files = { maxSize = 1000000 },
      },
    },
  },

  phpactor = {},

  ruby_lsp = {
    settings = {
      ruby = {
        formatting = true,
        diagnostics = true,
      },
    },
  },

  elixirls = {
    settings = {
      elixirLS = {
        dialyzerEnabled = false,
        fetchDeps = false,
      },
    },
  },

  omnisharp = {
    cmd = { "omnisharp" },
    enable_editorconfig_support = true,
    enable_ms_build_load_projects_on_demand = false,
  },

  clangd = {
    cmd = { "clangd", "--background-index", "--clang-tidy" },
  },

  terraformls = {},
  yamlls = {
    settings = {
      yaml = { keyOrdering = false },
    },
  },

  dockerls = {},
  graphql = {},
  solidity_ls = {},
  sqlls = {},
  nixd = {},
  bashls = {},
  texlab = {},
  marksman = {},
  lemminx = {},
  zls = {},
  r_language_server = {},
  typst_lsp = {},
}

-- Shortcut aliases
M.all_servers = M.language_server
M.all_formatters = M.formatter
M.all_cmp = M.cmp_settings

return M
