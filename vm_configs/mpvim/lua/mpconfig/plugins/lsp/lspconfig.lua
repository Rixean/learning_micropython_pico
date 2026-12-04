return {
  "neovim/nvim-lspconfig",

  event = { "BufReadPre", "BufNewFile" },

  dependencies = {
    "hrsh7th/cmp-nvim-lsp",
    { "antosha417/nvim-lsp-file-operations", config = true },
    { "folke/neodev.nvim", opts = {} },
    { "akinsho/toggleterm.nvim",},
  },
  
  config = function()
    local cmp_nvim_lsp = require("cmp_nvim_lsp") -- import cmp-nvim-lsp plugin
    local keymap = vim.keymap -- for conciseness
    
    --helper function to route mpremote commands through ToggleTerm instance #2
    local function run_mpremote(args)
      vim.cmd("write")
      local cmd = string.format("mpremote %s", args)
      require("toggleterm").exec(cmd, 2, 10, nil, "horizontal")
    end

    -- =================================================================================================
    -- global lsp attach (runs when language server attaches)
    -- =================================================================================================
    vim.api.nvim_create_autocmd("LspAttach", {
      group = vim.api.nvim_create_augroup("UserLspConfig", {}),
      callback = function(ev)
        -- Buffer local mappings.
        -- See `:help vim.lsp.*` for documentation on any of the below functions
        local opts = { buffer = ev.buf, silent = true }
	local client = vim.lsp.get_client_by_id(ev.data.client_id)

        -- set keybinds
        opts.desc = "Show LSP references"
        keymap.set("n", "gR", "<cmd>Telescope lsp_references<CR>", opts) -- show definition, references

        opts.desc = "Go to declaration"
        keymap.set("n", "gD", vim.lsp.buf.declaration, opts) -- go to declaration

        opts.desc = "Show LSP definitions"
        keymap.set("n", "gd", "<cmd>Telescope lsp_definitions<CR>", opts) -- show lsp definitions

        opts.desc = "Show LSP implementations"
        keymap.set("n", "gi", "<cmd>Telescope lsp_implementations<CR>", opts) -- show lsp implementations

        opts.desc = "Show LSP type definitions"
        keymap.set("n", "gt", "<cmd>Telescope lsp_type_definitions<CR>", opts) -- show lsp type definitions

        opts.desc = "See available code actions"
        keymap.set({ "n", "v" }, "<leader>la", vim.lsp.buf.code_action, opts) -- see available code actions, in visual mode will apply to selection

        opts.desc = "Smart rename"
        keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts) -- smart rename

        opts.desc = "Show buffer diagnostics"
        keymap.set("n", "<leader>D", "<cmd>Telescope diagnostics bufnr=0<CR>", opts) -- show  diagnostics for file

        opts.desc = "Show line diagnostics"
        keymap.set("n", "<leader>d", vim.diagnostic.open_float, opts) -- show diagnostics for line

        opts.desc = "Go to previous diagnostic"
        keymap.set("n", "[d", vim.diagnostic.goto_prev, opts) -- jump to previous diagnostic in buffer

        opts.desc = "Go to next diagnostic"
        keymap.set("n", "]d", vim.diagnostic.goto_next, opts) -- jump to next diagnostic in buffer

        opts.desc = "Show documentation for what is under cursor"
        keymap.set("n", "K", vim.lsp.buf.hover, opts) -- show documentation for what is under cursor

        opts.desc = "Restart LSP"
        keymap.set("n", "<leader>rs", ":LspRestart<CR>", opts) -- mapping to restart lsp if necessary

        -- MicroPython keymaps: attach only if Pyright is the active client
        if client and client.name == "pyright" then
          opts.desc = "MicroPython: Run buffer on Pico (RAM)"
          keymap.set("n", "<leader>mr", function()
            run_mpremote("run " .. vim.fn.expand("%"))
          end, opts)

          opts.desc = "MicroPython: Deploy as main.py & reset" 
          keymap.set("n", "<leader>mp", function()
            run_mpremote("fs cp " .. vim.fn.expand("%") .. " :main.py + reset")
          end, opts)
          
          opts.desc = "MicroPython: Open interactive REPL"
          keymap.set("n", "<leader>mt", function()
            run_mpremote("repl")
          end, opts)

          opts.desc = "MicroPython: Stop / Reset Pico"
          keymap.set("n", "<leader>ms", function()
            run_mpremote("reset")
          end, opts)
        end
      end,
    })

    -- used to enable autocompletion (assign to every lsp server config)
    local capabilities = cmp_nvim_lsp.default_capabilities()

    vim.diagnostic.config({
      float = {
        border = "rounded",
      },
      signs = {
        text = {
          [vim.diagnostic.severity.ERROR] = " ",
          [vim.diagnostic.severity.WARN] = " ",
          [vim.diagnostic.severity.HINT] = "󰠠 ",
          [vim.diagnostic.severity.INFO] = " ",
        },
      },
    })

    vim.lsp.config("*", {
      capabilities = capabilities,
    })

    vim.lsp.config("lua_ls", {
      settings = {
        Lua = {
          -- make the language server recognize "vim" global
          diagnostics = {
            globals = { "vim" },
          },
          completion = {
            callSnippet = "Replace",
          },
        },
      },
    })

    -- Pyright LSP (MicroPython & Virtualenv ready)
    vim.lsp.config("pyright", {
      settings = {
	python = {
	  analysis = {
	    autoSearchPaths = true,
	    useLibraryCodeForTypes = true,
	    diagnosticMode = "workspace",
	  }
	},
      },
    })

    --vim.lsp.config("perlnavigator", {
      --settings = {
        --perlnavigator = {
        --perlPath = 'perl',
        --enableWarnings = true,
        --perltidyProfile = '',
        --perlcriticProfile = '',
        --perlcriticEnabled = true
        --},
      --},
    --})

    -- Servers are enabled automatically by Mason
  end,
}
