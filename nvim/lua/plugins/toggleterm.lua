return {
  "akinsho/toggleterm.nvim",
  config = function(_, opts)
    require("toggleterm").setup({
      direction = "float",
      shade_terminals = true,
      shading_factor = 3,
      on_open = function(term)
        local venv_activate_script = vim.fn.getcwd() .. "/.venv/bin/activate"
        if vim.fn.filereadable(venv_activate_script) == 1 then
          vim.defer_fn(function()
            vim.api.nvim_chan_send(
              term.job_id,
              "source " .. venv_activate_script .. "\n"
            )
          end, 0)
        end
      end,
      execs = {
        {
          cmd = "tv",
          key = [[<leader>tv]],
          direction = "vertical",
        },
      },
    })
  end,
}
