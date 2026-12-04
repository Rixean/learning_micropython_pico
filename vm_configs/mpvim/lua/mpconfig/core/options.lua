vim.cmd("let g:netrw_liststyle = 3") -- set tree view for nvim file explorer

local opt = vim.opt -- assign vim.opt global variable to local opt for conciseness

-- line numbers
opt.relativenumber = true -- show relative line  numbers
opt.number = true -- show absolute line number on active row

-- tabs and indentation
opt.tabstop = 2 -- 2 spaces for tabs
opt.shiftwidth = 2 -- 2 spaces for indent width
opt.expandtab = true -- expand tab to spaces
opt.autoindent = true -- keep indentation when opening a new line

-- set list characters for horizontal scrolling
opt.list = true
opt.listchars:append{space = "·", tab = "» ", precedes = "⁌", extends = "⁍", eol = "↲"}

-- line wrapping
opt.wrap = false -- enable line wrapping
opt.linebreak = true

-- search settings
opt.ignorecase = true -- search term in all lowercase will ignore cases
opt.smartcase = true -- search term includes uppercase means cases are not ignored

-- cursor line
opt.cursorline = true -- highlight cursor line

-- appearance
opt.termguicolors = true
--opt.background = "dark"
opt.signcolumn = "yes"
opt.colorcolumn = "95"

-- backspace
opt.backspace = "indent,eol,start"

-- system clipboard is already configured on windows
opt.clipboard:append("unnamedplus")
vim.g.clipboard = {
  name = "OSC 52",
  copy = {
    ["+"] = require("vim.ui.clipboard.osc52").copy("+"),
    ["*"] = require("vim.ui.clipboard.osc52").copy("*"),
  },
  paste = {
    ["+"] = require("vim.ui.clipboard.osc52").paste("+"),
    ["*"] = require("vim.ui.clipboard.osc52").paste("*"),
  },
}
--vim.o.clipboard = "unnamedplus"
-- vim.o.clipboard = "unnamed"
-- vim.api.nvim_create_autocmd("TextYankPost", {
--   callback = function()
--     -- vim.highlight.on_yank()
--     local copy_to_unnamedplus = require("vim.ui.clipboard.osc52").copy("+")
--     copy_to_unnamedplus(vim.v.event.regcontents)
--     local copy_to_unnamed = require("vim.ui.clipboard.osc52").copy("*")
--     copy_to_unnamed(vim.v.event.regcontents)
--   end,
-- })

-- split windows
opt.splitright = true
opt.splitbelow = true

opt.iskeyword:append("-")  -- makes dash part of word

-- turn off swapfile
opt.swapfile = false

-- change neovim shell from cmd to git bash
opt.shell = '/usr/bin/bash'
opt.shellcmdflag = "-s" -- start shell in silent mode (keeps toggleterm open)?

-- disable pypi.org version check during :checkhealth
-- vim.g.loaded_python3_provider = 0
-- vim.g.loaded_ruby_provider = 0
-- vim.g.loaded_perl_provider = 0
-- vim.g.loaded_node_provider = 0
--
-- vim.g.loaded_clipboard_provider = 0
