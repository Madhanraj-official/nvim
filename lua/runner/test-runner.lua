-----------------------------------------------------------
-- Test Runner (via neotest)
-----------------------------------------------------------
return {
  "nvim-neotest/neotest",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-treesitter/nvim-treesitter",
    "antoinemadec/FixCursorHold.nvim",
    "nvim-neotest/neotest-python",
    "nvim-neotest/neotest-jest",
    "rouge8/neotest-rust",
  },
  config = function()
    local neotest = require("neotest")
    neotest.setup({
      adapters = {
        require("neotest-python")({}),
        require("neotest-jest")({ jestCommand = "npm test --" }),
        require("neotest-rust")({}),
      },
    })
    vim.keymap.set("n", "<leader>tr", function()
      neotest.run.run()
    end, { desc = "Run Nearest Test" })
    vim.keymap.set("n", "<leader>tf", function()
      neotest.run.run(vim.fn.expand("%"))
    end, { desc = "Run File Tests" })
  end,
}
