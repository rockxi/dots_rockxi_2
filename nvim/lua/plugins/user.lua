-- You can also add or configure plugins by creating files in this `plugins/` folder
-- Here are some examples:

---@type LazySpec
return {

  -- == Examples of Adding Plugins == 
  'mfussenegger/nvim-dap',
  'mfussenegger/nvim-dap-python',
  "andweeb/presence.nvim",
  "github/copilot.vim",
  "nvim-java/starter-lazyvim",
{
  "MeanderingProgrammer/render-markdown.nvim",
  ft = { "markdown", "quarto" }, -- lazy load при открытии md и quarto
  dependencies = {
    "nvim-treesitter/nvim-treesitter",
    "echasnovski/mini.nvim", -- можно заменить на mini.icons или nvim-web-devicons
  },
  opts = {
    enabled = true,
    preset = "obsidian",  -- имитация стиля Obsidian (можно: "lazy", "none")
    file_types = { "markdown", "quarto" },
    render_modes = { "n", "v" },
    nested = true,
  },
  config = function(_, opts)
    require("render-markdown").setup(opts)
  end,
},
{
  "lervag/vimtex",
  lazy = false,
  init = function()
    vim.g.vimtex_view_method = "zathura"
  end
},
  {
    "szw/vim-maximizer",
    lazy = false,
    config = function()
      vim.keymap.set("n", "<leader>r", ":MaximizerToggle<CR>", { noremap = true, silent = true })
    end,
  },
  {
    "ray-x/lsp_signature.nvim",
    event = "BufRead",
    config = function() require("lsp_signature").setup() end,
  },
  {
    "rcarriga/nvim-notify",
    opts = {
      background_colour = "#1a1b26", -- ваш цвет фона
    },
  },

  -- == Examples of Overriding Plugins ==

  -- customize alpha options
  {
    "goolord/alpha-nvim",
    opts = function(_, opts)
      -- customize the dashboard header
opts.section.header.val = {
"  ██████   ██████   ██████ ██   ██ ██    ██ ██",
"  ██   ██ ██    ██ ██      ██  ██   ██  ██  ██",
"  ██████  ██    ██ ██      █████      ██    ██",
"  ██   ██ ██    ██ ██      ██  ██   ██  ██  ██",
"  ██   ██  ██████   ██████ ██   ██ ██    ██ ██",
"",
"███    ██ ███████  ██████  ██    ██ ██ ███    ███",
"████   ██ ██      ██    ██ ██    ██ ██ ████  ████",
"██ ██  ██ █████   ██    ██ ██    ██ ██ ██ ████ ██",
"██  ██ ██ ██      ██    ██  ██  ██  ██ ██  ██  ██",
"██   ████ ███████  ██████    ████   ██ ██      ██",
}
      return opts
    end,
  },

  -- You can disable default plugins as follows:
  { "max397574/better-escape.nvim", enabled = false },
  -- You can also easily customize additional setup of plugins that is outside of the plugin's setup call
  {
    "L3MON4D3/LuaSnip",
    config = function(plugin, opts)
      require "astronvim.plugins.configs.luasnip"(plugin, opts) -- include the default astronvim config that calls the setup call
      -- add more custom luasnip configuration such as filetype extend or custom snippets
      local luasnip = require "luasnip"
      luasnip.filetype_extend("javascript", { "javascriptreact" })
    end,
  },

  {
    "windwp/nvim-autopairs",
    config = function(plugin, opts)
      require "astronvim.plugins.configs.nvim-autopairs"(plugin, opts) -- include the default astronvim config that calls the setup call
      -- add more custom autopairs configuration such as custom rules
      local npairs = require "nvim-autopairs"
      local Rule = require "nvim-autopairs.rule"
      local cond = require "nvim-autopairs.conds"
      npairs.add_rules(
        {
          Rule("$", "$", { "tex", "latex" })
            -- don't add a pair if the next character is %
            :with_pair(cond.not_after_regex "%%")
            -- don't add a pair if  the previous character is xxx
            :with_pair(
              cond.not_before_regex("xxx", 3)
            )
            -- don't move right when repeat character
            :with_move(cond.none())
            -- don't delete if the next character is xx
            :with_del(cond.not_after_regex "xx")
            -- disable adding a newline when you press <cr>
            :with_cr(cond.none()),
        },
        -- disable for .vim files, but it work for another filetypes
        Rule("a", "a", "-vim")
      )
    end,
  },
}
