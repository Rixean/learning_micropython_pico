return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "nvim-tree/nvim-web-devicons", -- optional, but recommended
    },
    lazy = false, -- neo-tree will lazily load itself

    config = function()
      require("neo-tree").setup({
        window = {
          width = 30 -- defaults to 40
        },
        filesystem = {
          filtered_items = {
            visible = true,
            --hide_dotfiles = false,
            --hide_gitignored = false,
            --hide_hidden = false,
          },
        },
        default_component_configs = {
          modified = {
            highlight = "NeoTreeGitModified",
          },
        },
      })

      -- Neo-Tree Keymaps
      vim.keymap.set("n", "<A-e>", ":Neotree toggle<CR>", {desc = "Toggle Neo-Tree"})
    end,
  }
}
