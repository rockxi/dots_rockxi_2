local lazypath = vim.env.LAZY or vim.fn.stdpath "data" .. "/lazy/lazy.nvim"
if not (vim.env.LAZY or (vim.uv or vim.loop).fs_stat(lazypath)) then
  vim.fn.system({ "git", "clone", "--filter=blob:none", "https://github.com/folke/lazy.nvim.git", "--branch=stable", lazypath })
end
vim.opt.rtp:prepend(lazypath)

if not pcall(require, "lazy") then
  vim.api.nvim_echo({ { ("Unable to load lazy from: %s\n"):format(lazypath), "ErrorMsg" }, { "Press any key to exit...", "MoreMsg" } }, true, {})
  vim.fn.getchar()
  vim.cmd.quit()
end
require "lazy_setup"
require "polish"
require('toggleterm').setup{
    size = function(term)
        return term.direction == 'vertical' and vim.o.columns * 0.4 or 20
    end
}

-- переключение между вкладками 
-- vim.api.nvim_set_keymap('n', '<Leader>j', ':bnext<CR>', { noremap = true, silent = true })
-- vim.api.nvim_set_keymap('n', '<Leader>k', ':bprevious<CR>', { noremap = true, silent = true })



vim.keymap.set('i', '<C-L>', 'copilot#Accept("\\<CR>")', {
          expr = true,
          replace_keycodes = false
        })
vim.g.copilot_no_tab_map = true
-- vim.api.nvim_set_keymap('n', '<C-L>', 'copilot#Accept("\\<CR>")', { noremap = true, silent = true })
-- require('codecompanion').setup{
--     adapters = {
--         chat = 'xai'
--     }
-- }

local Terminal = require('toggleterm.terminal').Terminal
local py_term = Terminal:new({
    cmd = "uv run",
    dir = "git_dir",
    direction = "vertical",
    hidden = true,
    close_on_exit = false,
    on_open = function(term)
        vim.cmd("startinsert!")
    end,
})


vim.api.nvim_set_keymap('n', '<F2>', '<cmd>lua vim.lsp.buf.rename()<CR>', { noremap = true, silent = true })


function _G.open_python_term()
    local file_path = vim.api.nvim_buf_get_name(0)
    py_term.cmd = "uv run " .. vim.fn.shellescape(file_path) .. " && echo 'Press ENTER to exit...'"
    py_term:toggle()
end


function _G.open_python_term_main()
    local file_path = vim.fn.getcwd() .. '/main.py'
    py_term.cmd = "unset HTTP_PROXY && unset HTTPS_PROXY && uv run " .. vim.fn.shellescape(file_path) .. " && echo 'Press ENTER to exit...'"
    py_term:toggle()
end

vim.keymap.set("n", "<leader>tt", function() require("neotest").run.run() end)
vim.keymap.set("n", "<leader>tf", function() require("neotest").run.run(vim.fn.expand("%")) end)
vim.keymap.set("n", "<leader>ts", function() require("neotest").summary.toggle() end)
-- vim.keymap.set("n", "<leader>td", function() require("neotest").run.run({strategy = "dap"}) end)
vim.keymap.set("n", "<leader>ta", function()
  require("neotest").summary.open()
  require("neotest").run.run({ suite = true })
end, { desc = "Run all tests and show summary" })
-- vim.api.nvim_set_keymap('n', '<Leader>tt', '<cmd>lua open_python_term()<CR>', { noremap = true, silent = true })
-- vim.api.nvim_set_keymap('n', '<Leader>tr', '<cmd>lua open_python_term_main()<CR>', { noremap = true, silent = true })
