return {
  "nvim-treesitter/nvim-treesitter",
  -- event = { "BufReadPre", "BufNewFile" },
  lazy = false,
  priority = 1000,
  -- cmd = {"TSInstall", "TSUpdate", "TSBufEnable", "TSBufDisable", "TSMOduleInfo"},
  build = ":TSUpdate",
  dependencies = {
    "windwp/nvim-ts-autotag",
  },
  -- config = function()
  --   -- import nvim-treesitter plugin
  --   -- local treesitter = require("nvim-treesitter.configs")
  --   local treesitter = require("nvim-treesitter.configs")
  --
  --   -- configure treesitter
  --   treesitter.setup({ -- enable syntax highlighting
  
  config = function()
    local status_ok, configs = pcall(require, "nvim-treesitter.configs")
    if not status_ok then
      return
  end

  configs.setup({
    -- ensure these language parsers are installed
    ensure_installed = {
      "markdown",
      "markdown_inline",
      "bash",
      "lua",
      "vim",
      "gitignore",
      "query",
      "vimdoc",
      "c",
      "perl",
      "powershell",
      "python",
    },
    sync_install = false,
    auto_install = true,
    highlight = {
      enable = true,
    },
    -- enable indentation
    indent = {
      enable = true
    },
    -- enable autotagging (w/ nvim-ts-autotag plugin)
    autotag = {
      enable = true,
    },
    incremental_selection = {
      enable = true,
      keymaps = {
        init_selection = "<C-space>",
        node_incremental = "<C-space>",
        scope_incremental = false,
        node_decremental = "<bs>",
      },
    },
    })
  -- config = function(_, opts)
  --   local status_ok, configs = pcall(require, "nvim-treesitter.configs")
  --   if not status_ok then
  --     return
  -- end
  end,
}
