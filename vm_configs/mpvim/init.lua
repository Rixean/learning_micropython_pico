require("mpconfig.core")
require("mpconfig.lazy")

vim.g.python3_host_prog = '/usr/bin/python3'

-- Disable providers you don't use to prevent checkhealth and startup hangs
vim.g.loaded_ruby_provider = 0
vim.g.loaded_perl_provider = 0

-- Optional: if you don't use legacy Node or Python host plugins:
-- vim.g.loaded_node_provider = 0
-- vim.g.loaded_python3_provider = 0
