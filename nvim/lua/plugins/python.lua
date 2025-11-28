return {
  {
    "mfussenegger/nvim-dap-python",
    keys = {
      {
        mode = "n",
        "<leader>df",
        function()
          require("dap-python").test_method()
        end,
      },
    },
    config = function()
      require("dap-python").setup(vim.g.python_host_prog or "~/.venv/bin/python")
      require("dap-python").test_runner = "pytest"
    end,
  },
  {
    {
      "nvim-neotest/neotest",
      dependencies = {
        "nvim-lua/plenary.nvim",
        "nvim-treesitter/nvim-treesitter",
        "antoinemadec/FixCursorHold.nvim",
        "nvim-neotest/nvim-nio",
        "nvim-neotest/neotest-python",
      },
      config = function()
        require("neotest").setup({
          adapters = {
            require("neotest-python")({
              runner = "pytest",
            }),
          },
        })
      end,
    },
  }
}
