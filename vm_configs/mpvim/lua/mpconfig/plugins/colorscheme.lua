return {
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("tokyonight").setup({
        style = "day"
      })
      -- load the colorscheme here
      vim.cmd([[colorscheme tokyonight]])
    end,
  }
}

