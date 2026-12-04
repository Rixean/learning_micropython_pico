-- keyboard shortcut settings

-- leader key
vim.g.mapleader = " "

-- assign command to variable for conciseness
local keymap = vim.keymap

-- general keymaps
keymap.set("i", "jk", "<ESC>", {desc ="Exit insert mode with jk"}) -- switch to insert mode

keymap.set("n", "<leader>nh", ":nohl<CR>", {desc = "Clear search highlights"}) -- clears search highlights

keymap.set("n", "x", '"_x', {desc = "Delete character without saving to register"}) -- deletes character without adding it to register

-- increase/decrease integer
keymap.set("n", "<leader>+", "<C-a>", {desc = "Increment number"}) -- increment number
keymap.set("n", "<A-+>", "<C-a>", {desc = "Increment number"})
keymap.set("n", "<leader>-", "<C-x>", {desc = "Decrement number"}) -- decrement number
keymap.set("n", "<A-->", "<C-x>", {desc = "Decrement number"})

-- adding newline
keymap.set("n", "<leader>o", "o<ESC>", {desc = "Open new line below and stay in normal mode"}) -- open newline below and stay in normal mode
keymap.set("n", "<leader>O", "O<ESC>", {desc = "Open new line above and stay in normal mode"}) -- open newline above and stay in normal mode

-- window management
keymap.set("n", "<leader>sv", "<C-w>v", {desc = "Split current window vertically"}) -- split window vertically
keymap.set("n", "<leader>nv", ":vnew<CR>", {desc = "Split new window vertically"})
keymap.set("n", "<leader>sh", "<C-w>s", {desc = "Split current window horizontally"}) -- split window horizontally
keymap.set("n", "<leader>ns", ":new<CR>", {desc = "Split new window horizontally"})
keymap.set("n", "<leader>se", "<C-w>=", {desc = "Reset split view"}) -- make split window partitions equal in size
keymap.set("n", "<leader>sx", ":close<CR>", {desc = "Close selected split"}) -- close current split window
keymap.set("n", "<C-h>", "<C-w>h", {desc = "Go to split left"})
keymap.set("n", "<C-j>", "<C-w>j", {desc = "Go to split below"})
keymap.set("n", "<C-k>", "<C-w>k", {desc = "Go to split above"})
keymap.set("n", "<C-l>", "<C-w>l", {desc = "Go to split right"})

keymap.set("n", "<leader>to", ":tabnew<CR>", {desc = "Open new tab"}) -- open new tab
keymap.set("n", "<leader>tx", ":tabclose<CR>", {desc = "Close current tab"}) -- close current tab
keymap.set("n", "<leader>tn", ":tabn<CR>", {desc = "Go to next tab"}) -- go to next tab
keymap.set("n", "<leader>tp", ":tabp<CR>", {desc = "Go to previous tab"}) -- go to previous tab

-- file save and exit operations
keymap.set("n", "<C-s>", ":w<CR>", {desc = "Save file"})
keymap.set("i", "<C-s>", "<ESC>:w<CR>", {desc = "Swicht to normal mode and save file"})
keymap.set("n", "<leader>ww", ":wq", {desc = "Save file and exit neovim"})
keymap.set("n", "<C-q>", ":q<CR>", {desc = "Exit neovim"})
keymap.set("n", "<leader>qq", ":q!", {desc = "Force exit neovim without saving"})

--keymap.set("n", "<leader>sm", ":MaximizerToggle<CR>", {desc = "Maximize/Restore active split window"}) -- maximize/restore acitve split window

keymap.set("n", "<leader>c", '"+y', {desc = "Copy to system clipboard in normal mode"}) -- copy to system clipboard in normal mode
keymap.set("v", "<leader>c", '"+y', {desc = "Copy to system clipboard in visual mode"}) -- copy to system clipboard in visual mode
keymap.set("v", "<leader>x", '"+x', {desc = "Cut to system clipboard in visual mode"}) -- cut to system clipboard in visual mode
keymap.set("n", "<leader>v", '"+gp', {desc = "Paste from system clipboard in normal mode"}) -- paste from system clipboard in normal mode
